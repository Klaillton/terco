# Gauntlet neste repositório

Kit [Klaillton/ai-code-gauntlet](https://github.com/Klaillton/ai-code-gauntlet) no commit `c1fcefd6ee7d25a9088e61bb9308c37c41942d02`, stack `npm`.

```sh
npm ci
git fetch origin main
npm run verify
```

## Como trabalhar

- O domínio fica em `src/dominio/` e os testes em `tests/unit/<mesmo-nome>.test.ts`. Cada ficheiro do domínio precisa do seu teste.
- O domínio não importa de `src/ui`, `src/armazenamento`, `src/homilia` nem `src/main`, e não usa DOM, armazenamento nem a hora atual.
- Cada PR que mexe em `src/` traz um ficheiro em `docs/holes-review/` com as secções `## Ambiguities`, `## Contradictions`, `## Missing AC` e `## Unhappy/edge`, todas preenchidas.
- Se mudares `gauntlet.config.json`, corre `npm run docs:generate` e inclui `docs/generated/` no PR.
- `unit`, `crap` e `mutation` ligam-se sozinhos com o primeiro ficheiro em `src/` ou `tests/` (`scripts/app-gate.mjs`). A partir daí falham se `src/dominio/` não tiver código ou se houver em `src/` outra pasta além de `dominio`, `ui`, `armazenamento` e `homilia`.
- O primeiro PR de código tem de trazer lógica de domínio com comparações, contas ou booleanos, e os respetivos testes. Uma função que só consulta uma tabela não dá nada para a mutação alterar, e o gate falha. Inclui logo o `src/dominio/terco.ts`.
- Limites no domínio: complexidade 10, cobertura 90% (ramos 70%), CRAP 8 e mutação 80%.
- Não cries o projeto com `npm create vite`. O Vite já está configurado. Cria `index.html` na raiz com `<script type="module" src="/src/main.ts"></script>`.
- `npm run dev` abre a aplicação para desenvolvimento. `npm run build` verifica o conteúdo e os tipos e gera `dist/`. `npm run preview` serve `dist/`, e só aí o service worker funciona. O `verify` passa a correr o build assim que existir `index.html`.
- Regista o service worker em `src/main.ts` com `registerSW` de `virtual:pwa-register`. Os ícones vão em `public/icone-192.png` e `public/icone-512.png`.

## Aprovações

| Alteração                                                                                                                 | Label                    |
| ------------------------------------------------------------------------------------------------------------------------- | ------------------------ |
| `spec/**`, `docs/sdd/**`                                                                                                  | `specs-approved`         |
| `package.json`, `package-lock.json`                                                                                       | `deps-approved`          |
| Configuração do gauntlet, `scripts/**`, `.github/**`, `tsconfig`, ESLint, `vite.config.*`, `vitest.config.*`, `AGENTS.md` | `policy-change-approved` |

A label só conta com um review `APPROVED` do dono no último commit do PR. O GitHub não deixa aprovar o próprio PR, por isso um PR que precise de aprovação tem de ser aberto pelo bot `klaillton-gauntlet-agents`.

Localmente, `ALLOW_SPEC_EDIT=1`, `ALLOW_DEPS_EDIT=1` e `POLICY_CHANGE_APPROVED=1` simulam a aprovação. O CI ignora essas variáveis.

## Diferenças face ao modelo do kit

- `docs/holes-review/` não está protegido por `specs-approved`. Assim, um PR normal de código aberto pelo dono passa sem aprovação extra.
- `content` (`scripts/check-content.mjs`) entrou como gate.
- Ficaram de fora `contract` (não há API), `e2e` e `gherkin-mutation` (o executor do kit espera um servidor Node em `/health`). Os cenários Gherkin ainda não correm no CI.
- O leitor de Gherkin do kit só entende palavras-chave em inglês. Por isso `spec/v0/features/` está protegido, mas fora do inventário do `spec-sync`: D8, D10 e D11 não se aplicam e `docs/generated/behaviors.md` fica vazio. O `no-cheat` também não lê essa pasta.
- O `arch-bound` do kit só conhece `src/api` e `src/web`. A fronteira do domínio deste projeto está em `eslint.config.js`.
- `AGENTS.md` é próprio e as skills `.agent/` do kit não foram copiadas, porque mandam o agente implementar.

## Por fazer pelo dono

- [ ] Criar a variável de Actions `GAUNTLET_SHARED_TOKEN_LOGINS` com o valor `none`. Sem ela, nenhuma aprovação conta.
- [ ] Depois do merge, tornar `policy-base (base-run, PR)` e `gauntlet` obrigatórios num ruleset da `main`.
