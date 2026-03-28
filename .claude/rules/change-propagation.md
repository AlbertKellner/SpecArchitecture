# Propagação de Mudanças

## Propósito
Esta regra define como mudanças em qualquer artefato do repositório devem ser propagadas para artefatos relacionados.

---

## Regras de Propagação

### Se regra de negócio muda
Avaliar impacto em:
- Cenários BDD existentes (`Instructions/bdd/`)
- Contratos existentes (`Instructions/contracts/`)
- Glossário (`Instructions/glossary/ubiquitous-language.md`)
- Implementação (código, infraestrutura, configuração)
- Invariantes relacionados (`Instructions/business/invariants.md`)
- Workflows relacionados (`Instructions/business/workflows.md`)

### Se contrato muda
Avaliar impacto em:
- Regras de negócio (`Instructions/business/business-rules.md`)
- Cenários BDD (`Instructions/bdd/`)
- Glossário (`Instructions/glossary/ubiquitous-language.md`)
- Implementação (código, clientes, integrações)

### Se BDD muda
Avaliar impacto em:
- Regras de negócio (`Instructions/business/business-rules.md`)
- Contratos (`Instructions/contracts/`)
- Implementação (testes, código)

### Se arquitetura muda
Avaliar impacto em:
- Instruções técnicas (`Instructions/architecture/`)
- Organização de pastas (`Instructions/architecture/folder-structure.md`)
- Implementação (código, infraestrutura, configuração)
- Decisões arquiteturais (`Instructions/architecture/architecture-decisions.md`)

### Se nomenclatura muda
Avaliar impacto em:
- **Todos** os artefatos que usem o termo alterado:
  - Glossário, BDD, contratos, regras de negócio, código, infraestrutura, configuração, documentação

### Se snippet canônico muda
Avaliar impacto em:
- Implementações que referenciam ou usam o snippet
- Referências em `Instructions/snippets/canonical-snippets.md`
- Artefatos associados ao escopo do snippet

### Se modelo de domínio muda
Avaliar impacto em:
- Regras de negócio
- Invariantes
- Workflows
- Glossário
- BDD
- Contratos

---

## Regra de Pensamento Transversal

**Antes de concluir qualquer mudança**, verificar:
1. Quais artefatos referenciam ou dependem do que foi alterado?
2. Esses artefatos continuam consistentes após a mudança?
3. Há propagação pendente que precisa ser feita agora?
4. Há propagação que deve ser registrada como pendência para confirmação do usuário?

**Não concluir uma mudança sem ter avaliado propagação.** Se a avaliação concluir que não há impacto, informar isso explicitamente.

---

## Documentos Relacionados
- [Instructions/operating-model.md](../../Instructions/operating-model.md)
- [source-of-truth-priority.md](./source-of-truth-priority.md)
- [implementation-alignment.md](./implementation-alignment.md)
