Feature: Cadastro para Checkout
    Como cliente da EBAC-SHOP
    Quero concluir meu cadastro
    Para finalizar minha compra

    Background:
        Given que o cliente acessa a tela de cadastro do checkout

    Scenario Outline: Cadastro com dados obrigatórios
        When o cliente preenche o campo nome "<nome>"
        And o campo e-mail "<email>"
        And o campo senha "<senha>"
        And clicar em "Cadastrar"
        Then o sistema deve exibir a mensagem "<mensagem>"

        Examples:
            | nome        | email           | senha  | mensagem                              |
            | Maria Silva | maria@email.com | 123456 | Cadastro realizado com sucesso        |
            | João Souza  | joaoemail.com   | 123456 | E-mail inválido                       |
            | Ana Costa   | ana@email.com   |        | Preencha todos os campos obrigatórios |
            |             | ana@email.com   | 123456 | Preencha todos os campos obrigatórios |
