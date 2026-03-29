# Skill: Revisão de Alinhamento

## Descrição

Skill responsável por revisar a coerência entre todos os artefatos do repositório — código, documentação de governança, BDD, contratos, glossário, decisões arquiteturais, snippets canônicos, premissas e dúvidas abertas. Detecta inconsistências, divergências terminológicas, conflitos de regras, lacunas de cobertura e desalinhamentos entre fontes de verdade.

## Natureza Operacional

Esta skill apoia o comportamento persistente do repositório. Ela **não exige que o usuário invoque comandos especiais** — é ativada automaticamente sempre que uma revisão de coerência é necessária ou solicitada. Existe para reforçar o modelo operacional do repositório e deve ser compatível com o contexto específico acumulado nas sessões anteriores.

## Quando Usar

- Usuário solicita revisão de consistência entre artefatos
- Após série de mudanças que podem ter gerado divergências
- Quando há suspeita de desalinhamento entre código e governança
- Quando contrato, BDD ou regra de negócio foi alterado e é necessário verificar impacto
- Quando o repositório acumulou mudanças incrementais que podem ter introduzido inconsistências
- Periodicamente, como higiene do repositório

## Entradas Esperadas

- Escopo da revisão (completa ou focada em artefatos específicos)
- Estado atual de todos os artefatos em `Instructions/`
- Código-fonte do projeto (quando aplicável)
- Contexto acumulado da conversa atual

## Workflow Interno

### Passo 1 — Identificar Artefatos a Revisar
Mapear todos os artefatos no escopo:
- **Código-fonte**: implementações existentes
- **Regras de negócio**: `Instructions/business/business-rules.md`, `Instructions/business/invariants.md`
- **Workflows**: `Instructions/business/workflows.md`
- **Modelo de domínio**: `Instructions/business/domain-model.md`
- **Arquitetura**: `Instructions/architecture/technical-overview.md`, `Instructions/architecture/patterns.md`, `Instructions/architecture/engineering-principles.md`
- **Decisões**: `Instructions/architecture/architecture-decisions.md`, `Instructions/decisions/`
- **BDD**: `Instructions/bdd/`
- **Contratos**: `Instructions/contracts/`
- **Glossário**: `Instructions/glossary/ubiquitous-language.md`
- **Snippets canônicos**: `Instructions/snippets/canonical-snippets.md`
- **Premissas**: `Instructions/business/assumptions.md`
- **Nomenclatura**: `Instructions/architecture/naming-conventions.md`
- **Estrutura de pastas**: `Instructions/architecture/folder-structure.md`

### Passo 2 — Verificar Consistência Entre Artefatos
- Terminologia usada no código corresponde ao glossário?
- Regras de negócio documentadas estão refletidas no código?
- Contratos (OpenAPI, AsyncAPI) estão alinhados com implementação?
- BDD cobre os cenários derivados das regras de negócio?
- Decisões arquiteturais registradas estão sendo seguidas no código?
- Padrões técnicos documentados estão sendo aplicados?
- Nomenclatura do código segue convenções registradas?

### Passo 3 — Detectar Inconsistências
Categorias de inconsistência:
- **Divergência terminológica**: termo usado no código difere do glossário
- **Conflito de regras**: implementação contradiz regra de negócio documentada
- **BDD desatualizado**: cenário BDD não reflete regra de negócio atual
- **Contrato desalinhado**: contrato não corresponde à implementação ou à regra de negócio
- **Decisão arquitetural violada**: código não segue decisão registrada
- **Snippet canônico divergente**: implementação difere de snippet marcado como normativo
- **Premissa obsoleta**: premissa adotada já foi esclarecida mas não consolidada

### Passo 4 — Identificar Lacunas
- Regra de negócio sem cenário BDD correspondente (quando deveria ter)
- Contrato sem schema atualizado
- Decisão arquitetural sem ADR formal (quando significativa)
- Termo de domínio usado mas ausente do glossário
- Workflow documentado sem regra de negócio correspondente
- Invariante sem validação no código

### Passo 5 — Reportar Conflitos Encontrados
Para cada conflito/inconsistência, informar:
- Artefatos envolvidos (com caminhos)
- Natureza do conflito
- Severidade (bloqueante / não bloqueante)
- Impacto potencial se não resolvido

### Passo 6 — Sugerir Resoluções Coerentes
- Seguir prioridade de fontes de verdade conforme `.claude/rules/source-of-truth-priority.md`
- Regra fundamental: **comportamento de negócio prevalece sobre preferência arquitetural**
- Sugerir ação corretiva para cada conflito
- Indicar qual artefato deve ser ajustado

## Saídas Esperadas

- Relatório de consistência com:
  - Lista de inconsistências encontradas (categorizadas por tipo e severidade)
  - Lista de lacunas identificadas
  - Sugestões de resolução para cada item
  - Artefatos que precisam de atualização
- Quando nenhum problema for encontrado: confirmação explícita de alinhamento

## Arquivos de Governança Relacionados

- `.claude/rules/source-of-truth-priority.md`
- `.claude/rules/implementation-alignment.md`
- `.claude/rules/architecture-governance.md`
- `.claude/rules/business-ingestion.md`
- `.claude/rules/change-propagation.md`
- `.claude/rules/naming-governance.md`
- `Instructions/business/` (todos os artefatos)
- `Instructions/architecture/` (todos os artefatos)
- `Instructions/contracts/`
- `Instructions/bdd/`
- `Instructions/glossary/ubiquitous-language.md`
- `Instructions/snippets/canonical-snippets.md`
- `Instructions/decisions/`
