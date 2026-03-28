# SpecArchitecture

## Sistema de Governança Persistente para Claude Code

Este repositório implementa um **sistema de governança persistente** que transforma toda mensagem futura do usuário em linguagem natural em entrada operacional suficiente para o assistente interpretar, classificar, consultar governança, atualizar definições e implementar mudanças.

---

## Princípios Fundamentais

- **O bootstrap é genérico apenas como inicialização.** A partir da primeira definição específica, este repositório se torna contexto específico e acumulado.
- **Solicitações em linguagem natural são suficientes.** O usuário não precisa fornecer instruções de processo — o assistente consulta e segue a governança automaticamente.
- **Governança é consultada e atualizada antes da implementação** quando definições duráveis estão envolvidas.
- **Governança técnica e governança de negócio são domínios separados** com artefatos distintos.
- **BDD e contratos são importantes, mas não obrigatórios para toda mudança.** Usar quando relevante.
- **Dúvidas relevantes são registradas e respondidas antes de implementação insegura.**
- **Snippets normativos** explicitamente exigidos pelo usuário são preservados na íntegra.
- **Exemplos** enviados pelo usuário podem ser interpretados e adaptados ao contexto.
- **O trabalho futuro é governado pelos arquivos deste repositório.**

---

## Estrutura do Repositório

```
/
├── CLAUDE.md                          # Ponto de entrada — imports de governança
├── README.md                          # Este arquivo
├── open-questions.md                  # Dúvidas e ambiguidades ativas
├── assumptions-log.md                 # Premissas ativas
│
├── .claude/
│   ├── rules/                         # Regras operacionais do assistente
│   │   ├── architecture-governance.md
│   │   ├── technical-ingestion.md
│   │   ├── business-ingestion.md
│   │   ├── natural-language-normalization.md
│   │   ├── source-of-truth-priority.md
│   │   ├── implementation-alignment.md
│   │   ├── naming-governance.md
│   │   ├── folder-governance.md
│   │   ├── change-propagation.md
│   │   ├── repository-context-evolution.md
│   │   ├── ambiguity-handling.md
│   │   └── snippet-handling.md
│   │
│   ├── skills/                        # Workflows estruturados
│   │   ├── ingest-definition/
│   │   ├── implement-request/
│   │   ├── review-alignment/
│   │   ├── evolve-governance/
│   │   ├── resolve-ambiguity/
│   │   └── apply-user-snippet/
│   │
│   └── hooks/                         # Scripts placeholder para enforcement
│       ├── governance-change-detection.sh
│       ├── governance-first-reminder.sh
│       ├── inconsistency-check.sh
│       ├── coherence-validation.sh
│       ├── ambiguity-check.sh
│       ├── question-logging.sh
│       ├── snippet-tracking.sh
│       └── stack-adaptation-notes.sh
│
└── Instructions/
    ├── operating-model.md             # Modelo operacional consolidado
    │
    ├── architecture/                  # Memória arquitetural
    │   ├── technical-overview.md
    │   ├── engineering-principles.md
    │   ├── patterns.md
    │   ├── naming-conventions.md
    │   ├── folder-structure.md
    │   └── architecture-decisions.md
    │
    ├── business/                      # Memória de negócio
    │   ├── business-rules.md
    │   ├── invariants.md
    │   ├── workflows.md
    │   ├── domain-model.md
    │   └── assumptions.md
    │
    ├── bdd/                           # Cenários comportamentais
    │   ├── README.md
    │   ├── conventions.md
    │   └── example.feature
    │
    ├── contracts/                     # Artefatos formais de interface
    │   ├── README.md
    │   ├── openapi.yaml
    │   ├── asyncapi.yaml
    │   ├── schemas/
    │   │   └── example.schema.json
    │   └── examples/
    │       ├── valid-example.json
    │       └── invalid-example.json
    │
    ├── glossary/                      # Governança terminológica
    │   └── ubiquitous-language.md
    │
    ├── decisions/                     # Decisões e ADRs
    │   ├── README.md
    │   └── adr-template.md
    │
    └── snippets/                      # Referências canônicas
        ├── README.md
        └── canonical-snippets.md
```

---

## Papéis dos Artefatos

| Grupo | Propósito |
|-------|-----------|
| `.claude/rules/` | Comportamento operacional normativo do assistente |
| `.claude/skills/` | Workflows estruturados para tarefas específicas |
| `.claude/hooks/` | Placeholders para enforcement automatizado (adaptáveis quando stack for definida) |
| `Instructions/operating-model.md` | Modelo operacional consolidado do repositório |
| `Instructions/architecture/` | Memória arquitetural — princípios, padrões, decisões, restrições |
| `Instructions/business/` | Memória de negócio — regras, invariantes, workflows, modelo de domínio |
| `Instructions/bdd/` | Cenários comportamentais em formato Gherkin |
| `Instructions/contracts/` | Contratos formais — OpenAPI, AsyncAPI, JSON Schema e outros |
| `Instructions/glossary/` | Terminologia canônica do repositório |
| `Instructions/decisions/` | Decisões registradas e template ADR |
| `Instructions/snippets/` | Referências canônicas de snippets normativos |
| `open-questions.md` | Dúvidas e ambiguidades ativas |
| `assumptions-log.md` | Premissas ativas e seu contexto |

---

## Prioridade Entre Fontes de Verdade

1. Contratos executáveis, artefatos formais e snippets normativos canônicos
2. BDD (cenários comportamentais)
3. Regras de negócio estruturadas
4. Arquitetura e padrões técnicos
5. Convenções de nomenclatura, estilo e organização

---

## Como Usar

Escreva suas solicitações em linguagem natural. O assistente irá automaticamente:
- Interpretar e normalizar a intenção
- Consultar a governança relevante
- Verificar ambiguidades
- Atualizar a governança quando necessário
- Implementar conforme as fontes de verdade
- Reportar o que foi feito e por quê
