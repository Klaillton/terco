import { test } from "node:test";
import assert from "node:assert/strict";
import { execFileSync, spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";

const script = path.resolve("scripts/check-content.mjs");
const propria = { oracoes: [{ id: "a", texto: "x", fonte: "autor", licenca: "propria" }] };
const aberta = { fonte: "editora", licenca: "autorizada", url_licenca: "https://creativecommons.org/licenses/by/4.0/", atribuicao: "CC BY 4.0", salmos: [{ numero: 1, versiculos: [{ v: 1, texto: "x" }] }] };

function repo(t) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "terco-"));
  t.after(() => fs.rmSync(dir, { recursive: true, force: true }));
  const git = (...args) => execFileSync("git", args, { cwd: dir });
  git("init", "-q");
  fs.mkdirSync(path.join(dir, "content/local"), { recursive: true });
  fs.writeFileSync(path.join(dir, ".gitignore"), "/content/local/\n");
  fs.writeFileSync(path.join(dir, "README.md"), "<!-- licencas:inicio -->\n<!-- licencas:fim -->\n");
  fs.writeFileSync(path.join(dir, "licencas-pedidos.json"), '{"pedidos":[]}');
  const put = (name, data) => fs.writeFileSync(path.join(dir, "content", name), JSON.stringify(data));
  const run = (...args) => spawnSync(process.execPath, [script, ...args], { cwd: dir, encoding: "utf8" });
  put("oracoes.json", propria);
  return { dir, git, put, run };
}

test("aceita conteúdo próprio e autorizado e gera atribuições", (t) => {
  const r = repo(t);
  r.put("salmos.json", aberta);
  assert.equal(r.run("--write").status, 0);
  assert.equal(r.run().status, 0);
  assert.match(fs.readFileSync(path.join(r.dir, "content/ATRIBUICOES.md"), "utf8"), /CC BY 4.0/);
});

const bad = {
  pendente: { ...aberta, licenca: "pendente" },
  negada: { ...aberta, licenca: "negada" },
  desconhecida: { ...aberta, licenca: "talvez" },
  "sem fonte": { ...aberta, fonte: "" },
  "sem url_licenca": { ...aberta, url_licenca: undefined },
  "sem atribuicao": { ...aberta, atribuicao: undefined },
  "sem licenca": { salmos: aberta.salmos },
  "ficheiro vazio": {},
  "entrada sem licenca": { oracoes: [...propria.oracoes, { id: "b", texto: "y", fonte: "z" }] },
  "entrada aninhada pendente": { ...aberta, extra: { fonte: "z", licenca: "pendente" } },
};
for (const [name, data] of Object.entries(bad)) {
  test(`rejeita ${name}`, (t) => {
    const r = repo(t);
    r.put("sub.json", data);
    assert.equal(r.run("--write").status, 1);
  });
}

test("ignora content/local/ mas rejeita se for adicionado ao Git", (t) => {
  const r = repo(t);
  r.put("local/x.json", bad.pendente);
  assert.equal(r.run("--write").status, 0);
  r.git("add", "-f", "content/local/x.json");
  assert.equal(r.run().status, 1);
});

test("rejeita texto fora de content/", (t) => {
  const r = repo(t);
  assert.equal(r.run("--write").status, 0);
  fs.writeFileSync(path.join(r.dir, "antigo.json"), JSON.stringify({ oracoes: [{ texto: "x" }] }));
  r.git("add", "antigo.json");
  assert.equal(r.run().status, 1);
});

test("rejeita documentação desatualizada e content/ vazio", (t) => {
  const r = repo(t);
  assert.equal(r.run().status, 1);
  fs.rmSync(path.join(r.dir, "content/oracoes.json"));
  assert.equal(r.run("--write").status, 1);
});

test("aceita tsconfig com comentários fora de content/", (t) => {
  const r = repo(t);
  assert.equal(r.run("--write").status, 0);
  const cfg = path.join(r.dir, "tsconfig.json");
  fs.writeFileSync(cfg, '{\n  // comentário\n  "compilerOptions": {}\n}');
  r.git("add", "tsconfig.json");
  assert.equal(r.run().status, 0);
  fs.writeFileSync(cfg, '{ // comentário\n "texto": "x" }');
  assert.equal(r.run().status, 1);
});
