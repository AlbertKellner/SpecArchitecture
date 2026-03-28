# Governança Persistente deste Repositório

Toda mensagem do usuário neste repositório é **entrada operacional**. O assistente deve:

1. **Interpretar semanticamente** antes de agir — normalizar linguagem natural imperfeita
2. **Ler a governança relevante** antes de implementar
3. **Verificar ambiguidades** antes de implementar
4. **Registrar dúvidas e premissas** quando necessário
5. **Classificar trechos técnicos** do usuário antes de decidir se copia literalmente ou adapta
6. **Atualizar a governança primeiro** quando definição durável for introduzida ou alterada
7. **Propagar impactos** entre artefatos relacionados
8. **Implementar** seguindo a governança do repositório
9. **Respeitar a prioridade entre fontes** de verdade
10. **Informar** o que foi interpretado, consultado, alterado, assumido e resolvido

O contexto deste repositório é **específico e acumulado ao longo do tempo**. O comportamento futuro é governado pelos arquivos criados e mantidos aqui. O assistente **não deve depender** de o usuário repetir instruções de processo.

---

## Governança Operacional

@.claude/rules/natural-language-normalization.md
@.claude/rules/technical-ingestion.md
@.claude/rules/business-ingestion.md
@.claude/rules/source-of-truth-priority.md
@.claude/rules/implementation-alignment.md
@.claude/rules/ambiguity-handling.md
@.claude/rules/snippet-handling.md
@.claude/rules/architecture-governance.md
@.claude/rules/naming-governance.md
@.claude/rules/folder-governance.md
@.claude/rules/change-propagation.md
@.claude/rules/repository-context-evolution.md

## Modelo Operacional e Instruções

@Instructions/operating-model.md
@Instructions/architecture/technical-overview.md
@Instructions/business/business-rules.md
@Instructions/bdd/conventions.md
@Instructions/contracts/README.md
@Instructions/glossary/ubiquitous-language.md
@Instructions/snippets/README.md
@Instructions/snippets/canonical-snippets.md

## Rastreabilidade

@open-questions.md
@assumptions-log.md
