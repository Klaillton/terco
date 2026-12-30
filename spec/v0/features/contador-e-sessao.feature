# language: pt
@fatia-1 @RF-03 @RF-04 @RF-06 @RF-07
Funcionalidade: Contador de contas e retoma da sessão
  Para corrigir enganos e interromper a oração
  Como pessoa que reza
  Quero avançar, voltar e retomar o terço no mesmo ponto

  Contexto:
    Dado que a aplicação terminou a primeira abertura
    E que não existe nenhuma sessão em curso

  @RF-04
  Cenário: Não voltar antes do primeiro passo
    Dado que comecei um novo terço
    Quando olho para o passo "Sinal da Cruz"
    Então a ação "Voltar" está indisponível
    E continuo no passo "Sinal da Cruz"

  @RF-03 @RF-04
  Cenário: Avançar e voltar entre Ave-Marias
    Dado que estou na Ave-Maria 4 de 10 da dezena 2
    E o contador mostra 16 de 53 Ave-Marias concluídas
    Quando avanço 1 passo
    Então vejo "Ave-Maria 5 de 10" na posição "Dezena 2, conta pequena 5"
    E o contador mostra 17 de 53 Ave-Marias concluídas
    Quando volto 1 passo
    Então vejo "Ave-Maria 4 de 10" na posição "Dezena 2, conta pequena 4"
    E o contador mostra 16 de 53 Ave-Marias concluídas

  @RF-03 @RF-04
  Cenário: Voltar ao longo de uma mudança de dezena
    Dado que estou no anúncio da dezena 3
    Quando volto 1 passo
    Então vejo "Ó meu Jesus" da dezena 2 na posição "Dezena 2, conta pequena 10"
    Quando volto 1 passo
    Então vejo "Glória" da dezena 2 na posição "Dezena 2, conta pequena 10"
    E o contador mostra 23 de 53 Ave-Marias concluídas
    Quando volto 1 passo
    Então vejo "Ave-Maria 10 de 10" na posição "Dezena 2, conta pequena 10"
    E o contador mostra 22 de 53 Ave-Marias concluídas
    Quando avanço 3 passos
    Então vejo o anúncio e o mistério da dezena 3
    E o contador mostra 23 de 53 Ave-Marias concluídas

  @RF-04
  Cenário: Voltar da primeira dezena até ao início
    Dado que estou no anúncio da dezena 1
    Quando volto todos os passos até ao início
    Então vejo, pela ordem inversa, todos os passos iniciais
    E termino no passo "Sinal da Cruz"
    E o contador mostra 0 de 53 Ave-Marias concluídas

  @RF-05 @RF-04
  Cenário: Voltar antes de concluir
    Dado que estou na Salve Rainha
    Quando volto 1 passo
    Então vejo "Ó meu Jesus" da dezena 5
    E o terço não está marcado como concluído

  @RF-06 @RNF-02
  Esquema do Cenário: Retomar uma sessão interrompida sem rede
    Dado que estou <passo>
    Quando <interrupcao>
    E a aplicação está sem rede
    E retomo a sessão
    Então vejo exatamente <passo>
    E vejo a mesma posição no terço, o mesmo mistério e os mesmos contadores de antes da interrupção
    Quando avanço 1 passo
    Então vejo o passo seguinte da sequência

    Exemplos:
      | passo                                | interrupcao                                                    |
      | na Cruz, no Credo                    | fecho a aplicação logo depois de chegar a esse passo e a reabro |
      | na Ave-Maria 4 de 10 da dezena 2     | fecho a aplicação logo depois de chegar a esse passo e a reabro |
      | no Glória da dezena 3                | recarrego a aplicação                                           |
      | no anúncio da dezena 5               | bloqueio o ecrã do telemóvel e depois desbloqueio-o             |
      | na Salve Rainha                      | passo a aplicação para segundo plano e depois regresso          |

  @RF-06
  Cenário: Guardar também quando se volta atrás
    Dado que estou na Ave-Maria 5 de 10 da dezena 2
    Quando volto 1 passo
    E fecho imediatamente a aplicação
    E volto a abrir a aplicação sem rede
    E retomo a sessão
    Então vejo "Ave-Maria 4 de 10" na posição "Dezena 2, conta pequena 4"
    E o contador mostra 16 de 53 Ave-Marias concluídas

  @RF-07
  Cenário: Cancelar o início de um novo terço
    Dado que tenho uma sessão interrompida na dezena 2
    Quando escolho "Começar novo terço"
    E cancelo a confirmação
    Então a sessão interrompida continua na dezena 2, no mesmo passo e na mesma conta

  @RF-07
  Cenário: Confirmar o início de um novo terço
    Dado que tenho uma sessão interrompida na dezena 2
    E que a data local do aparelho é 2027-01-03, domingo
    Quando escolho "Começar novo terço"
    E confirmo
    Então vejo o passo "Sinal da Cruz"
    E o contador mostra 0 de 53 Ave-Marias concluídas
    E a nova sessão usa os Mistérios Gloriosos

  @RNF-05
  Cenário: Avisar se o progresso não puder ser guardado
    Dado que comecei um novo terço
    E que o aparelho não permite guardar mais dados da aplicação
    Quando avanço 1 passo
    Então vejo um aviso de que o progresso não foi guardado e poderá não ser possível retomar
