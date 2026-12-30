# Segurança e privacidade

Requisitos já decididos em `spec/v0/escopo-mvp.md` e em `docs/adr/ADR-0001-arquitetura-mvp.md`.

- A aplicação não tem backend nem contas, e o progresso fica apenas no aparelho (RNF-01).
- A aplicação é servida por HTTPS (ADR-0001, ponto 1).
- O service worker só trata pedidos da própria origem (ADR-0001, ponto 6).
- Os dados cumprem os contratos em `spec/v0/contratos/` (RNF-06).
- O leitor da homilia usa `youtube-nocookie.com` com `referrerpolicy="strict-origin-when-cross-origin"`, e nada do YouTube vai para a cache (ADR-0001, ponto 8).
- Credenciais e dados pessoais não entram no repositório (`secrets-scan`).
