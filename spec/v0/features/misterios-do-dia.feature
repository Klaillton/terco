# language: pt
# Fontes:
# https://www.vatican.va/content/john-paul-ii/pt/apost_letters/2002/documents/hf_jp-ii_apl_20021016_rosarium-virginis-mariae.html (n. 38)
# https://www.vatican.va/special/rosary/documents/misteri_po.html

@RF-01 @RF-08 @RF-09
Funcionalidade: Mistérios do dia
  Para meditar os mistérios correspondentes ao dia
  Como pessoa que reza
  Quero que a aplicação use a data e o fuso horário locais do meu aparelho

  Contexto:
    Dado que a aplicação terminou a primeira abertura
    E que a aplicação está sem rede
    E que não existe nenhuma sessão em curso

  Esquema do Cenário: Mostrar o conjunto de cada dia da semana
    Dado que o fuso horário do aparelho é "Europe/Lisbon"
    E que a data e hora locais são "<data> 09:00", <dia>
    Quando abro o ecrã inicial
    Então vejo os "<conjunto>"
    Quando começo um novo terço e percorro os 5 anúncios
    Então vejo os 5 mistérios de "<conjunto>" pela ordem de "contratos/misterios-por-dia.json"

    Exemplos:
      | data       | dia          | conjunto            |
      | 2026-12-28 | segunda-feira | Mistérios Gozosos   |
      | 2026-12-29 | terça-feira   | Mistérios Dolorosos |
      | 2026-12-30 | quarta-feira  | Mistérios Gloriosos |
      | 2026-12-31 | quinta-feira  | Mistérios Luminosos |
      | 2027-01-01 | sexta-feira   | Mistérios Dolorosos |
      | 2027-01-02 | sábado        | Mistérios Gozosos   |
      | 2027-01-03 | domingo       | Mistérios Gloriosos |

  Esquema do Cenário: Mudar os mistérios à meia-noite local
    Dado que o fuso horário do aparelho é "Europe/Lisbon"
    E que a data e hora locais são "<antes> 23:59", <dia_antes>
    E que o ecrã inicial mostra "<conjunto_antes>"
    Quando o relógio local passa para "<depois> 00:00", <dia_depois>
    Então o ecrã inicial passa a mostrar "<conjunto_depois>" sem precisar de recarregar

    Exemplos:
      | antes      | dia_antes    | conjunto_antes      | depois     | dia_depois    | conjunto_depois     |
      | 2026-12-31 | quinta-feira | Mistérios Luminosos | 2027-01-01 | sexta-feira   | Mistérios Dolorosos |
      | 2027-01-02 | sábado       | Mistérios Gozosos   | 2027-01-03 | domingo       | Mistérios Gloriosos |
      | 2027-01-03 | domingo      | Mistérios Gloriosos | 2027-01-04 | segunda-feira | Mistérios Gozosos   |

  Esquema do Cenário: Usar o fuso horário do aparelho e não uma referência comum
    Dado que o instante atual é 2027-01-03T01:00:00Z
    E que o fuso horário do aparelho é "<fuso>"
    Quando abro o ecrã inicial
    Então a data local é "<data>", <dia>
    E vejo os "<conjunto>"

    Exemplos:
      | fuso              | data       | dia     | conjunto            |
      | Europe/Lisbon     | 2027-01-03 | domingo | Mistérios Gloriosos |
      | America/Sao_Paulo | 2027-01-02 | sábado  | Mistérios Gozosos   |

  Cenário: Alterar o fuso horário do aparelho no ecrã inicial
    Dado que o instante atual é 2027-01-03T01:00:00Z
    E que o fuso horário do aparelho é "America/Sao_Paulo"
    E que o ecrã inicial mostra os Mistérios Gozosos
    Quando altero o fuso horário do aparelho para "Europe/Lisbon"
    E regresso ao ecrã inicial
    Então vejo os Mistérios Gloriosos correspondentes a domingo

  Esquema do Cenário: Regressar à aplicação depois de passar a meia-noite
    Dado que estou no ecrã inicial no dia "<antes>"
    E que passo a aplicação para segundo plano
    Quando a data local muda para "<depois>", <dia>
    E <regresso>
    Então vejo os "<conjunto>"

    Exemplos:
      | antes      | depois     | dia           | regresso                                      | conjunto            |
      | 2027-01-02 | 2027-01-03 | domingo       | regresso à aplicação                          | Mistérios Gloriosos |
      | 2027-01-03 | 2027-01-04 | segunda-feira | fecho e volto a abrir a aplicação sem rede    | Mistérios Gozosos   |

  # Comportamento provisório: ver A4 em escopo-mvp.md.
  @RF-09
  Cenário: Manter os mistérios de uma sessão que passa a meia-noite
    Dado que comecei um novo terço em "2027-01-02 23:59", sábado, na hora local do aparelho
    E que estou na Ave-Maria 4 de 10 da dezena 2
    Quando o relógio local passa para "2027-01-03 00:00", domingo
    Então continuo na Ave-Maria 4 de 10 da dezena 2
    E a sessão mantém os Mistérios Gozosos
    Quando fecho a aplicação e a volto a abrir sem rede
    E retomo a sessão
    Então continuo na Ave-Maria 4 de 10 da dezena 2 com os Mistérios Gozosos
    Quando concluo o terço e volto ao ecrã inicial
    Então vejo os Mistérios Gloriosos correspondentes a domingo
