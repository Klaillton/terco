# AGENTS.md

Regras para agentes de IA neste repositório. O que o `npm run verify` verifica está em [`ADOPT-STATUS.md`](./ADOPT-STATUS.md).

## Quem escreve o quê

- O código da aplicação (`src/`, `tests/`) é escrito pelo dono do repositório. Agentes revêm e apontam o cenário que falta ou falha.
- Agentes tratam do repositório, do CI e da configuração do gauntlet.

## Specs e conteúdo

- `spec/**` e `docs/sdd/**` são protegidos. Alterá-los exige `specs-approved`.
- Os textos ficam em `content/`, nunca no código. Conteúdo com licença pendente fica em `content/local/`, fora do Git.
- Não acrescentes ao repositório fontes externas usadas só como referência.

## Aprovações

- Só o dono aprova. No CI, uma aprovação é a label mais um review `APPROVED` do dono no commit exato do PR.
- Agentes nunca aplicam labels de aprovação nem criam `.gauntlet/allow-*`.
- `gauntlet.config.json`, `scripts/**`, `.github/**`, `tsconfig*.json`, `eslint.config.*`, `vite.config.*`, `vitest.config.*` e `AGENTS.md` exigem `policy-change-approved`.
- `package.json` e `package-lock.json` exigem `deps-approved`.
- Se o `secrets-scan` falhar, para e pergunta. Não há exceção para segredos.
- Não desligues gates, não baixes limites e não marques testes com `skip` ou `only`.
