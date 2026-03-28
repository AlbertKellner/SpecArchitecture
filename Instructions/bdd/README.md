# BDD - Desenvolvimento Orientado por Comportamento

## Quando usar BDD

BDD deve ser utilizado quando o comportamento do sistema se beneficia de especificação por cenários concretos. Situações típicas:

- **Regras de negócio com múltiplos caminhos**: quando uma funcionalidade possui variações de comportamento dependendo de condições (caminho feliz, validações, exceções).
- **Comportamento observável pelo usuário ou consumidor**: quando o resultado esperado pode ser descrito em termos de ações e respostas do sistema.
- **Comunicação entre papéis**: quando é necessário alinhar entendimento entre quem define requisitos, quem implementa e quem valida.
- **Critérios de aceitação verificáveis**: quando os critérios podem ser expressos como cenários Dado/Quando/Então.

## Quando BDD NÃO é necessário

Nem toda mudança precisa de BDD. Exemplos de situações em que cenários Gherkin não são obrigatórios:

- **Refatorações internas** que não alteram comportamento observável.
- **Correções triviais** (typos, ajustes de configuração, atualizações de dependência).
- **Mudanças puramente técnicas** sem impacto em regras de negócio ou contratos.
- **Código de infraestrutura** que não representa comportamento de domínio.

A ausência de BDD não significa ausência de testes. Testes unitários e de integração continuam sendo necessários conforme o caso.

## Relação com regras de negócio, contratos e implementação

- **Regras de negócio**: cada cenário BDD deve, quando aplicável, referenciar a regra de negócio que motiva aquele comportamento. Regras de negócio são definidas em `Instructions/business/business-rules.md`.
- **Contratos**: cenários BDD podem validar comportamentos que se manifestam através de contratos (APIs, mensagens, schemas). Mudanças em cenários podem indicar necessidade de atualizar contratos e vice-versa. Veja `Instructions/contracts/README.md`.
- **Implementação**: cenários descrevem *o que* o sistema faz, não *como* faz. A implementação é livre para mudar desde que os cenários continuem passando.

## Propagação de impacto

Quando cenários BDD são alterados, considere:

1. **Regras de negócio**: a mudança reflete uma alteração na regra? Se sim, atualize `Instructions/business/business-rules.md`.
2. **Contratos**: o cenário alterado implica mudança em contratos de API, mensagens ou schemas? Se sim, atualize os artefatos em `Instructions/contracts/`.
3. **Implementação**: a mudança no cenário exige ajuste no código? Se sim, implemente as alterações necessárias.
4. **Outros cenários**: a mudança pode tornar outros cenários inconsistentes? Revise cenários relacionados.

## Referências

- [Regras de Negócio](../business/business-rules.md)
- [Contratos](../contracts/README.md)
- [Convenções BDD](./conventions.md)
- [Exemplo de Feature](./example.feature)
