
import "@supabase/functions-js/edge-runtime.d.ts";
import { withSupabase } from "@supabase/server";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const WANDBOX_URL = "https://wandbox.org/api/compile.json";

// Wandbox üzerinde test ettiğimiz derleyiciler.
const compilers: Record<string, string> = {
  c: "gcc-13.2.0-c",
  "c#": "mono-6.12.0.199",
  csharp: "mono-6.12.0.199",
  java: "openjdk-jdk-22+36",
  python: "cpython-3.10.22",
  javascript: "nodejs-20.17.0",
  js: "nodejs-20.17.0",
};

function jsonResponse(data: unknown, status = 200) {
  return new Response(JSON.stringify(data), {
    status,
    headers: {
      ...corsHeaders,
      "Content-Type": "application/json",
    },
  });
}

export default {
  fetch: withSupabase(
    { auth: ["publishable", "secret"] },
    async (req) => {
      if (req.method === "OPTIONS") {
        return new Response("ok", { headers: corsHeaders });
      }

      if (req.method !== "POST") {
        return jsonResponse(
          { error: "Sadece POST isteği kabul edilir." },
          405,
        );
      }

      try {
        const body = await req.json();

        const language = String(body.language ?? "")
          .trim()
          .toLowerCase();

        const sourceCode = body.sourceCode;
        const stdin = String(body.stdin ?? "");

        if (
          typeof sourceCode !== "string" ||
          sourceCode.trim().length === 0
        ) {
          return jsonResponse(
            { error: "Çalıştırılacak kod boş olamaz." },
            400,
          );
        }

        if (sourceCode.length > 20000 || stdin.length > 5000) {
          return jsonResponse(
            { error: "Kod veya giriş verisi çok uzun." },
            400,
          );
        }

        const compiler = compilers[language];

        if (!compiler) {
          return jsonResponse(
            { error: "Desteklenmeyen programlama dili." },
            400,
          );
        }

        // Kodu Wandbox servisine gönder.
        const response = await fetch(WANDBOX_URL, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            compiler,
            code: sourceCode,
            stdin,
          }),
          signal: AbortSignal.timeout(25000),
        });

        if (!response.ok) {
          const errorText = await response.text();

          console.error("Wandbox gönderim hatası:", errorText);

          return jsonResponse(
            {
              error: "Kod çalıştırma servisine ulaşılamadı.",
              details: errorText.slice(0, 1000),
            },
            502,
          );
        }

        const result = await response.json();

        const compilerError = result.compiler_error ?? "";
        const programError = result.program_error ?? "";
        const compilerOutput = result.compiler_output ?? "";
        const programOutput = result.program_output ?? "";

        const status = Number(result.status);
        const success = status === 0 &&
          !compilerError &&
          !programError;

        const output = [
          compilerOutput,
          compilerError,
          programOutput,
          programError,
          result.program_message ?? "",
        ]
          .filter(Boolean)
          .join("\n");

        return jsonResponse({
          success,
          status: success ? "Başarılı" : "Hata",
          output: output || "Program çıktı üretmedi.",
          stdout: programOutput,
          stderr: programError,
          compileOutput: compilerError || compilerOutput,
          time: result.time ?? null,
          memory: result.memory ?? null,
        });
      } catch (error) {
        console.error("Kod çalıştırma hatası:", error);

        return jsonResponse(
          {
            error: "Kod çalıştırılırken sunucu hatası oluştu.",
            details: error instanceof Error
              ? error.message
              : String(error),
          },
          500,
        );
      }
    },
  ),
};
