# Convenções BDD

## Formato Gherkin em Português

Todos os arquivos `.feature` devem utilizar Gherkin em português (PT-BR). As palavras-chave são:

| Gherkin (inglês) | Gherkin (português) |
|-------------------|---------------------|
| Feature           | Funcionalidade      |
| Scenario          | Cenário             |
| Scenario Outline  | Esquema do Cenário  |
| Given             | Dado                |
| When              | Quando              |
| Then              | Então               |
| And               | E                   |
| But               | Mas                 |
| Background        | Contexto            |
| Examples          | Exemplos            |
| Rule              | Regra               |

O cabeçalho `# language: pt` deve estar presente na primeira linha de cada arquivo `.feature`.

## Convenções de nomeação de cenários

- Cenários devem ter nomes descritivos que expressem o comportamento, não a implementação.
- Use frases curtas e objetivas.
- Evite nomes genéricos como "Teste 1" ou "Cenário de sucesso".
- Prefira descrever o resultado esperado ou a condição relevante.

**Bons exemplos:**
- `Cenário: Item criado com dados válidos`
- `Cenário: Rejeição por campo obrigatório ausente`
- `Cenário: Notificação enviada ao atingir limite`

**Exemplos a evitar:**
- `Cenário: Teste do endpoint`
- `Cenário: Fluxo principal`
- `Cenário: Erro`

## Organização de arquivos .feature

- Cada arquivo `.feature` deve cobrir uma funcionalidade ou agrupamento coeso de comportamentos.
- Nomeie arquivos em kebab-case: `gerenciamento-de-itens.feature`.
- Agrupe arquivos por domínio ou módulo quando houver muitos cenários.
- Mantenha cenários relacionados no mesmo arquivo quando fizer sentido.

## Foco no comportamento

Cenários devem descrever **o que** o sistema faz, não **como** faz:

- **Correto**: `Dado que existe um item com status "ativo"` (comportamento)
- **Incorreto**: `Dado que a tabela items tem um registro com status = 'ativo'` (implementação)

Evite referências a:
- Nomes de tabelas, colunas ou queries.
- Nomes de classes, métodos ou frameworks.
- Detalhes de infraestrutura (filas, tópicos, endpoints específicos).

## Relação com regras de negócio

- Cada cenário deve, quando aplicável, incluir um comentário ou tag referenciando a regra de negócio correspondente.
- Use tags no formato `@regra:RN-NNN` para associar cenários a regras.
- Uma regra de negócio pode ter múltiplos cenários. Um cenário pode estar associado a mais de uma regra.

Exemplo:
```gherkin
@regra:RN-001
Cenário: Item criado com dados válidos
  Dado que o usuário informou dados válidos para um novo item
  Quando o item é criado
  Então o item deve ser registrado com status "ativo"
```

## Quando criar novos cenários vs. atualizar existentes

**Crie um novo cenário quando:**
- Um comportamento novo é adicionado ao sistema.
- Uma nova variação de regra de negócio precisa ser coberta.
- O cenário existente não pode ser estendido sem perder clareza.

**Atualize um cenário existente quando:**
- O comportamento descrito mudou (e não foi adicionado um novo).
- A regra de negócio associada foi alterada.
- O cenário original contém imprecisões ou ambiguidades.

**Nunca** remova cenários sem justificativa explícita. Cenários removidos podem indicar perda de cobertura de regras.

## Boas práticas

1. **Um comportamento por cenário**: cada cenário deve validar um aspecto específico. Evite cenários longos que testam múltiplos comportamentos.
2. **Contexto compartilhado**: use `Contexto` (Background) para passos comuns a todos os cenários do arquivo, mas com moderação.
3. **Esquema do Cenário**: use para variações paramétrica do mesmo comportamento, evitando duplicação de cenários.
4. **Dados concretos**: prefira valores concretos nos exemplos (`"Caderno"`, `"2024-01-15"`) em vez de abstrações vagas.
5. **Independência**: cada cenário deve ser executável de forma isolada, sem depender da ordem de execução.
6. **Revisão cruzada**: ao alterar cenários, revise contratos e regras de negócio relacionados.
