# Linguagem Ubíqua do Repositório

## Propósito

Este glossário define a terminologia canônica deste repositório. Todos os artefatos de governança, instruções, BDD, contratos, código e documentação devem usar os termos aqui definidos de forma consistente.

Quando um novo termo de domínio ou técnico for introduzido, ele deve ser registrado aqui antes de ser usado nos demais artefatos.

---

## Termos do Framework de Governança

### Governança
- **Definição:** Conjunto de regras, decisões, restrições, terminologia, comportamentos e padrões persistidos neste repositório que orientam todo trabalho futuro.
- **Sinônimos permitidos:** sistema de governança, framework de governança
- **Termos proibidos:** não usar "documentação" como sinônimo de governança (documentação é passiva; governança é normativa)
- **Contexto:** A governança é consultada e atualizada antes da implementação quando definições duráveis estão envolvidas.
- **Exemplo:** "A governança exige que regras de negócio sejam atualizadas antes de alterar o código."

### Regra (Rule)
- **Definição:** Instrução operacional normativa que governa o comportamento do assistente neste repositório. Armazenada em `.claude/rules/`.
- **Sinônimos permitidos:** rule, regra operacional
- **Termos proibidos:** não confundir com "regra de negócio" (que pertence a `Instructions/business/`)
- **Contexto:** Rules definem como o assistente opera; regras de negócio definem como o domínio funciona.

### Skill
- **Definição:** Workflow estruturado que orienta o assistente em tarefas específicas. Armazenada em `.claude/skills/*/SKILL.md`.
- **Sinônimos permitidos:** habilidade, capacidade
- **Termos proibidos:** não usar "comando" como sinônimo (skills não exigem invocação explícita)
- **Contexto:** Skills apoiam o comportamento persistente do repositório e são ativadas automaticamente pelo contexto da solicitação.

### Hook
- **Definição:** Script ou configuração que reforça comportamento operacional por meio de automação. Armazenado em `.claude/hooks/`.
- **Sinônimos permitidos:** gatilho, automação
- **Contexto:** Hooks são placeholders durante o bootstrap e devem ser adaptados quando a stack se tornar concreta.

### Contrato
- **Definição:** Artefato formal que define interfaces, payloads, mensagens, schemas ou integrações. Não se restringe a APIs HTTP.
- **Sinônimos permitidos:** contract, especificação de interface
- **Termos proibidos:** não usar "documentação de API" como sinônimo exclusivo (contratos vão além de HTTP)
- **Contexto:** Inclui OpenAPI, AsyncAPI, JSON Schema, contratos de mensagens, schemas de eventos e qualquer formalização de interface.
- **Exemplo:** "O contrato AsyncAPI define o payload do evento item.criado."

### Invariante
- **Definição:** Condição que SEMPRE deve ser verdadeira no sistema, independentemente do estado.
- **Sinônimos permitidos:** invariant, restrição absoluta
- **Contexto:** Violação de invariante indica erro no sistema. Armazenado em `Instructions/business/invariants.md`.

### BDD (Behavior-Driven Development)
- **Definição:** Especificação de comportamento por meio de cenários em formato Gherkin.
- **Sinônimos permitidos:** cenários comportamentais, especificação por exemplos
- **Contexto:** BDD não é obrigatório para toda mudança. Usar quando o comportamento se beneficiar de especificação por cenários.

### ADR (Architecture Decision Record)
- **Definição:** Registro formal de decisão arquitetural, incluindo contexto, alternativas, consequências e trade-offs.
- **Sinônimos permitidos:** decisão arquitetural, registro de decisão
- **Contexto:** Armazenado em `Instructions/decisions/`. Formato: `ADR-NNN-titulo.md`.

### Snippet Normativo
- **Definição:** Trecho de código, configuração ou artefato fornecido pelo usuário com instrução explícita de preservação literal.
- **Sinônimos permitidos:** trecho canônico, snippet obrigatório
- **Termos proibidos:** não confundir com "exemplo" (exemplos podem ser adaptados; normativos devem ser preservados)
- **Contexto:** O usuário indica explicitamente que o trecho deve ser copiado na íntegra, preservado exatamente ou aplicado literalmente.

### Snippet Ilustrativo
- **Definição:** Trecho fornecido como exemplo, referência, inspiração ou base para adaptação.
- **Sinônimos permitidos:** exemplo, referência
- **Contexto:** Pode ser adaptado, reestruturado ou reescrito conforme o contexto do projeto.

