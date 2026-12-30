// Verifica as licenças do conteúdo público e gera a tabela do README e as atribuições.
// Uso: node scripts/check-content.mjs          (verifica)
//      node scripts/check-content.mjs --write  (verifica e regenera a documentação)
import { execFileSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";

const PUBLICAS = ["autorizada", "propria"];
const ESTADOS = ["pendente", "autorizada", "propria", "negada"];
const INICIO = "<!-- licencas:inicio -->";
const FIM = "<!-- licencas:fim -->";
const ATRIB = "content/ATRIBUICOES.md";
const PEDIDOS = "licencas-pedidos.json";

const errors = [];
const units = [];
const fail = (where, msg) => errors.push(`${where}: ${msg}`);
const filled = (v) => typeof v === "string" && v.trim() !== "";
const isObj = (v) => v !== null && typeof v === "object" && !Array.isArray(v);
const isHttps = (v) => {
  if (!filled(v)) return false;
  try { return new URL(v).protocol === "https:"; } catch { return false; }
};
const cell = (v) => String(v).replace(/\|/g, "\\|").replace(/\s+/g, " ").trim();

function readJson(file) {
  try { return JSON.parse(fs.readFileSync(file, "utf8")); }
  catch (e) { fail(file, `JSON ilegível (${e.message})`); return undefined; }
}

function listFiles(dir) {
  const out = [];
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = `${dir}/${entry.name}`;
    if (p === "content/local" || p === ATRIB) continue;
    if (entry.isSymbolicLink()) fail(p, "ligações simbólicas não são permitidas em content/");
    else if (entry.isDirectory()) out.push(...listFiles(p));
    else if (p.endsWith(".json")) out.push(p);
    else fail(p, "só são permitidos ficheiros .json em content/");
  }
  return out.sort();
}

function checkUnit(file, where, node) {
  const { licenca, fonte, url_licenca, atribuicao } = node;
  if (!filled(licenca)) fail(where, "falta `licenca`");
  else if (!ESTADOS.includes(licenca)) fail(where, `licenca desconhecida "${licenca}"`);
  else if (!PUBLICAS.includes(licenca)) fail(where, `licenca "${licenca}" não pode estar no repo público; move o ficheiro para content/local/`);
  if (!filled(fonte)) fail(where, "falta `fonte` (texto não vazio)");
  if (licenca === "autorizada") {
    if (!isHttps(url_licenca)) fail(where, 'licenca "autorizada" exige `url_licenca` com https');
    if (!filled(atribuicao)) fail(where, 'licenca "autorizada" exige `atribuicao`');
  }
  units.push({ file, licenca, fonte, url_licenca, atribuicao });
}

function walk(file, where, node, covered) {
  if (Array.isArray(node)) {
    node.forEach((item, i) => walk(file, `${where}[${i}]`, item, covered));
    return;
  }
  if (!isObj(node)) return;
  let nowCovered = covered;
  if ("licenca" in node) {
    checkUnit(file, where, node);
    nowCovered = true;
  } else if (!covered && ("texto" in node || "versiculos" in node)) {
    fail(where, "conteúdo sem `licenca`");
  }
  for (const [k, v] of Object.entries(node)) walk(file, `${where}.${k}`, v, nowCovered);
}

function hasText(node) {
  if (Array.isArray(node)) return node.some(hasText);
  if (!isObj(node)) return false;
  return "texto" in node || "versiculos" in node || Object.values(node).some(hasText);
}

// Nada de content/local/ pode estar no índice do Git.
const tracked = execFileSync("git", ["ls-files", "-z"], { encoding: "utf8" }).split("\0").filter(Boolean);
for (const f of tracked) {
  if (f.toLowerCase().startsWith("content/local/") || f.toLowerCase() === "content/local") {
    fail(f, "content/local/ não pode estar no Git");
  } else if (f.endsWith(".json") && f !== PEDIDOS && !f.startsWith("content/") && !f.endsWith(".schema.json") && fs.existsSync(f)) {
    const raw = fs.readFileSync(f, "utf8");
    let found;
    try { found = hasText(JSON.parse(raw)); }
    // Configs como tsconfig.json aceitam comentários; procura as chaves no texto bruto.
    catch { found = /"(texto|versiculos)"\s*:/.test(raw); }
    if (found) fail(f, "conteúdo com `texto` ou `versiculos` fora de content/");
  }
}
try {
  execFileSync("git", ["check-ignore", "-q", "--no-index", "content/local/exemplo.json"]);
} catch { fail(".gitignore", "content/local/ tem de estar ignorado"); }

if (!fs.existsSync("content")) fail("content/", "pasta em falta");
const files = fs.existsSync("content") ? listFiles("content") : [];
if (files.length === 0) fail("content/", "nenhum ficheiro de conteúdo encontrado");

