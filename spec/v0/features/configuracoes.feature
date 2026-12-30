# language: pt
Funcionalidade: Página de configurações
  Para ajustar o terço sem mexer no código
  Como utilizador do Terço
  Quero uma página com as escolhas do app, cada uma com uma ajuda "?"

  # Decisão do Dante (29/12/2026): todas as escolhas que não envolvem código vão para esta página.
  # As opções são geradas a partir dos ficheiros em content/ (Challenge): sem ficheiro utilizável, a opção não aparece.
  # Opções do MVP e valor por defeito:
  #   - Calendário litúrgico: CNBB (Brasil). Portugal só quando houver ficheiro.
  #   - Forma do terço: a proposta (Credo, Pai-Nosso, 3 Ave-Marias). Aparecida e Fátima só quando houver ficheiro.
  #   - Salmo do dia: o da liturgia, ou escolhido por mim.
  #   - Tradução da Bíblia: as que existirem em content/.

  Cenário: Valores por defeito na primeira abertura
    Dado que abro o app pela primeira vez
    Quando abro as configurações
    Então o calendário é "CNBB (Brasil)"
    E a forma do terço é "Proposta"
    E o salmo do dia é "Salmo da liturgia"

  Cenário: Só aparecem opções que têm conteúdo
    Dado que content/ não tem ficheiro do calendário de Portugal
    E a forma de Fátima não tem ficheiro utilizável nesta versão
    Quando abro as configurações
    Então não vejo a opção "Portugal" no calendário
    E não vejo a opção "Fátima" na forma do terço

  Cenário: A ajuda "?" abre e fecha com um toque
    Dado que estou nas configurações
    Quando toco no ícone "?" ao lado de "Calendário litúrgico"
    Então vejo um balão a explicar o que muda com essa opção
    Quando toco outra vez no ícone ou fora do balão
    Então o balão fecha

  Cenário: A ajuda "?" é lida pelo leitor de ecrã
    Dado que uso o leitor de ecrã do aparelho
    Quando chego ao ícone "?" ao lado de "Calendário litúrgico"
    Então ouço "Ajuda: Calendário litúrgico"
    E ao ativá-lo ouço a explicação

  Cenário: Mudar uma configuração a meio de um terço só vale para o seguinte
    Dado que comecei um terço com a forma "Proposta"
    Quando mudo a forma do terço para outra nas configurações
    E volto ao terço em curso
    Então o terço em curso continua na forma "Proposta"
    E o próximo terço começa na forma nova

  Cenário: As escolhas ficam guardadas no aparelho
    Dado que mudei o calendário e a forma do terço
    Quando fecho e volto a abrir o app, mesmo sem rede
    Então as minhas escolhas mantêm-se