### Padrão Preferencial
- **Definição:** Trecho que indica a abordagem desejada pelo usuário, sem exigir cópia literal.
- **Sinônimos permitidos:** abordagem preferida
- **Contexto:** Deve influenciar a solução, mas permite adaptações desde que a intenção permaneça reconhecível.

### Referência Técnica Contextual
- **Definição:** Trecho que serve para mostrar intenção técnica, esclarecer comportamento ou contextualizar um requisito.
- **Sinônimos permitidos:** contexto técnico, referência auxiliar
- **Contexto:** Não exige cópia literal. Influencia classificação, desenho, validação ou implementação.

### Premissa (Assumption)
- **Definição:** Suposição adotada pelo assistente quando informação completa não está disponível.
- **Sinônimos permitidos:** suposição, hipótese de trabalho
- **Contexto:** Premissas operacionais ficam em `assumptions-log.md`. Premissas de negócio ficam em `Instructions/business/assumptions.md`.

### Dúvida Ativa (Open Question)
- **Definição:** Questão ou ambiguidade ainda não resolvida que pode afetar implementação ou governança.
- **Sinônimos permitidos:** questão aberta, pendência
- **Contexto:** Armazenada em `open-questions.md`. Deve ser removida quando resolvida.

### Propagação
- **Definição:** Avaliação e atualização de artefatos impactados quando uma definição muda.
- **Sinônimos permitidos:** propagação de impacto, cascata de mudanças
- **Contexto:** Quando uma regra de negócio muda, avaliar impacto em BDD, contratos, glossário e implementação.

### Fonte de Verdade (Source of Truth)
- **Definição:** Artefato que prevalece em caso de conflito, conforme a hierarquia de prioridade definida.
- **Sinônimos permitidos:** referência autoritativa
- **Contexto:** Prioridade: contratos/snippets canônicos > BDD > regras de negócio > arquitetura > convenções.

### Definição Durável
- **Definição:** Qualquer adição ou mudança que deve persistir como conhecimento do repositório e guiar trabalho futuro.
- **Sinônimos permitidos:** conhecimento persistente, definição permanente
- **Contexto:** Inclui regras, decisões, restrições, terminologia, comportamentos, padrões e snippets canônicos.

### Modelo Operacional
- **Definição:** Documento que consolida o comportamento de runtime do repositório — como mensagens são interpretadas, classificadas e processadas.
- **Sinônimos permitidos:** modelo de operação
- **Contexto:** Definido em `Instructions/operating-model.md`.

### Normalização
- **Definição:** Processo de converter linguagem natural imperfeita em linguagem técnica clara antes de persistir.
- **Sinônimos permitidos:** normalização semântica
- **Contexto:** Erros de escrita, frases fragmentadas e ambiguidades devem ser normalizados — nunca persistidos como formulação bruta.

### Pipeline de Execução
- **Definição:** Sequência obrigatória de 13 passos que o assistente segue para toda mensagem do usuário.
- **Sinônimos permitidos:** fluxo de processamento
- **Contexto:** Definido em `Instructions/operating-model.md`.

---

## Termos de Domínio do Projeto

> Esta seção será preenchida conforme o domínio específico do projeto for sendo definido.

| Termo | Definição | Sinônimos Permitidos | Termos Proibidos | Contexto | Exemplos | Notas |
|-------|-----------|---------------------|-----------------|----------|----------|-------|
| *(a ser preenchido)* | | | | | | |

---

## Instruções Operacionais

- Quando um novo termo for introduzido no repositório, registrá-lo aqui antes de usá-lo nos demais artefatos.
- Quando um termo existente for alterado, propagar a mudança para todos os artefatos que o referenciam.
- Quando houver ambiguidade terminológica, consultar este glossário como referência autoritativa.
- Termos proibidos não devem ser usados em artefatos de governança, BDD, contratos ou código para evitar confusão.
- A seção de domínio do projeto deve crescer organicamente conforme o contexto específico do repositório evolui.

---

## Documentos Relacionados

- [Modelo Operacional](../operating-model.md)
- [Convenções de Nomenclatura](../architecture/naming-conventions.md)
- [Regras de Negócio](../business/business-rules.md)
- [Governança de Nomenclatura](../../.claude/rules/naming-governance.md)
