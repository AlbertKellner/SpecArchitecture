# Ingestão Técnica

## Propósito
Esta regra define o workflow obrigatório para ingestão de definições técnicas neste repositório.

---

## Workflow de Ingestão Técnica

### Passo 1: Classificar a entrada técnica

Determinar se o conteúdo pertence a:
- **Arquitetura** → `Instructions/architecture/technical-overview.md`
- **Princípios de engenharia** → `Instructions/architecture/engineering-principles.md`
- **Padrões técnicos** → `Instructions/architecture/patterns.md`
- **Convenções de nomenclatura** → `Instructions/architecture/naming-conventions.md`
- **Organização de pastas** → `Instructions/architecture/folder-structure.md`
- **Decisões técnicas** → `Instructions/architecture/architecture-decisions.md` e `Instructions/decisions/`

Se o conteúdo não se encaixar em nenhuma categoria existente, avaliar se é necessário criar novo artefato ou se o conteúdo pertence a outra área (negócio, glossário, etc.).

### Passo 2: Atualizar a instrução técnica apropriada

- Localizar o arquivo correto em `Instructions/architecture/`
- Verificar se já existe definição sobre o mesmo tema
- Se existir: atualizar de forma incremental, preservando o histórico quando relevante
- Se não existir: adicionar nova seção seguindo a estrutura do arquivo

### Passo 3: Manter consistência entre arquivos técnicos

Após atualizar qualquer arquivo técnico, verificar se a mudança impacta:
- Outros arquivos em `Instructions/architecture/`
- Glossário (`Instructions/glossary/ubiquitous-language.md`)
- Convenções de nomenclatura
- Decisões registradas

### Passo 4: Preservar conhecimento técnico durável

Registrar como governança durável apenas:
- Princípios que devem guiar decisões futuras
- Padrões que devem ser seguidos em implementações
- Restrições que limitam opções técnicas
- Decisões com trade-offs relevantes
- Convenções que devem ser consistentes no repositório

### Passo 5: Recusar promoção indevida

**NÃO promover a governança durável:**
- Detalhes incidentais de implementação (ex: nome de variável local, ordem de parâmetros em função privada)
- Escolhas de codificação que não afetam decisões futuras
- Configurações transitórias de ambiente
- Workarounds temporários que devem ser removidos

---

## Critério de Durabilidade

Perguntar: "Se outra pessoa trabalhar neste repositório daqui a 3 meses, essa informação vai ajudá-la a tomar melhores decisões?"
- Se **sim**: persistir como governança técnica
- Se **não**: não persistir

---

## Documentos Relacionados
- [Instructions/architecture/](../../Instructions/architecture/)
- [Instructions/glossary/ubiquitous-language.md](../../Instructions/glossary/ubiquitous-language.md)
- [source-of-truth-priority.md](./source-of-truth-priority.md)
