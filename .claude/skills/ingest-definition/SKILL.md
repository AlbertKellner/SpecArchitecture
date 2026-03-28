# Skill: Ingestão de Definição Durável

## Descrição

Skill responsável por capturar, classificar e persistir definições duráveis introduzidas ou alteradas pelo usuário. Definições duráveis são informações que afetam permanentemente o comportamento do sistema, suas regras de negócio, sua arquitetura ou seus contratos. Esta skill garante que toda definição relevante seja normalizada, registrada no artefato correto e propagada para artefatos dependentes.

## Natureza Operacional

Esta skill apoia o comportamento persistente do repositório. Ela **não exige que o usuário invoque comandos especiais** — é ativada automaticamente sempre que uma mensagem contém definição durável. Existe para reforçar o modelo operacional do repositório e deve ser compatível com o contexto específico acumulado nas sessões anteriores.

## Quando Usar

- Usuário introduz uma nova regra de negócio, invariante, workflow ou definição de domínio
- Usuário define ou altera princípio técnico, padrão, restrição ou decisão arquitetural
- Usuário estabelece convenção de nomenclatura, estrutura de pastas ou padrão de organização
- Usuário define ou altera contrato (API, evento, schema)
- Usuário esclarece terminologia do domínio
- Usuário fornece definição que deve sobreviver além da sessão atual

## Entradas Esperadas

- Mensagem do usuário contendo definição durável (explícita ou implícita)
- Contexto acumulado da conversa atual
- Estado atual dos artefatos de governança em `Instructions/`

## Workflow Interno

### Passo 1 — Interpretar Semanticamente a Mensagem
- Extrair a definição durável do corpo da mensagem
- Separar informação durável de contexto transitório (explicações, exemplos descartáveis, comentários circunstanciais)
- Identificar se a definição é nova ou altera uma existente

### Passo 2 — Classificar: Governança Técnica ou de Negócio
- **Governança técnica**: stack, padrões, princípios, restrições, decisões arquiteturais, infraestrutura, organização de código
- **Governança de negócio**: regras de negócio, invariantes, workflows, domínio, terminologia, comportamentos esperados
- Se afetar ambos os escopos, registrar em cada local apropriado com referência cruzada

### Passo 3 — Identificar o Artefato de Destino em `Instructions/`
- Governança técnica:
  - Princípios → `Instructions/architecture/engineering-principles.md`
  - Padrões → `Instructions/architecture/patterns.md`
  - Restrições / visão geral → `Instructions/architecture/technical-overview.md`
  - Decisões → `Instructions/architecture/architecture-decisions.md` e `Instructions/decisions/`
  - Nomenclatura → `Instructions/architecture/naming-conventions.md`
  - Estrutura de pastas → `Instructions/architecture/folder-structure.md`
- Governança de negócio:
  - Regras → `Instructions/business/business-rules.md`
  - Invariantes → `Instructions/business/invariants.md`
  - Workflows → `Instructions/business/workflows.md`
  - Domínio → `Instructions/business/domain-model.md`
  - Premissas → `Instructions/business/assumptions.md`
- Contratos → `Instructions/contracts/`
- BDD → `Instructions/bdd/`
- Glossário → `Instructions/glossary/ubiquitous-language.md`

### Passo 4 — Normalizar para Linguagem Técnica Limpa
- Usar terminologia do glossário existente (`Instructions/glossary/ubiquitous-language.md`)
- Remover ambiguidades e linguagem coloquial
- Manter precisão semântica — não alterar o significado original

### Passo 5 — Atualizar a Governança PRIMEIRO
- Modificar o artefato de destino ANTES de qualquer implementação
- Seguir o formato e estrutura já existentes no artefato
- Não duplicar informação já presente

### Passo 6 — Propagar Impactos para Artefatos Relacionados
- Se regra de negócio nova/alterada → verificar se BDD precisa de atualização
- Se definição de domínio alterada → verificar glossário, contratos, modelo de domínio
- Se decisão arquitetural → verificar se requer ADR em `Instructions/decisions/`
- Se alteração de contrato → verificar se BDD e regras de negócio estão alinhados

### Passo 7 — Registrar Novo Termo no Glossário se Necessário
- Se a definição introduz termo novo ou redefine termo existente, atualizar `Instructions/glossary/ubiquitous-language.md`

### Passo 8 — Persistir Conhecimento Durável
- Registrar apenas informação que deve sobreviver entre sessões
- Não persistir detalhes transitórios (decisões de implementação pontuais, contexto de debugging, preferências momentâneas)

### Passo 9 — Informar ao Usuário
- Listar artefatos consultados
- Listar artefatos alterados
- Declarar premissas adotadas (se houver)
- Descrever propagação realizada

## Saídas Esperadas

- Artefato(s) de governança atualizados em `Instructions/`
- Glossário atualizado (quando aplicável)
- Relatório resumido: artefatos consultados, artefatos alterados, premissas adotadas, propagações realizadas

## Arquivos de Governança Relacionados

- `.claude/rules/business-ingestion.md`
- `.claude/rules/technical-ingestion.md`
- `.claude/rules/architecture-governance.md`
- `.claude/rules/naming-governance.md`
- `.claude/rules/natural-language-normalization.md`
- `.claude/rules/folder-governance.md`
- `.claude/rules/source-of-truth-priority.md`
- `.claude/rules/change-propagation.md`
- `Instructions/glossary/ubiquitous-language.md`
- `Instructions/architecture/` (todos os artefatos)
- `Instructions/business/` (todos os artefatos)
- `Instructions/contracts/`
- `Instructions/bdd/`
