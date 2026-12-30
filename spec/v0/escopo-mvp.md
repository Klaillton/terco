# Terço — escopo do MVP

Estado em 30/12/2026. App gratuito e sem fins lucrativos.

## Objetivo

Rezar todos os dias o terço católico no telemóvel, seguindo todas as etapas e as contas, com os mistérios do dia, sem depender da internet.

## Primeira fatia (`@fatia-1`)

- Terço guiado manual, do Sinal da Cruz à Salve Rainha.
- Contador de contas, avançar e voltar.
- Retomar uma sessão interrompida no mesmo aparelho.
- Mistérios do dia segundo a data e o fuso horário locais.
- Uso totalmente offline depois da primeira abertura e instalação no telemóvel.

## Fatias seguintes do MVP (`@fatia-seguinte`)

- **Homilia:** botão que abre um modal de ecrã inteiro com o leitor oficial da playlist "Manhã de Luz" no YouTube. Só com rede. Fechar o modal pára o áudio. Nada é guardado e a homilia nunca bloqueia o terço.
- **Salmo do dia:** o da liturgia por defeito, com escolha de outro. Mostra-se o salmo inteiro. Calendário do Brasil (CNBB), a partir do Ambo (MIT), num ficheiro anual `content/liturgia-AAAA.json` gerado fora do app. Tradução por defeito: Figueiredo (CC BY 4.0). A app trabalha em numeração hebraica e converte com a tabela fixa `content/numeracao-salmos.json`.
- **Leituras de hoje:** botão que abre `https://www.paroquias.org/liturgia/AAAA-MM-DD` num separador novo.
- **Configurações:** reúne as escolhas (calendário, forma do terço, modo do salmo, tradução). Cada uma tem um "?" com explicação. As opções vêm dos ficheiros em `content/`. Uma mudança a meio só vale para o terço seguinte.

## Fora do MVP

- Backend, contas, sincronização entre aparelhos, notificações, histórico e estatísticas.
- Escolha manual de outro conjunto de mistérios e adaptações por tempo litúrgico.
- Conteúdo diário obtido das fontes e cálculo do calendário litúrgico dentro do app.
- Botão "ouvir" com a voz do aparelho (logo a seguir ao MVP), rezar e ouvir ao mesmo tempo, destacar versículos do salmo.

## Sequência

| Etapa | Passos, por ordem | Posição mostrada no terço |
| --- | --- | --- |
| Início | Sinal da Cruz → Credo | Cruz |
| Início | Pai-Nosso | Conta grande inicial |
| Início | 3 Ave-Marias, uma por passo | Contas pequenas iniciais 1, 2 e 3 |
| Início | Glória | Mantém a conta pequena inicial 3 |
| Dezenas 1 a 5, por esta ordem | Anúncio do mistério → Pai-Nosso | Anúncio sem nova conta; Pai-Nosso na conta grande da dezena. Na 1.ª dezena o Terço Virtual de Aparecida usa a medalha para esta posição |
| Cada dezena | 10 Ave-Marias, uma por passo | Contas pequenas 1 a 10 da dezena |
| Cada dezena | Glória → Ó meu Jesus | Mantém a 10.ª conta pequena da dezena |
| Final | Salve Rainha | Mantém a 10.ª conta pequena da 5.ª dezena |

Total: 7 passos iniciais + 5 × 14 passos das dezenas + 1 passo final = **78 passos**. São 53 Ave-Marias (3 + 50) e 6 Pai-Nossos (1 + 5).

O anúncio do mistério é um passo separado e não faz avançar a contagem. Como convenção de interface proposta, cada anúncio mostra «Anúncio do mistério» e não corresponde a uma nova conta. A posição mostrada durante o anúncio, o Glória inicial e a Salve Rainha é uma decisão de interface, não uma indicação das fontes.

## Requisitos funcionais

- **RF-01 — Início:** sem sessão em curso, o ecrã inicial mostra o conjunto e os cinco mistérios do dia local e permite começar o terço no Sinal da Cruz.
- **RF-02 — Sequência:** a aplicação apresenta sempre um passo de cada vez, na ordem da sequência proposta, com o texto da oração ou o título do mistério correspondente. Nas dezenas, mostra o número da dezena (1 a 5) e o mistério atual.
- **RF-03 — Contador:** mostra a posição atual e, nas Ave-Marias, a contagem atual de 1 a 3 ou de 1 a 10. Mostra também as Ave-Marias concluídas, de 0 a 53: uma Ave-Maria conclui-se ao avançar a partir dela; voltar a ela desfaz essa contagem.
- **RF-04 — Navegação manual:** um toque em «Avançar» passa ao passo seguinte; um toque em «Voltar» repõe exatamente o passo e a conta anteriores. Não há avanço automático. No primeiro passo, «Voltar» está indisponível.
- **RF-05 — Conclusão:** avançar a partir da Salve Rainha mostra o ecrã de terço concluído e deixa de oferecer essa sessão para retomar. Antes disso, o utilizador ainda pode voltar.
- **RF-06 — Retoma:** o id estável do passo atual fica guardado no aparelho a cada alteração, juntamente com a data de início e os mistérios da sessão. Depois de fechar a aplicação, bloquear o ecrã ou recarregar, o utilizador retoma exatamente onde ficou, mesmo sem rede.
- **RF-07 — Recomeçar:** com uma sessão interrompida, a aplicação oferece «Retomar» e «Começar novo terço». Começar outro pede confirmação; cancelar conserva a sessão anterior.
- **RF-08 — Mistérios do dia:** usa os dados de `content/misterios.json` (tabela `por_dia`) e a data e o fuso horário locais do aparelho, mesmo sem rede. Fora de uma sessão em curso, o ecrã inicial atualiza-se à meia-noite local e quando o utilizador regressa à aplicação ou altera o fuso horário.
- **RF-09 — Sessão que passa a meia-noite:** a sessão iniciada mantém os mistérios do momento em que começou, incluindo ao ser retomada noutro dia. Ao concluir, o ecrã inicial mostra os mistérios do dia atual.
- **RF-10 — Instalação:** a aplicação pode ser instalada no telemóvel quando o sistema e o navegador o permitem, com o nome «Terço» e um ícone, e abre em modo de aplicação. Também se pode rezar no navegador sem instalar. Se a instalação automática não estiver disponível, a aplicação não impede a oração.
- **RF-11 — Fidelidade do conteúdo:** a aplicação mostra os textos tal como estão nos dados, com indicação acessível das fontes. Não inventa texto para uma oração em falta; o MVP não é dado como concluído enquanto faltar ou estiver por aprovar algum texto usado.

