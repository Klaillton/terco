# language: pt
@fatia-seguinte
Funcionalidade: Salmo do dia
  Para rezar com a liturgia
  Como utilizador do Terço
  Quero ver o salmo da liturgia do dia por padrão e poder escolher outro

  # Salmo da liturgia por padrão, com escolha de outro.
  # Texto: content/salmos.json. Por defeito, Bíblia Figueiredo (CC BY 4.0, numeração da Vulgata).
  # Que salmo é de que dia: ficheiro anual content/liturgia-AAAA.json (data -> referência do salmo, ex.: "Sl 96"),
  # gerado fora do app a partir do Ambo (MIT), calendário do Brasil (CNBB). Só a referência, nunca o texto da liturgia.
  # Calcular o calendário litúrgico dentro do app fica fora do MVP.

  Cenário: Mostrar o salmo da liturgia do dia
    Dado que a data local do aparelho é "2027-01-06"
    E o ficheiro do ano tem uma referência para essa data
    Quando abro o salmo do dia
    Então vejo o salmo dessa referência, com o texto de content/salmos.json
    E vejo a indicação "Salmo da liturgia de hoje"

  Cenário: Escolher outro salmo
    Dado que estou a ver o salmo do dia
    Quando escolho o salmo 23
    Então vejo o texto do salmo 23
    E consigo voltar ao salmo da liturgia de hoje

  Cenário: Data sem referência no ficheiro do ano
    Dado que a data local do aparelho não tem referência no ficheiro do ano
    Quando abro o salmo do dia
    Então vejo a mensagem "Sem salmo da liturgia para hoje"
    E consigo escolher um salmo de 1 a 150

  Cenário: Funciona sem rede
    Dado que o aparelho não tem ligação à internet
    Quando abro o salmo do dia
    Então vejo o salmo, sem precisar de rede

  Cenário: Mostrar o salmo completo da tradução escolhida
    Dado que a referência do dia é "Sl 96"
    Quando abro o salmo do dia
    Então vejo o salmo 96 completo, na tradução de content/salmos.json
    # A liturgia lê refrão e versículos na tradução do lecionário; aqui mostra-se o salmo inteiro.

  Esquema do Cenário: Converter a numeração hebraica da liturgia para a da tradução
    Dado que a referência do dia em liturgia-AAAA.json é o salmo <hebraico> (numeração hebraica)
    E a tradução em uso tem "numeracao": "vulgata"
    Quando abro o salmo do dia
    Então vejo o salmo <vulgata> da tradução
    E o título mostra "Salmo <vulgata> (<hebraico>)"

    Exemplos:
      | hebraico | vulgata |
      | 96       | 95      |
      | 23       | 22      |
    # Pares confirmados no grupo. Os casos 9-10, 114-115, 116 e 147 só entram
    # como exemplos depois de conferidos contra fonte, e numeracao-salmos.json tem de os cobrir.

  Cenário: Mostrar o salmo inteiro, sem destacar versículos no MVP
    Dado que a referência do dia traz um intervalo de versículos
    Quando abro o salmo do dia
    Então vejo o salmo inteiro
    # Destacar versículos fica para depois do MVP (o título conta como v. 1 na Vulgata).

  Cenário: Abrir as leituras de hoje
    Dado que a data local do aparelho é "2027-01-06"
    Quando toco no botão "Leituras de hoje"
    Então abre "https://www.paroquias.org/liturgia/2027-01-06" num separador novo, fora do app
