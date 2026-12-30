# language: pt
@fatia-seguinte
Funcionalidade: Homilia diária "Manhã de Luz" num modal com o leitor oficial
  Para ouvir a reflexão do dia sem sair do app
  Como utilizador do Terço
  Quero um botão que abre um modal com o leitor oficial da playlist do programa

  # Fonte (verificada em 29/12/2026): playlist oficial do YouTube da Rádio Educadora 90,9 FM (Pe. Alex Nogueira),
  # https://www.youtube.com/embed/videoseries?list=PLR2_aNz0I42gbmZ1txO8ZOJ52twAwALAE
  # A incorporação está permitida pelo dono. O app não guarda, não descarrega nem aloja o áudio.
  # Rezar e ouvir não acontecem ao mesmo tempo. O modal tapa o ecrã todo,
  # usa os controlos normais do leitor, e fechá-lo a meio pára o áudio.

  Contexto:
    Dado que o app está instalado no aparelho

  Cenário: Ouvir a homilia com rede
    Dado que o aparelho tem ligação à internet
    Quando toco no botão "Homilia"
    Então abre um modal que tapa o ecrã todo
    E vejo o leitor oficial da playlist "Manhã de Luz" com os controlos normais
    E o leitor abre no episódio mais recente publicado pela fonte

  Cenário: Sem rede, o modal avisa e o terço continua
    Dado que o aparelho não tem ligação à internet
    Quando toco no botão "Homilia"
    Então vejo a mensagem "Sem ligação: a homilia precisa de internet"
    E consigo fechar o modal e rezar o terço normalmente

  Cenário: Fechar o modal a meio pára o áudio e volta ao terço
    Dado que estou num passo e numa conta do terço
    E a homilia está a tocar no modal
    Quando fecho o modal
    Então o áudio da homilia pára
    E volto ao mesmo passo e à mesma conta do terço

  Cenário: O leitor só carrega quando abro o modal
    Dado que estou a rezar o terço
    Então nenhum conteúdo da homilia é carregado nem tocado
    Quando toco no botão "Homilia"
    Então o leitor oficial é carregado nesse momento

  Cenário: A homilia nunca bloqueia o terço
    Dado que o leitor da homilia não carrega
    Quando inicio um terço
    Então o terço guiado funciona sem esperar pela homilia

  Cenário: Nada da homilia fica guardado no aparelho
    Dado que ouvi a homilia com rede
    Quando verifico o armazenamento do app
    Então não há áudio nem conteúdo do leitor da homilia guardado pelo app

  # Limites conhecidos (comportamento esperado; não verificado em iPhone real):
  # - O leitor oficial traz vídeo e áudio, por isso gasta mais dados móveis.
  # - No iPhone com o app instalado, o som pode parar ao bloquear o ecrã ou ao mudar de app.
  # Fora: ler o RSS, descarregar mp3, `<audio src>` direto para ficheiros da fonte,
  # iframe do site da rádio. Só com autorização escrita da rádio.
