# ADR-0001: Arquitetura do MVP do Terço

## Status

Accepted — 2026-12-30

## Context

O Terço é um PWA gratuito e público para rezar o terço no telemóvel. Tem de funcionar sem rede depois da primeira abertura. Os textos têm de poder ser trocados sem mexer no código, e alguns ainda esperam autorização dos titulares. O código é escrito pelo Dante.

## Decision

1. **PWA estático, sem backend nem contas.** Uma só página, servida por HTTPS. O app não vai buscar conteúdo a nenhuma fonte em tempo de execução.
2. **Stack:** Vite + TypeScript, sem framework de UI, com `vite-plugin-pwa` (Workbox) e Vitest nos testes.
3. **Módulos.** O domínio (sequência, contador, `misteriosDoDia(data)`) é puro e não conhece DOM, armazenamento nem relógio; recebe a data local. Fica em `src/dominio/`. Armazenamento, UI e homilia ficam fora dele, em `src/armazenamento/`, `src/ui/` e `src/homilia/`. O arranque e o registo do service worker ficam em `src/main.ts`.
4. **Conteúdo em `content/`, um JSON por tipo.** O código só conhece ids. Cada ficheiro tem `versao_esquema` e `versao_conteudo` e é validado contra o seu schema no build. A tabela dos dias da semana fica em `por_dia`, no ficheiro dos mistérios, sem `regras.json` à parte.
5. **Licenças.** Todo o conteúdo declara `fonte` e `licenca` (`pendente`, `autorizada`, `propria`, `negada`), no ficheiro ou em cada entrada. `url_licenca` e `atribuicao` são obrigatórios com `autorizada`. No Git e no deploy público só entram `autorizada` e `propria`. O resto fica em `content/local/`, fora do Git, e só é carregado no build local. Os pedidos pendentes ficam registados em `licencas-pedidos.json`, só com metadados, para a tabela do README.
6. **Offline e atualizações.** O service worker guarda todo o app e todo o conteúdo na instalação e só trata pedidos da própria origem. Uma versão nova espera e só é ativada no arranque, antes de desenhar o ecrã, ao abrir ou recarregar. Voltar do segundo plano não ativa nada.
7. **Sessão.** Fica em `localStorage`, gravada a cada passo, com o id da sequência e o id estável do passo (`sequencias.json`), a data de início, o conjunto de mistérios e as escolhas com que começou. Os contadores são calculados a partir do passo. Retomar não recalcula os mistérios. Se a gravação falhar, o app avisa. As configurações ficam numa chave separada.
8. **Homilia.** Modal de ecrã inteiro com o iframe `youtube-nocookie.com` da playlist oficial do "Manhã de Luz" (`PLR2_aNz0I42gbmZ1txO8ZOJ52twAwALAE`), `playsinline=1` e `referrerpolicy="strict-origin-when-cross-origin"`. O iframe é criado ao abrir e removido ao fechar. Nada do YouTube vai para a cache.
9. **Salmos.** `liturgia-AAAA.json` é gerado fora do app a partir do Ambo (calendário do Brasil) e guarda a numeração hebraica. Cada tradução declara `numeracao` e a conversão vem de `numeracao-salmos.json`, que aceita mais de um salmo por referência. Mostra-se o salmo inteiro.

## Consequences

- Trocar um texto exige um novo deploy, mas não mexe no código.
- Todos os anos é preciso gerar e publicar um novo `liturgia-AAAA.json`. Sem ele, o salmo escolhe-se à mão.
- Os ids de orações e de passos têm de ser estáveis para a sessão sobreviver a uma atualização.
- O conteúdo de `content/local/` só aparece no build local, não no site público instalado no telemóvel.
- A homilia só funciona com rede. O comportamento do leitor no PWA instalado, sobretudo no iPhone, está por verificar.

## Discarded

- Backend ou proxy para feeds sem CORS: acrescenta um servidor e copia conteúdo sem autorização.
- Áudio descarregado ou gravado no app: licença e peso.
- Mini-leitor durante o terço: o Dante decidiu uma coisa de cada vez.
- Calcular o calendário litúrgico no app (romcal): mais código, e os calendários nacionais estão em alpha.
- JSON único para todo o conteúdo: trocar uma tradução obrigaria a mexer em tudo.
- Angular ou React: mais peças do que três ecrãs justificam.
- HTML e JavaScript sem build: o service worker e a cache versionada teriam de ser escritos à mão, e não haveria TypeScript.
