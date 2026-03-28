# Estrutura de Pastas do Repositório

> **Propósito:** Definir a estrutura canônica de pastas e arquivos, com descrição de cada elemento e regras para criação de novos artefatos.

---

## Árvore Canônica

```
/
├── CLAUDE.md                          # Instruções de contexto para o assistente de IA
├── README.md                          # Descrição geral do repositório
├── open-questions.md                  # Registro de questões em aberto (QA-NNN)
├── assumptions-log.md                 # Registro de premissas ativas (AP-NNN)
│
├── .claude/
│   ├── rules/                         # Regras operacionais do assistente (12 arquivos)
│   │   └── *.md                       # Uma regra por arquivo, escopo específico
│   ├── skills/                        # Habilidades configuradas do assistente (6 pastas)
│   │   └── <nome-skill>/
│   │       └── SKILL.md               # Definição da habilidade
│   └── hooks/                         # Scripts de automação (placeholders)
│       └── *.sh                       # Scripts executáveis
│
└── Instructions/
    ├── operating-model.md             # Modelo operacional — como o repositório funciona
    │
    ├── architecture/                  # Documentação de arquitetura (6 arquivos)
    │   ├── technical-overview.md      # Visão técnica consolidada
    │   ├── engineering-principles.md  # Princípios de engenharia
    │   ├── patterns.md                # Padrões técnicos adotados
    │   ├── naming-conventions.md      # Convenções de nomenclatura
    │   ├── folder-structure.md        # Este arquivo — estrutura de pastas
    │   └── architecture-decisions.md  # Registro compacto de ADRs
    │
    ├── business/                      # Documentação de negócio (5 arquivos)
    │   └── *.md                       # Contexto de negócio, personas, jornadas, etc.
    │
    ├── bdd/                           # Especificações BDD (3 arquivos)
    │   └── *.md                       # Features, cenários e regras de BDD
    │
    ├── contracts/                     # Contratos de interface
    │   ├── README.md                  # Índice e instruções dos contratos
    │   ├── openapi/                   # Especificações OpenAPI
    │   ├── asyncapi/                  # Especificações AsyncAPI
    │   ├── schemas/                   # Schemas JSON/YAML compartilhados
    │   └── examples/                  # Exemplos de payloads
    │
    ├── glossary/                      # Glossário de termos
    │   └── ubiquitous-language.md     # Linguagem ubíqua do domínio
    │
    ├── decisions/                     # Decisões arquiteturais detalhadas
    │   ├── README.md                  # Índice e processo de ADRs
    │   ├── template.md                # Template para novas ADRs
    │   └── ADR-NNN-*.md              # ADRs individuais (formato detalhado)
    │
    └── snippets/                      # Snippets canônicos de código
        ├── README.md                  # Índice e instruções de uso
        └── canonical-snippets.md      # Catálogo de snippets (SNP-NNN)
```

---

## Descrição das Pastas Principais

| Pasta | Responsabilidade |
|-------|-----------------|
| `/` (raiz) | Arquivos de contexto global e ponto de entrada do repositório |
| `.claude/rules/` | Regras que condicionam o comportamento do assistente de IA |
| `.claude/skills/` | Habilidades especializadas configuradas para o assistente |
| `.claude/hooks/` | Scripts de automação executados em momentos específicos |
| `Instructions/` | Toda a documentação estruturada do projeto |
| `Instructions/architecture/` | Decisões e definições técnicas |
| `Instructions/business/` | Contexto de negócio, regras e requisitos |
| `Instructions/bdd/` | Especificações comportamentais em formato BDD |
| `Instructions/contracts/` | Contratos de API e schemas de dados |
| `Instructions/glossary/` | Terminologia canônica do domínio |
| `Instructions/decisions/` | ADRs em formato detalhado e completo |
| `Instructions/snippets/` | Exemplos canônicos de código reutilizável |

---

## Regras para Criação de Novos Arquivos ou Pastas

### Quando criar

1. **Novo arquivo dentro de pasta existente:** quando o conteúdo não cabe logicamente em nenhum arquivo existente da pasta e possui escopo bem definido.
2. **Nova subpasta:** apenas quando há necessidade comprovada de agrupar múltiplos arquivos relacionados que não pertencem a nenhuma pasta existente.
3. **Nova ADR:** sempre que uma decisão arquitetural for tomada (ver `Instructions/decisions/README.md`).

### Quando NÃO criar

1. **Não crie arquivo para conteúdo que cabe em um existente.** Antes de criar, verifique se o conteúdo pertence a uma seção de um arquivo já existente.
2. **Não crie pastas com um único arquivo.** Se há apenas um arquivo, ele deve ficar na pasta pai.
3. **Não crie duplicatas.** Se a informação já existe em outro local, referencie-a em vez de copiá-la.
4. **Não crie arquivos temporários ou de rascunho.** O repositório contém apenas artefatos validados ou explicitamente marcados como "a ser preenchido".
5. **Não altere a estrutura de pastas de primeiro nível** sem uma ADR aprovada.

### Convenções ao criar

- Siga as convenções de nomenclatura em `naming-conventions.md`.
- Adicione o novo arquivo/pasta neste documento (`folder-structure.md`) para manter a árvore atualizada.
- Se o novo artefato tiver um ID rastreável, siga a numeração sequencial do tipo correspondente.
