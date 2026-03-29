# Alinhamento de Implementação

## Propósito
Esta regra define o workflow obrigatório que o assistente deve seguir antes e durante qualquer implementação neste repositório.

---

## Workflow Obrigatório

### 1. Interpretar a solicitação
- Ler a mensagem do usuário
- Normalizar conforme `natural-language-normalization.md`
- Identificar a intenção real

### 2. Classificar a solicitação
- Determinar se é: nova funcionalidade, alteração de comportamento, exclusão, correção, refatoração, implementação guiada por regra, atualização baseada em definições existentes
- Determinar se envolve definições duráveis ou apenas implementação

### 3. Ler a governança relevante
- Consultar os arquivos de governança que se aplicam à solicitação:
  - `Instructions/business/business-rules.md` — regras de negócio
  - `Instructions/business/invariants.md` — invariantes
  - `Instructions/business/workflows.md` — fluxos
  - `Instructions/architecture/technical-overview.md` — restrições técnicas
  - `Instructions/architecture/patterns.md` — padrões a seguir
  - `Instructions/architecture/naming-conventions.md` — nomenclatura
  - `Instructions/bdd/` — cenários existentes
  - `Instructions/contracts/` — contratos ativos
  - `Instructions/glossary/ubiquitous-language.md` — terminologia
  - `Instructions/snippets/canonical-snippets.md` — snippets canônicos
  - `open-questions.md` — dúvidas ativas
  - `assumptions-log.md` — premissas ativas

### 4. Verificar ambiguidades e lacunas
- Há informação suficiente para implementar com segurança?
- Há dúvidas materiais que bloqueiem a implementação?
- Há conflitos entre a solicitação e a governança existente?
- Seguir `ambiguity-handling.md` quando necessário

### 5. Classificar snippets enviados pelo usuário
- Se o usuário enviou trechos de código, configuração ou artefatos:
  - Classificar como normativo, ilustrativo, preferencial ou contextual
  - Seguir `snippet-handling.md`

### 6. Registrar dúvidas ou premissas antes de implementar
- Se houver dúvida material: registrar em `open-questions.md` e reportar antes de codificar
- Se houver premissa necessária: registrar em `assumptions-log.md`
- Se parte puder ser executada com segurança e outra depender de esclarecimento: dividir explicitamente

### 7. Atualizar a governança primeiro
- Se a solicitação introduzir ou alterar qualquer definição durável:
  - Atualizar `Instructions/` primeiro
  - Atualizar glossário se novos termos forem introduzidos
  - Registrar ADR se decisão arquitetural significativa
- Só depois implementar

### 8. Avaliar necessidade de propagação
- A mudança impacta outros artefatos?
- Seguir `change-propagation.md`

### 9. Implementar
- Implementar baseado nas fontes de verdade do repositório
- Respeitar prioridade entre fontes (`source-of-truth-priority.md`)
- Preservar snippets normativos na íntegra quando aplicável
- Adaptar exemplos ilustrativos ao contexto quando apropriado

### 10. Relatar
Ao final, informar:
- Intenção interpretada
- Arquivos de governança consultados
- Arquivos alterados
- Snippets normativos preservados (se houver)
- Snippets adaptados (se houver)
- Premissas adotadas
- Conflitos encontrados e como foram resolvidos
- Dúvidas registradas ou resolvidas
- O que passa a valer como fonte de verdade

---

## Documentos Relacionados
- [natural-language-normalization.md](./natural-language-normalization.md)
- [ambiguity-handling.md](./ambiguity-handling.md)
- [snippet-handling.md](./snippet-handling.md)
- [source-of-truth-priority.md](./source-of-truth-priority.md)
- [change-propagation.md](./change-propagation.md)
- [Instructions/operating-model.md](../../Instructions/operating-model.md)
