# Modelo de Domínio

## Propósito

Este documento descreve o modelo de domínio do repositório — as entidades, agregados, value objects, relacionamentos e limites de contexto que formam a estrutura conceitual do sistema. O modelo de domínio é a linguagem compartilhada entre negócio e implementação.

Este documento não é código nem diagrama UML. É uma descrição viva das abstrações do domínio, mantida em sincronia com o entendimento atual do negócio.

---

## Instruções Operacionais

### Como o modelo evolui

1. Novas entidades, agregados ou value objects são adicionados quando workflows, regras de negócio ou cenários BDD revelam conceitos ainda não registrados.
2. Cada adição deve ser justificada por pelo menos um artefato existente (workflow, regra de negócio, cenário BDD ou contrato).
3. Ao adicionar, preencha todos os campos obrigatórios do template correspondente.
4. Ao alterar, atualize o campo `Última atualização` e revise os artefatos relacionados.

### Como evitar model rot

- Revise o modelo sempre que uma nova regra de negócio, workflow ou invariante for adicionada.
- Se um conceito do modelo não é referenciado por nenhum artefato, questione se ele ainda é relevante.
- Se dois conceitos parecem redundantes, unifique-os ou documente explicitamente a distinção.
- Nunca deixe entidades "órfãs" — sem relacionamentos, sem comportamentos, sem justificativa.

### Convenções

- Nomes de entidades e value objects devem usar a linguagem do domínio (ubiquitous language), não termos técnicos.
- Relacionamentos devem ser descritos em linguagem natural, indicando cardinalidade e direção.
- Invariantes de entidade devem referenciar invariantes do sistema (`invariants.md`) quando aplicável.

---

## Limites de Contexto (Bounded Contexts)

_Nenhum limite de contexto definido ainda. Adicione conforme o domínio for mapeado._

```
### [Nome do Contexto]

- **Descrição:** [Responsabilidade deste contexto]
- **Entidades principais:** [Lista de entidades que pertencem a este contexto]
- **Interfaces com outros contextos:** [Como este contexto se comunica com outros]
```

---

## Entidades

_Nenhuma entidade registrada ainda. Utilize o template abaixo para adicionar a primeira entidade._

```
### [Nome da Entidade]

- **Descrição:** [O que esta entidade representa no domínio]
- **Atributos:**
  - [nome_do_atributo]: [tipo] — [descrição]
- **Comportamentos:**
  - [nome_do_comportamento]: [descrição do que faz e quando é invocado]
- **Invariantes:** [Condições que sempre devem ser verdadeiras para esta entidade, com referência a invariants.md se aplicável]
- **Relacionamentos:**
  - [tipo de relação] com [outra entidade] — [descrição e cardinalidade]
- **Artefatos relacionados:** [Regras de negócio, workflows, contratos, cenários BDD]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
```

---

## Agregados

_Nenhum agregado registrado ainda._

```
### [Nome do Agregado]

- **Raiz do agregado:** [Entidade raiz]
- **Descrição:** [Responsabilidade do agregado e limite transacional]
- **Entidades contidas:** [Lista de entidades que fazem parte deste agregado]
- **Value objects contidos:** [Lista de value objects]
- **Invariantes do agregado:** [Condições que o agregado como um todo deve garantir]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
```

---

## Value Objects

_Nenhum value object registrado ainda._

```
### [Nome do Value Object]

- **Descrição:** [O que este value object representa]
- **Atributos:**
  - [nome_do_atributo]: [tipo] — [descrição]
- **Regras de validação:** [Condições que tornam uma instância válida]
- **Igualdade:** [Como dois value objects deste tipo são comparados]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
```

---

## Relacionamentos

_Nenhum relacionamento registrado ainda. Esta seção consolida uma visão geral dos relacionamentos entre entidades, complementando o que está descrito em cada entidade individual._
