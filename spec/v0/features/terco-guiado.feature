# language: pt
# Sequência provisória (ver A1 em escopo-mvp.md).
# Fontes: https://www.vatican.va/content/john-paul-ii/pt/apost_letters/2002/documents/hf_jp-ii_apl_20021016_rosarium-virginis-mariae.html (n. 29–38)
# https://www.vatican.va/special/rosary/documents/misteri_po.html
# https://a12.com/santuario/reze-no-santuario/terco-virtual/gloriosos/

@RF-01 @RF-02 @RF-03 @RF-05 @RF-11
Funcionalidade: Terço guiado passo a passo
  Para rezar o terço ao meu ritmo
  Como pessoa que reza
  Quero ver cada etapa e cada oração pela ordem certa

  Contexto:
    Dado que a aplicação terminou a primeira abertura
    E que não existe nenhuma sessão em curso

  @RF-01
  Cenário: Começar o terço do dia
    Dado que a data local do aparelho é 2027-01-04, segunda-feira
    Quando abro o ecrã inicial
    Então vejo os Mistérios Gozosos e os seus 5 mistérios por ordem
    Quando começo um novo terço
    Então vejo o passo "Sinal da Cruz" na posição "Cruz"
    E o contador mostra 0 de 53 Ave-Marias concluídas

  @RF-02 @RF-03
  Cenário: Rezar as orações iniciais
    Dado que comecei um novo terço
    Então percorro, avançando um passo de cada vez, os seguintes passos:
      | passo              | posição                   | Ave-Marias concluídas ao chegar |
      | Sinal da Cruz      | Cruz                      | 0                               |
      | Credo              | Cruz                      | 0                               |
      | Pai-Nosso          | Conta grande inicial      | 0                               |
      | Ave-Maria 1 de 3   | Conta pequena inicial 1   | 0                               |
      | Ave-Maria 2 de 3   | Conta pequena inicial 2   | 1                               |
      | Ave-Maria 3 de 3   | Conta pequena inicial 3   | 2                               |
      | Glória             | Conta pequena inicial 3   | 3                               |

  @RF-02 @RF-03
  Esquema do Cenário: Rezar uma dezena completa
    Dado que a data local do aparelho é 2027-01-04, segunda-feira
    E que comecei um novo terço
    Quando avanço até ao anúncio da dezena <dezena>
    Então vejo "Dezena <dezena> de 5"
    E vejo o anúncio "<misterio>"
    E o contador mostra <antes> de 53 Ave-Marias concluídas
    Quando avanço 1 passo
    Então vejo "Pai-Nosso" na posição "<posicao>"
    Quando avanço 1 passo
    Então vejo "Ave-Maria 1 de 10" na posição "Dezena <dezena>, conta pequena 1"
    Quando avanço 9 passos
    Então percorri nesta dezena as Ave-Marias de 1 a 10, cada uma uma única vez e por ordem
    E vejo "Ave-Maria 10 de 10" na posição "Dezena <dezena>, conta pequena 10"
    E o contador mostra <penultima> de 53 Ave-Marias concluídas
    Quando avanço 1 passo
    Então vejo "Glória" na posição "Dezena <dezena>, conta pequena 10"
    E o contador mostra <depois> de 53 Ave-Marias concluídas
    Quando avanço 1 passo
    Então vejo "Ó meu Jesus" na posição "Dezena <dezena>, conta pequena 10"
    Quando avanço 1 passo
    Então vejo "<seguinte>"

    Exemplos:
      | dezena | misterio                                       | posicao                         | antes | penultima | depois | seguinte              |
      | 1      | Anunciação a Maria                             | Conta grande da dezena 1        | 3     | 12        | 13     | Anúncio da dezena 2   |
      | 2      | Visitação de Nossa Senhora a sua prima Isabel  | Conta grande da dezena 2        | 13    | 22        | 23     | Anúncio da dezena 3   |
      | 3      | Nascimento de Jesus                            | Conta grande da dezena 3        | 23    | 32        | 33     | Anúncio da dezena 4   |
      | 4      | Apresentação do Menino Jesus no Templo         | Conta grande da dezena 4        | 33    | 42        | 43     | Anúncio da dezena 5   |
      | 5      | Perda e encontro do Menino Jesus no Templo     | Conta grande da dezena 5        | 43    | 52        | 53     | Salve Rainha          |

  @RF-02 @RF-05
  Cenário: Concluir um terço inteiro
    Dado que comecei um novo terço
    Quando avanço 77 vezes a partir do Sinal da Cruz
    Então percorri 78 passos na ordem definida na sequência
    E percorri 1 Sinal da Cruz, 1 Credo, 6 Pai-Nossos, 53 Ave-Marias, 6 Glórias, 5 anúncios de mistérios, 5 Ó meu Jesus e 1 Salve Rainha
    E vejo a "Salve Rainha"
    E o terço ainda não está marcado como concluído
    Quando avanço 1 passo
    Então vejo o ecrã de terço concluído
    E o contador mostra 53 de 53 Ave-Marias concluídas
    Quando fecho e volto a abrir a aplicação
    Então não me é oferecida a retoma do terço concluído

  @RF-04
  Cenário: Não avançar automaticamente
    Dado que estou no anúncio da dezena 1
    Quando permaneço nesse passo durante 5 minutos sem tocar em nada
    Então continuo no anúncio da dezena 1
    # A duração de 5 minutos é apenas um tempo de teste, não uma regra de oração.

  @RF-11
  Cenário: Mostrar os textos com fonte
    Dado que comecei um novo terço
    Quando percorro todos os passos até à Salve Rainha
    Então cada oração mostra exatamente o texto registado em "contratos/oracoes.json"
    E cada mistério mostra exatamente o título registado em "contratos/misterios-por-dia.json"
    E posso consultar o URL da fonte de cada oração e de cada mistério

  @RF-11
  Cenário: Não apresentar um texto não verificado como oração
    Dado que uma oração de teste tem o estado "nao_verificado"
    Quando a aplicação mostra esse passo
    Então mostra que o texto não está verificado
    E não apresenta nenhum texto alternativo inventado