## Requisitos não funcionais

- **RNF-01 — Sem backend nem contas:** o MVP funciona sem backend e sem contas. As orações e os mistérios vêm em ficheiros JSON versionados dentro da aplicação. O progresso fica apenas no aparelho.
- **RNF-02 — Offline:** terminada a primeira abertura da aplicação com rede, todas as funcionalidades do MVP funcionam totalmente sem rede, incluindo iniciar um terço novo, consultar os mistérios noutro dia e retomar uma sessão.
- **RNF-03 — Atualizações:** uma versão nova da aplicação nunca entra a meio de um terço. Só entra na próxima abertura (depois de fechar a aplicação) ou num recarregamento. Regressar à aplicação que estava em segundo plano não é uma nova abertura para este efeito. A atualização preserva a sessão interrompida.
- **RNF-04 — Leitura e toque:** interface legível num telemóvel em posição vertical, com aumento do tamanho do texto sem perder o acesso a «Avançar» e «Voltar». Os controlos têm nomes acessíveis para leitores de ecrã, a ordem de leitura está correta e o passo atual é anunciado. O app não tem voz própria.
- **RNF-05 — Persistência visível:** se a aplicação não conseguir guardar o progresso, avisa o utilizador de que poderá não conseguir retomar.
- **RNF-06 — Integridade:** os dados cumprem os contratos em `spec/v0/contratos/`. Todo o conteúdo tem `fonte` e `licenca`.

## Conteúdo e licenças

- Todos os textos vivem em `content/`, um ficheiro por tipo, nunca no código. O código só conhece ids.
- `fonte` e `licenca` (`pendente`, `autorizada`, `propria` ou `negada`) declaram-se no ficheiro ou em cada entrada, conforme o schema. `url_licenca` (https) e `atribuicao` são obrigatórios quando a licença é `autorizada`.
- O que for `pendente` fica em `content/local/`, fora do Git. Os pedidos ficam registados em `licencas-pedidos.json`, só com metadados, para a tabela do README. O deploy público só leva `autorizada` ou `propria`.
- `propria` cobre também factos e designações usuais sem proteção, como a tabela dos dias e os títulos curtos dos mistérios. A fonte mantém-se em `fonte`. Isto não cobre trechos bíblicos nem meditações.
- Só se aceitam licenças de atribuição (como CC BY ou MIT). Ficam de fora as licenças share-alike.
- As orações foram escritas pelo autor. As maiúsculas de reverência a Deus e à Mãe de Deus são intencionais.
- Oferecimento, Agradecimento, Oração preparatória e Oremos já estão em `content/oracoes.json`, mas nenhuma sequência os usa por agora.

## Critérios de aceitação

- **CA-01:** todos os cenários de `spec/v0/features/` da fatia em causa passam.
- **CA-02:** percorrer o terço completo visita exatamente os 78 passos da sequência aprovada, sem saltar nem repetir passos, e conta 53 Ave-Marias.
- **CA-03:** os sete dias da semana apresentam os mistérios corretos, incluindo domingos, mudanças de mês, de ano e de fuso horário.
- **CA-04:** depois da primeira abertura completa, é possível desligar a rede, fechar e abrir a aplicação e rezar um terço inteiro.
- **CA-05:** uma atualização não altera o ecrã durante um terço e não apaga uma sessão interrompida.
- **CA-06:** a aplicação instalada abre a partir do ícone e permite rezar sem rede.
- **CA-07:** os ficheiros JSON cumprem os respetivos schemas, e o autor aprovou a sequência e os textos antes de considerar o MVP pronto.

## Em aberto

- Texto do Sinal da Cruz (`sinal-da-cruz`), o primeiro passo da sequência.
- Telemóveis e navegadores alvo (Android, iPhone ou ambos).
- Posição da Oração preparatória e do Oremos, e as sequências alternativas.
- Se o leitor da homilia funciona no app instalado no iPhone (não verificado).
- Ficheiros ainda por criar: `salmos.json`, `liturgia-AAAA.json` e `numeracao-salmos.json`.
