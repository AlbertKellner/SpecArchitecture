# Contratos

## O que são contratos neste contexto

Contratos definem as interfaces formais do sistema: como componentes se comunicam, quais dados trafegam e quais estruturas são esperadas. Isso inclui, mas não se limita a:

- **Contratos HTTP** (APIs REST, GraphQL)
- **Contratos de mensagens** (eventos assíncronos, comandos em filas)
- **Schemas de dados** (estruturas de entrada, saída, persistência)
- **Interfaces operacionais** (webhooks, callbacks, formatos de arquivo)

Contratos **não** se restringem a APIs HTTP. Qualquer interface entre componentes que possua formato definido é um contrato.

## Quando contratos devem ser criados ou atualizados

- Quando uma nova interface de comunicação é introduzida (novo endpoint, novo evento, novo schema).
- Quando o formato de dados de uma interface existente muda (campos adicionados, removidos ou renomeados).
- Quando regras de validação mudam (campos que passam a ser obrigatórios, tipos alterados).
- Quando cenários BDD indicam comportamento que depende de um contrato ainda não documentado.
- Quando há integração com sistemas externos que exige acordo formal sobre formato.

## Quando contratos NÃO são necessários

- Interfaces internas de um mesmo módulo que não são expostas externamente.
- Estruturas de dados efêmeras usadas apenas em processamento interno.
- Protótipos ou experimentos que ainda não têm compromisso de estabilidade.
- Refatorações que não alteram a interface observável.

## Tipos de contrato suportados

| Tipo         | Formato        | Uso principal                          |
|--------------|----------------|----------------------------------------|
| OpenAPI      | YAML (3.x)    | APIs HTTP/REST                         |
| AsyncAPI     | YAML (2.x)    | Mensageria assíncrona (eventos, filas) |
| JSON Schema  | JSON           | Validação de estruturas de dados       |
| Outros       | Conforme o caso| Protobuf, Avro, GraphQL SDL, etc.      |

## Relação com regras de negócio e BDD

- **Regras de negócio** definem *o que* o sistema deve fazer. Contratos definem *como* essa informação trafega entre componentes.
- **Cenários BDD** validam comportamentos que frequentemente se manifestam através de contratos. Um cenário que descreve "o sistema deve retornar erro quando campo X está ausente" implica um contrato com validação sobre o campo X.
- Alterações em regras de negócio podem exigir alterações em contratos. Alterações em contratos podem exigir novos cenários BDD.

## Propagação de impacto

Quando um contrato é alterado, considere:

1. **Regras de negócio**: a mudança reflete alteração em regra? Atualize `Instructions/business/business-rules.md`.
2. **Cenários BDD**: existem cenários que dependem do contrato alterado? Revise e atualize em `Instructions/bdd/`.
3. **Implementação**: consumidores e produtores do contrato precisam ser ajustados.
4. **Outros contratos**: a mudança impacta schemas compartilhados ou eventos relacionados?
5. **Documentação**: exemplos válidos e inválidos devem ser atualizados para refletir o novo contrato.

## Estrutura da pasta contracts/

```
Instructions/contracts/
  README.md                  # Este arquivo
  openapi.yaml               # Contratos de API HTTP (OpenAPI 3.x)
  asyncapi.yaml              # Contratos de mensageria assíncrona (AsyncAPI 2.x)
  schemas/                   # JSON Schemas para validação de estruturas de dados
    example.schema.json      # Exemplo de schema
  examples/                  # Exemplos de payloads válidos e inválidos
    valid-example.json       # Exemplo conforme o schema
    invalid-example.json     # Exemplo com violação proposital (para referência)
```

Novos contratos devem seguir essa organização. Para domínios com muitos contratos, crie subpastas temáticas dentro de `schemas/` e `examples/`.

## Referências

- [Regras de Negócio](../business/business-rules.md)
- [BDD](../bdd/README.md)
- [Convenções BDD](../bdd/conventions.md)
