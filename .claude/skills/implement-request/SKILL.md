# Skill: Implementação de Solicitação

## Descrição

Skill responsável por executar solicitações de implementação — novas funcionalidades, alterações, exclusões, implementações guiadas por regra ou atualizações baseadas em definições. Toda implementação é obrigatoriamente precedida por consulta à governança do repositório, garantindo que o código produzido esteja alinhado com regras de negócio, arquitetura, contratos, BDD e glossário.

## Natureza Operacional

Esta skill apoia o comportamento persistente do repositório. Ela **não exige que o usuário invoque comandos especiais** — é ativada automaticamente sempre que o usuário solicita qualquer tipo de implementação. Existe para reforçar o modelo operacional do repositório e deve ser compatível com o contexto específico acumulado nas sessões anteriores.

## Quando Usar

- Usuário solicita nova funcionalidade ou feature
- Usuário solicita alteração em funcionalidade existente
- Usuário solicita exclusão ou remoção de funcionalidade
- Usuário solicita implementação baseada em regra de negócio definida
- Usuário solicita atualização derivada de mudança em definição durável
- Usuário solicita refatoração guiada por padrão arquitetural
- Usuário solicita ajuste de contrato, schema ou evento

## Entradas Esperadas

- Mensagem do usuário descrevendo a implementação desejada
- Contexto acumulado da conversa atual
- Estado atual dos artefatos de governança em `Instructions/`
- Trechos de código fornecidos pelo usuário (quando houver)

## Workflow Interno

### Passo 1 — Interpretar Semanticamente a Solicitação
- Identificar o que o usuário deseja que seja implementado
- Distinguir entre requisitos explícitos e implícitos
- Identificar escopo da mudança (novo, alteração, exclusão, refatoração)

### Passo 2 — Consultar Governança Obrigatoriamente
Antes de escrever qualquer linha de código, consultar:
- **Regras de negócio** → `Instructions/business/business-rules.md`, `Instructions/business/invariants.md`
- **Workflows** → `Instructions/business/workflows.md`
- **Modelo de domínio** → `Instructions/business/domain-model.md`
- **Arquitetura** → `Instructions/architecture/technical-overview.md`, `Instructions/architecture/patterns.md`, `Instructions/architecture/engineering-principles.md`
- **Decisões arquiteturais** → `Instructions/architecture/architecture-decisions.md`, `Instructions/decisions/`
- **BDD** → `Instructions/bdd/`
- **Contratos** → `Instructions/contracts/`
- **Glossário** → `Instructions/glossary/ubiquitous-language.md`
- **Snippets canônicos** → `Instructions/snippets/canonical-snippets.md`
- **Premissas** → `Instructions/business/assumptions.md`
- **Nomenclatura** → `Instructions/architecture/naming-conventions.md`

### Passo 3 — Verificar Ambiguidades ANTES de Implementar
- Se a solicitação contém ambiguidade que impacta comportamento, contrato, segurança, persistência, mensageria ou modelagem → **não implementar até resolver**
- Ambiguidades bloqueantes devem ser registradas e reportadas ao usuário
- Ambiguidades não bloqueantes devem gerar premissa conservadora registrada em `Instructions/business/assumptions.md`

### Passo 4 — Classificar Trechos Técnicos do Usuário
Se o usuário forneceu trechos de código ou configuração:
- **Normativo**: copiar na íntegra, adaptação mínima apenas se inevitável
- **Ilustrativo**: interpretar a intenção, adaptar ao contexto do projeto
- **Preferencial**: manter abordagem geral, permitir adaptações moderadas
- **Contextual**: usar como apoio de entendimento, não copiar literalmente

### Passo 5 — Registrar Dúvidas/Premissas Quando Necessário
- Dúvidas bloqueantes → `Instructions/business/assumptions.md` (seção de perguntas abertas) ou arquivo dedicado
- Premissas adotadas → `Instructions/business/assumptions.md`
- Toda premissa deve declarar: o que foi assumido, por que, e impacto se estiver errada

### Passo 6 — Atualizar Governança Primeiro se Definição Durável For Nova/Alterada
- Se a solicitação de implementação contém implicitamente uma definição durável nova ou alterada, atualizar governança ANTES de implementar
- Aplicar a skill `ingest-definition` para o registro

### Passo 7 — Implementar Baseado nas Fontes de Verdade
- Código deve refletir regras de negócio documentadas
- Nomenclatura deve seguir glossário e convenções
- Estrutura deve seguir padrões arquiteturais registrados
- Contratos devem estar alinhados com `Instructions/contracts/`
- Preferência arquitetural **não pode invalidar** comportamento de negócio exigido

### Passo 8 — Relatório de Implementação
Informar ao usuário:
- Fontes de governança consultadas
- Snippets normativos preservados literalmente
- Snippets adaptados e justificativa da adaptação
- Premissas adotadas durante a implementação
- Conflitos detectados entre fontes (se houver)
- Propagações necessárias identificadas

## Saídas Esperadas

- Código implementado alinhado com governança
- Governança atualizada (quando a solicitação continha definição durável)
- Premissas registradas (quando aplicável)
- Relatório resumido: fontes consultadas, snippets normativos preservados, snippets adaptados, premissas, conflitos

## Arquivos de Governança Relacionados

- `.claude/rules/implementation-alignment.md`
- `.claude/rules/architecture-governance.md`
- `.claude/rules/business-ingestion.md`
- `.claude/rules/snippet-handling.md`
- `.claude/rules/ambiguity-handling.md`
- `.claude/rules/source-of-truth-priority.md`
- `.claude/rules/naming-governance.md`
- `.claude/rules/change-propagation.md`
- `Instructions/business/` (todos os artefatos)
- `Instructions/architecture/` (todos os artefatos)
- `Instructions/contracts/`
- `Instructions/bdd/`
- `Instructions/glossary/ubiquitous-language.md`
- `Instructions/snippets/canonical-snippets.md`
- `Instructions/decisions/`
