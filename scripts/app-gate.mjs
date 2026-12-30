// Liga os gates de teste assim que existir código da aplicação.
// Enquanto não houver nenhum ficheiro em src/ ou tests/, não há o que testar.
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";

const vitest = "node_modules/vitest/vitest.mjs";
const tsx = "node_modules/tsx/dist/cli.mjs";
const gates = {
  unit: [vitest, "run", "--coverage"],
  crap: [tsx, "scripts/crap.ts"],
  mutation: [tsx, "scripts/mutation.ts"],
  build: ["node_modules/vite/bin/vite.js", "build"],
};
const pastas = ["dominio", "ui", "armazenamento", "homilia"];
const aceites = pastas.map((p) => `src/${p}/`).join(", ");

function fail(message) {
  console.error(`app-gate: ${message}`);
  process.exit(1);
}

function listFiles(dir) {
  if (!fs.existsSync(dir)) return [];
  return fs
    .readdirSync(dir, { withFileTypes: true })
    .flatMap((e) =>
      e.isDirectory() ? listFiles(path.join(dir, e.name)) : [path.join(dir, e.name)],
    );
}

const name = process.argv[2];
if (!Object.hasOwn(gates, name)) fail(`gate desconhecido "${name}"`);

const src = listFiles("src");
if (src.length === 0 && listFiles("tests").length === 0) {
  console.info(`${name}: ainda não aplicável, não há código em src/ nem em tests/.`);
  process.exit(0);
}

for (const entry of src.length > 0 ? fs.readdirSync("src", { withFileTypes: true }) : []) {
  if (entry.isDirectory() && !pastas.includes(entry.name)) {
    fail(`pasta src/${entry.name}/ fora do combinado. Usa ${aceites}.`);
  }
}

const dominio = listFiles("src/dominio").filter((f) => f.endsWith(".ts") && !f.endsWith(".d.ts"));
if (dominio.length === 0) fail("há código, mas src/dominio/ não tem nenhum ficheiro .ts.");

if (name === "build" && !fs.existsSync("index.html")) {
  console.info("build: ainda não aplicável, não há index.html.");
  process.exit(0);
}

const run = spawnSync(process.execPath, gates[name], { stdio: "inherit" });
if (run.error) console.error(run.error);
process.exit(run.status ?? 1);
