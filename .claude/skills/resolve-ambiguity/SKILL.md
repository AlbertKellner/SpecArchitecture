# Skill: Resolução de Ambiguidade

## Nome
resolve-ambiguity

## Descrição
Orienta o comportamento do assistente quando houver dúvida, ambiguidade ou lacuna relevante que possa comprometer a implementação correta.

## Quando Usar
- Quando o assistente detectar informação insuficiente para implementação segura
- Quando houver múltiplas interpretações possíveis para uma solicitação
- Quando a solicitação conflitar com governança existente
- Quando o usuário fornecer esclarecimento sobre dúvida previamente registrada
- O assistente ativa esta skill automaticamente ao detectar ambiguidade

## Entradas Esperadas
- Mensagem do usuário com ambiguidade, lacuna ou conflito
- Mensagem do usuário que esclarece dúvida previamente registrada
- Detecção proativa de ambiguidade durante processamento de solicitação

## Workflow Interno

### Passo 1: Interpretar a dúvida
- Identificar exatamente o que está ambíguo, incompleto ou conflitante
- Determinar quais artefatos de governança são afetados
- Mapear as possíveis interpretações

### Passo 2: Avaliar impacto
Determinar se a ambiguidade afeta:
- Comportamento funcional do sistema
- Regras de negócio
- Contratos ou BDD
- Arquitetura do sistema
- Segurança
- Integração com sistemas externos
- Mensageria
- Persistência ou modelagem de dados
- Impacto estrutural significativo

### Passo 3: Classificar como bloqueante ou não bloqueante

**Não bloqueante:** a ambiguidade NÃO afeta comportamento, arquitetura, contrato, segurança, persistência, mensageria, nomenclatura relevante ou experiência do usuário.
- Ação: adotar premissa mínima conservadora

**Bloqueante:** a ambiguidade AFETA qualquer um dos itens acima.
- Ação: registrar e reportar antes de implementar

### Passo 4: Registrar (quando necessário)
- Dúvidas materiais → `open-questions.md` (formato: QA-NNN)
- Premissas adotadas → `assumptions-log.md` (formato: AP-NNN)
- Incluir todos os campos da estrutura: id, data, origem, dúvida, impacto, artefatos, status

### Passo 5: Responder ao usuário
- Se bloqueante: apresentar dúvida, impacto e o que precisa ser confirmado
- Se não bloqueante: informar premissa adotada e prosseguir

### Passo 6: Quando o usuário esclarecer (mensagem posterior)
1. **Remover** a dúvida de `open-questions.md`
2. **Atualizar** premissas em `assumptions-log.md` (confirmar, invalidar ou remover)
3. **Consolidar** resolução nos arquivos definitivos (regras, contratos, BDD, código)
4. Se rastreabilidade for necessária: registrar resumo na seção de histórico
5. **Nunca** manter dúvida resolvida como pendência aberta
6. **Nunca** manter premissa invalidada como regra ativa

## Saídas Esperadas
- Dúvida registrada e reportada (se bloqueante)
- Premissa registrada e informada (se não bloqueante)
- Resolução consolidada nos artefatos definitivos (quando esclarecimento chegar)
- Listas ativas limpas de itens resolvidos

## Arquivos de Governança Relacionados
- [open-questions.md](../../../open-questions.md)
- [assumptions-log.md](../../../assumptions-log.md)
- [.claude/rules/ambiguity-handling.md](../../rules/ambiguity-handling.md)
- [Instructions/operating-model.md](../../../Instructions/operating-model.md)

## Comportamento
- Esta skill apoia o comportamento persistente do repositório
- Não exige que o usuário invoque comandos especiais
- É ativada automaticamente quando ambiguidade é detectada
- Deve ser compatível com o contexto específico acumulado pelo repositório
- **Preferir pausar e perguntar do que inventar resposta forte demais**
