# Terço

Aplicação web instalável (PWA) para rezar o terço católico todos os dias no celular, com acompanhamento das contas e das etapas e os mistérios do dia. A distribuição prevista é gratuita e sem fins lucrativos.

O projeto está no início. O primeiro passo é o terço guiado, a funcionar sem rede.

## Estrutura

- `content/`: textos e dados da aplicação em JSON, fora do código. Para trocar um texto, troca-se o ficheiro.
- `content/local/`: textos com licença pendente. Fica só na máquina de desenvolvimento e está fora do Git.
- `spec/v0/escopo-mvp.md`: escopo e requisitos.
- `spec/v0/features/`: cenários de aceitação em Gherkin. Os da primeira fatia têm a marca `@fatia-1`.
- `spec/v0/contratos/`: contratos JSON do conteúdo.
- `docs/adr/`: decisões de arquitetura.
- `scripts/check-content.mjs`: verificação das licenças do conteúdo.

## Estado das licenças

Neste repositório só entra conteúdo próprio (`propria`) ou com autorização ou licença aberta (`autorizada`). O conteúdo `pendente` ou `negada` fica em `content/local/` até haver autorização.

<!-- licencas:inicio -->
| Conteúdo | Fonte ou titular | Pedido em | Estado | Ficheiro | Licença |
| --- | --- | --- | --- | --- | --- |
| misterios | Tradição católica | — | propria | `content/misterios.json` | — |
| oracoes | Escrito pelo autor do projeto, 30/12/2026 (e mais 1 no ficheiro) | — | propria | `content/oracoes.json` | — |
| sequencias | Sequência escolhida pelo autor do projeto em 29/12/2026 | — | propria | `content/sequencias.json` | — |
| Salmos da Bíblia Ave-Maria | Editora Ave-Maria | ainda não enviado | pendente | `content/local/salmos-avemaria.json` | — |
| Textos da forma de Fátima copiados do santuário | Santuário de Fátima | ainda não enviado | pendente | `content/local/fatima.json` | — |
<!-- licencas:fim -->

As atribuições do conteúdo de terceiros ficam em [content/ATRIBUICOES.md](content/ATRIBUICOES.md). Os pedidos de autorização são registados em `licencas-pedidos.json`, só com os dados do pedido e sem o texto.

A homilia diária prevista usa o leitor oficial do YouTube da playlist "Manhã de Luz" (Rádio Educadora 90,9 FM). A aplicação não guarda nem aloja esse áudio.

## Verificar o conteúdo

Cada ficheiro em `content/`, ou cada entrada, declara `fonte` e `licenca`. Com `autorizada`, também são obrigatórios `url_licenca` e `atribuicao`.

Depois de alterar o conteúdo, regenera a tabela e as atribuições:

```sh
node scripts/check-content.mjs --write
```

Ativa a verificação antes de cada commit, para que um texto pendente não chegue ao histórico:

```sh
git config core.hooksPath .githooks
```

O CI repete a mesma verificação em cada push para `main` e em cada pull request.

## Gauntlet

O repositório usa o [ai-code-gauntlet](https://github.com/Klaillton/ai-code-gauntlet). As regras de trabalho e as aprovações estão em [ADOPT-STATUS.md](ADOPT-STATUS.md).

```sh
npm ci
npm run verify
```

## License

Copyright (c) 2026 Klaillton Santos. All rights reserved.

The code is public for inspection. Apart from what GitHub's Terms of Service allow, no license is granted to use, copy, modify, or distribute this code without written permission.

Third-party files keep their own licence notices.

Contribuições só mediante pedido direto ao autor (Klaillton Santos).
