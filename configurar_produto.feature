Feature: Configurar produto
    Como cliente da EBAC-SHOP
    Quero configurar meu produto de acordo com meu tamanho e gosto
    E escolher a quantidade
    Para depois inserir no carrinho

    Background:
        Given que o cliente acessa a página do produto

    Scenario: Seleção obrigatória de cor, tamanho e quantidade
        When o cliente não seleciona cor, tamanho ou quantidade
        Then o sistema deve exibir uma mensagem de alerta "Selecione cor, tamanho e quantidade"

    Scenario: Limite de quantidade por produto
        When o cliente seleciona 11 produtos
        Then o sistema deve exibir a mensagem "Quantidade máxima permitida é 10"

    Scenario: Limpar seleção
        Given que o cliente selecionou cor, tamanho e quantidade
        When o cliente clicar no botão "Limpar"
        Then o sistema deve retornar ao estado original
