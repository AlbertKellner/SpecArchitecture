# language: pt

# Este arquivo demonstra a estrutura de um arquivo .feature válido em Gherkin PT-BR.
# Use-o como referência para criar novos cenários.

Funcionalidade: Gerenciamento de itens
  Como um usuário do sistema
  Eu quero gerenciar itens
  Para manter o catálogo organizado e atualizado

  # O bloco Contexto define passos executados antes de cada cenário deste arquivo.
  Contexto:
    Dado que o usuário está autenticado no sistema

  # Cenário de caminho feliz: descreve o comportamento esperado quando tudo está correto.
  @regra:RN-001
  Cenário: Criar item com dados válidos
    Dado que o usuário informou os seguintes dados para um novo item:
      | campo     | valor                  |
      | nome      | Caderno universitário  |
      | descricao | Caderno com 200 folhas |
    Quando o item é criado
    Então o item deve ser registrado com status "ativo"
    E a data de criação deve ser a data atual
    E o item deve possuir um identificador único

  # Cenário de validação: descreve o comportamento quando dados obrigatórios estão ausentes.
  @regra:RN-002
  Cenário: Rejeitar criação de item sem nome
    Dado que o usuário informou os seguintes dados para um novo item:
      | campo     | valor                  |
      | nome      |                        |
      | descricao | Caderno com 200 folhas |
    Quando o item é criado
    Então o item não deve ser registrado
    E o sistema deve informar que o campo "nome" é obrigatório

  # Cenário de exceção: descreve o comportamento em situações excepcionais ou de contorno.
  @regra:RN-003
  Cenário: Impedir criação de item com nome duplicado
    Dado que já existe um item com nome "Caderno universitário"
    E que o usuário informou os seguintes dados para um novo item:
      | campo     | valor                  |
      | nome      | Caderno universitário  |
      | descricao | Outro caderno          |
    Quando o item é criado
    Então o item não deve ser registrado
    E o sistema deve informar que já existe um item com esse nome
