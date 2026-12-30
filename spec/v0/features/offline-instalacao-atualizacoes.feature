# language: pt
@RF-10 @RNF-01 @RNF-02 @RNF-03
Funcionalidade: Uso offline, instalação e atualizações
  Para rezar em qualquer lugar
  Como pessoa que reza
  Quero instalar a aplicação e usar o terço sem internet

  @RNF-01
  Cenário: Rezar sem conta e sem servidor
    Dado que abro a aplicação pela primeira vez com rede e a abertura termina
    Então posso começar um terço sem criar conta e sem iniciar sessão
    E as orações e os mistérios apresentados são os do conteúdo versionado incluído nesta versão da aplicação

  @RNF-02
  Cenário: Rezar um terço completo sem rede
    Dado que a aplicação terminou a primeira abertura com rede
    Quando desligo a rede do aparelho
    E fecho e volto a abrir a aplicação
    E começo um novo terço
    Então vejo os mistérios corretos para a data local do aparelho
    Quando percorro todos os passos até ao fim
    Então todas as orações e todos os passos aparecem completos
    E vejo o ecrã de terço concluído

  @RNF-02 @RF-08
  Cenário: Começar outro terço offline num dia diferente
    Dado que a aplicação terminou a primeira abertura com rede em 2027-01-02, sábado
    E que concluí um terço nesse dia
    Quando desligo a rede e fecho a aplicação
    E volto a abrir a aplicação em 2027-01-03, domingo, na hora local do aparelho
    Então vejo os Mistérios Gloriosos
    E posso começar e concluir um novo terço sem rede

  @RF-10
  Cenário: Instalar a aplicação no telemóvel
    Dado que abro a aplicação com rede num telemóvel e navegador que permitem a instalação
    Quando instalo a aplicação pelo meio oferecido pelo sistema
    Então o aparelho passa a ter um ícone com o nome "Terço"
    Quando abro a aplicação a partir desse ícone
    Então a aplicação abre como aplicação, sem a barra de navegação normal do navegador
    E vejo os mistérios do dia

  @RF-10 @RNF-02
  Cenário: Usar a aplicação instalada sem rede
    Dado que a aplicação está instalada
    E que a abri pelo menos uma vez com rede e essa abertura terminou
    E que interrompi um terço na dezena 3
    Quando desligo a rede, fecho a aplicação instalada e volto a abri-la pelo ícone
    Então posso retomar o terço no mesmo passo e na mesma conta
    E posso concluir o terço sem rede

  @RF-10
  Cenário: Rezar sem instalar
    Dado que a instalação não está disponível no navegador do telemóvel
    Quando abro a aplicação com rede e a abertura termina
    Então posso rezar o terço no navegador
    E posso voltar a rezar sem rede

  @RNF-03
  Cenário: Não aplicar uma versão nova a meio do terço
    Dado que estou a rezar na versão A da aplicação
    E que estou na Ave-Maria 4 de 10 da dezena 2
    Quando fica disponível a versão B da aplicação
    Então continuo na versão A, na Ave-Maria 4 de 10 da dezena 2
    Quando avanço 1 passo
    Então continuo na versão A, na Ave-Maria 5 de 10 da dezena 2
    Quando passo a aplicação para segundo plano e regresso
    Então continuo na versão A, na Ave-Maria 5 de 10 da dezena 2
    Quando concluo o terço sem fechar nem recarregar a aplicação
    Então todo o terço foi mostrado com a versão A
    Quando fecho a aplicação e volto a abri-la
    Então a aplicação usa a versão B

  @RNF-03 @RF-06
  Esquema do Cenário: Aplicar a versão nova na abertura seguinte ou ao recarregar
    Dado que interrompi um terço na versão A, na Ave-Maria 4 de 10 da dezena 2
    E que uma versão B ficou disponível e já está pronta a usar no aparelho
    Quando <acao>
    Então a aplicação usa a versão B
    Quando retomo a sessão
    Então vejo "Ave-Maria 4 de 10" na posição "Dezena 2, conta pequena 4"
    E vejo o mesmo mistério de antes
    E o contador mostra 16 de 53 Ave-Marias concluídas

    Exemplos:
      | acao                                                  |
      | fecho a aplicação e volto a abri-la                   |
      | recarrego a aplicação                                 |
      | fecho a aplicação e volto a abri-la sem rede |

  @RNF-03
  Cenário: Não mudar de versão fora de uma abertura ou recarregamento
    Dado que estou no ecrã inicial da versão A sem sessão em curso
    Quando fica disponível a versão B
    Então continuo a ver a versão A
    Quando recarrego a aplicação
    Então a aplicação usa a versão B

  @futuro @homilia
  Cenário: A futura homilia não bloqueia o terço
    # Requisito para uma versão futura; a homilia está fora do MVP.
    Dado que uma versão futura inclui a homilia diária em áudio
    E que a homilia não está disponível
    Quando começo um novo terço
    Então posso percorrer e concluir o terço sem ouvir a homilia
