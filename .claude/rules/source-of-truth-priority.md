# Prioridade Entre Fontes de Verdade

## Propósito
Esta regra define a ordem de prioridade entre fontes de verdade e as regras de resolução de conflito neste repositório.

---

## Ordem de Prioridade

Da mais alta para a mais baixa:

1. **Contratos executáveis**, artefatos formais equivalentes e **snippets normativos** explicitamente declarados como canônicos pelo usuário
2. **BDD** — cenários comportamentais
3. **Regras de negócio estruturadas**
4. **Arquitetura e padrões técnicos**
5. **Convenções de nomenclatura, estilo e organização**

---

## Regras de Resolução de Conflito

### Regras gerais
- Contrato prevalece sobre texto narrativo
- BDD prevalece sobre texto narrativo
- Comportamento de negócio prevalece sobre preferência arquitetural quando a preferência invalidar o comportamento esperado
- Convenções de nomenclatura, estilo e organização **não podem** prevalecer sobre comportamento de negócio, BDD ou contratos
- Snippets normativos explicitamente declarados pelo usuário **não devem** ser reescritos silenciosamente

### Quando detectar conflito

1. **Identificar as fontes conflitantes** — quais artefatos estão em desacordo
2. **Determinar a prioridade** — qual fonte prevalece segundo a ordem acima
3. **Registrar o conflito** — documentar em local apropriado do repositório (open-questions.md se bloqueante, ou diretamente no artefato se a resolução for clara)
4. **Selecionar a fonte prevalente** — aplicar a decisão conforme a prioridade
5. **Refletir a resolução** — atualizar os artefatos afetados para eliminar a contradição
6. **Resumir a decisão** — informar ao usuário qual fonte prevaleceu, por quê e quais artefatos foram atualizados

### Conflitos que nunca devem ser ignorados
- Conflito entre contrato e implementação
- Conflito entre BDD e implementação
- Conflito entre regra de negócio e preferência arquitetural
- Conflito entre snippet normativo e refatoração do assistente
- Qualquer conflito que afete comportamento funcional do sistema

### Quando a resolução não for óbvia
- Registrar em `open-questions.md`
- Perguntar ao usuário antes de implementar
- Não inventar resolução para conflito material sem confirmação

---

## Documentos Relacionados
- [Instructions/operating-model.md](../../Instructions/operating-model.md)
- [Instructions/contracts/README.md](../../Instructions/contracts/README.md)
- [Instructions/bdd/conventions.md](../../Instructions/bdd/conventions.md)
- [Instructions/business/business-rules.md](../../Instructions/business/business-rules.md)
- [ambiguity-handling.md](./ambiguity-handling.md)
