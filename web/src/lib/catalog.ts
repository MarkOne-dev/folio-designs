import fs from "node:fs";
import path from "node:path";
import { codeToHtml } from "shiki";

export interface DesignEntry {
  id: string;
  name: string;
  engine: string;
  category: string;
  style: string;
  version: string;
  themes: string[];
  preset: string;
  sample: string;
  preview: string;
  recommended_font?: string;
  tokens?: Record<string, unknown>;
}

export interface HydratedDesign extends DesignEntry {
  presetCode: string;
  sampleCode: string;
  presetHtml: string;
  sampleHtml: string;
  importSnippet: string;
  swatches: string[];
}

const REPO_ROOT = path.resolve(process.cwd(), "..");

function extractHexSwatches(tokens: unknown): string[] {
  const found = new Set<string>();
  const walk = (val: unknown) => {
    if (typeof val === "string" && /^#[0-9A-Fa-f]{6}$/.test(val)) {
      found.add(val.toUpperCase());
    } else if (val && typeof val === "object") {
      Object.values(val as Record<string, unknown>).forEach(walk);
    }
  };
  walk(tokens);
  return Array.from(found).slice(0, 6);
}

function resolveShikiLang(engine: string): string {
  if (engine === "typst" || engine === "latex") return engine;
  return "text";
}

async function highlight(code: string, engine: string): Promise<string> {
  return codeToHtml(code, {
    lang: resolveShikiLang(engine),
    themes: {
      light: "github-light",
      dark: "vesper",
    },
    defaultColor: "light",
  });
}

export async function loadAllDesigns(): Promise<HydratedDesign[]> {
  const entries = fs.readdirSync(REPO_ROOT, { withFileTypes: true });
  const rawItems: DesignEntry[] = [];

  for (const dir of entries) {
    if (!dir.isDirectory() || dir.name.startsWith(".") || dir.name === "web") {
      continue;
    }
    const idxPath = path.join(REPO_ROOT, dir.name, "index.json");
    if (fs.existsSync(idxPath)) {
      const parsed = JSON.parse(fs.readFileSync(idxPath, "utf-8")) as DesignEntry[];
      rawItems.push(...parsed);
    }
  }

  return Promise.all(
    rawItems.map(async (item) => {
      const presetAbs = path.join(REPO_ROOT, item.preset);
      const sampleAbs = path.join(REPO_ROOT, item.sample);

      const presetCode = fs.existsSync(presetAbs)
        ? fs.readFileSync(presetAbs, "utf-8")
        : `// Missing ${item.preset}`;
      const sampleCode = fs.existsSync(sampleAbs)
        ? fs.readFileSync(sampleAbs, "utf-8")
        : `// Missing ${item.sample}`;

      const [presetHtml, sampleHtml] = await Promise.all([
        highlight(presetCode, item.engine),
        highlight(sampleCode, item.engine),
      ]);

      const importSnippet =
        item.engine === "typst"
          ? `#import "${item.preset}": *`
          : `\\usepackage{${item.preset.replace(/\.sty$/, "")}}`;

      return {
        ...item,
        presetCode,
        sampleCode,
        presetHtml,
        sampleHtml,
        importSnippet,
        swatches: extractHexSwatches(item.tokens),
      };
    }),
  );
}