for (const file of files) {
  const data = readJson(file);
  if (data === undefined) continue;
  if (!isObj(data)) { fail(file, "a raiz tem de ser um objeto"); continue; }
  const before = units.length;
  if (!("licenca" in data)) {
    for (const [k, v] of Object.entries(data)) {
      if (!Array.isArray(v)) continue;
      v.forEach((item, i) => {
        if (isObj(item) && !("licenca" in item) && !("texto" in item) && !("versiculos" in item)) {
          fail(`${file}$.${k}[${i}]`, "entrada sem `licenca`");
        }
      });
    }
  }
  walk(file, `${file}$`, data, false);
  if (units.length === before) fail(file, "nenhuma declaração de `licenca` e `fonte`");
}

const pedidosDoc = readJson(PEDIDOS);
const pedidos = isObj(pedidosDoc) && Array.isArray(pedidosDoc.pedidos) ? pedidosDoc.pedidos : null;
if (!pedidos) fail(PEDIDOS, "falta a lista `pedidos`");
for (const [i, p] of (pedidos ?? []).entries()) {
  const where = `${PEDIDOS}[${i}]`;
  if (!isObj(p)) { fail(where, "tem de ser um objeto"); continue; }
  for (const k of Object.keys(p)) {
    if (!["texto", "titular", "pedido_em", "estado", "ficheiro"].includes(k)) fail(where, `campo não permitido "${k}"`);
  }
  for (const k of ["texto", "titular", "ficheiro"]) if (!filled(p[k])) fail(where, `falta \`${k}\``);
  if (!["pendente", "autorizada", "negada"].includes(p.estado)) fail(where, "estado inválido");
  if (p.pedido_em !== null && !(typeof p.pedido_em === "string" && /^\d{4}-\d{2}-\d{2}$/.test(p.pedido_em))) {
    fail(where, "`pedido_em` tem de ser AAAA-MM-DD ou null");
  }
}

const readme = fs.readFileSync("README.md", "utf8");
const a = readme.indexOf(INICIO), b = readme.indexOf(FIM);
if (a < 0 || b < a) fail("README.md", "faltam os marcadores da tabela de licenças");

if (errors.length) {
  console.error(`check-content: ${errors.length} erro(s)`);
  for (const e of errors) console.error(`  x ${e}`);
  process.exit(1);
}

const unique = [...new Map(units.map((u) => [JSON.stringify(u), u])).values()];
// Uma linha por ficheiro e licença; as fontes de cada entrada ficam no próprio JSON.
const rows = new Map();
for (const u of unique) {
  const key = JSON.stringify([u.file, u.licenca, u.url_licenca]);
  const row = rows.get(key) ?? { ...u, extra: 0 };
  if (rows.has(key)) row.extra++;
  rows.set(key, row);
}
const link = (u) => (u.url_licenca ? `[licença](${u.url_licenca})` : "—");
const table = [
  "| Conteúdo | Fonte ou titular | Pedido em | Estado | Ficheiro | Licença |",
  "| --- | --- | --- | --- | --- | --- |",
  ...[...rows.values()].map((u) => `| ${cell(path.basename(u.file, ".json"))} | ${cell(u.fonte)}${u.extra ? ` (e mais ${u.extra} no ficheiro)` : ""} | — | ${u.licenca} | \`${u.file}\` | ${link(u)} |`),
  ...pedidos.map((p) => `| ${cell(p.texto)} | ${cell(p.titular)} | ${p.pedido_em ?? "ainda não enviado"} | ${p.estado} | \`${cell(p.ficheiro)}\` | — |`),
].join("\n");
const newReadme = `${readme.slice(0, a + INICIO.length)}\n${table}\n${readme.slice(b)}`;

const atribuidas = unique.filter((u) => u.licenca === "autorizada");
const atrib = [
  "# Atribuições",
  "",
  "Gerado por `node scripts/check-content.mjs --write`. Não editar à mão.",
  "",
  ...(atribuidas.length
    ? atribuidas.map((u) => `- \`${u.file}\`: ${cell(u.atribuicao)}. Fonte: ${cell(u.fonte)}. Licença: ${u.url_licenca}`)
    : ["Ainda não há conteúdo de terceiros publicado neste repositório."]),
  "",
].join("\n");

const current = fs.existsSync(ATRIB) ? fs.readFileSync(ATRIB, "utf8") : "";
if (process.argv.includes("--write")) {
  fs.writeFileSync("README.md", newReadme);
  fs.writeFileSync(ATRIB, atrib);
} else {
  if (newReadme !== readme) fail("README.md", "tabela de licenças desatualizada; corre com --write");
  if (current !== atrib) fail(ATRIB, "atribuições desatualizadas; corre com --write");
  if (errors.length) {
    for (const e of errors) console.error(`  x ${e}`);
    process.exit(1);
  }
}
console.log(`check-content: ok (${files.length} ficheiro(s), ${units.length} declaração(ões) de licença)`);
