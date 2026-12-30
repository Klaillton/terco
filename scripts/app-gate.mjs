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
};

const name = process.argv[2];
if (!Object.hasOwn(gates, name)) {
  console.error(`app-gate: gate desconhecido "${name}"`);
  process.exit(1);
}

function hasFiles(dir) {
  if (!fs.existsSync(dir)) return false;
  return fs
    .readdirSync(dir, { withFileTypes: true })
    .some((e) => !e.isDirectory() || hasFiles(path.join(dir, e.name)));
}

if (!["src", "tests"].some(hasFiles)) {
  console.info(`${name}: ainda não aplicável, não há código em src/ nem em tests/.`);
  process.exit(0);
}

const run = spawnSync(process.execPath, gates[name], { stdio: "inherit" });
if (run.error) console.error(run.error);
process.exit(run.status ?? 1);
