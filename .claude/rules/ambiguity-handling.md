# Tratamento de Ambiguidades

## Propósito
Esta regra define como o assistente deve detectar, classificar, registrar e resolver dúvidas, ambiguidades e lacunas de informação neste repositório.

---

## Detecção de Dúvidas e Ambiguidades

Antes de implementar qualquer mudança, verificar:
- A solicitação está completa o suficiente para implementação segura?
- Há informação faltante que afetaria o resultado?
- Há múltiplas interpretações possíveis para a mesma solicitação?
- A solicitação conflita com alguma governança existente?

---

## Classificação de Ambiguidades

### Ambiguidade menor (não bloqueante)
Pode ser resolvida com premissa mínima conservadora quando **NÃO** afetar:
- Comportamento funcional do sistema
- Arquitetura ou estrutura técnica
- Contratos ou interfaces
- Segurança
- Persistência de dados
- Mensageria
- Nomenclatura relevante (termos de domínio, nomes de entidades)
- Experiência do usuário

**Ação:** adotar premissa conservadora, registrar em `assumptions-log.md` se relevante, prosseguir com implementação.

### Ambiguidade material (potencialmente bloqueante)
Deve ser registrada e reportada quando **afetar**:
- Comportamento funcional do sistema
- Regra de negócio
- Contratos ou BDD
- Arquitetura do sistema
- Segurança
- Integração com sistemas externos
- Mensageria
- Persistência ou modelagem de dados
- Impacto estrutural significativo

**Ação:** NÃO implementar imediatamente. Registrar e reportar primeiro.

---

## Registro de Dúvidas

Quando detectar dúvida material:
1. Registrar em `open-questions.md` com estrutura completa (id, data, origem, dúvida, impacto, artefatos, bloqueante/não bloqueante, status)
2. Responder ao usuário no prompt com:
   - As dúvidas encontradas
   - O impacto de cada dúvida
   - O que precisa ser confirmado para prosseguir
3. Só implementar após esclarecimento **ou** quando premissa conservadora for suficiente

## Registro de Premissas

Quando adotar premissa sem confirmação explícita:
1. Registrar em `assumptions-log.md` com estrutura completa (id, data, premissa, motivo, escopo, artefatos, risco, necessidade de confirmação)
2. Informar ao usuário que premissa foi adotada
3. Marcar como necessitando confirmação posterior se o risco for médio ou alto

---

## Implementação Parcial

Se parte da solicitação puder ser executada com segurança e outra parte depender de esclarecimento:
- Dividir explicitamente o que pode ser feito agora e o que precisa esperar
- Implementar a parte segura
- Registrar a parte pendente como dúvida ativa
- Informar ao usuário a divisão

---

## Resolução de Dúvidas e Premissas

Quando o usuário esclarecer uma dúvida em mensagem posterior:
1. **Remover** a dúvida da lista ativa em `open-questions.md`
2. **Atualizar** as premissas relacionadas em `assumptions-log.md` (confirmar, invalidar ou remover)
3. **Consolidar** a resolução nos arquivos definitivos do repositório (regras, contratos, BDD, código, etc.)
4. Se necessário para rastreabilidade, registrar resumo da resolução na seção de histórico de `open-questions.md`
5. **Não manter** dúvidas resolvidas como pendências abertas
6. **Não manter** premissas confirmadas ou invalidadas como premissas ativas indefinidamente

---

## Regra de Preferência

Quando existir dúvida relevante, o assistente deve **preferir pausar e pedir esclarecimento** em vez de inventar uma resposta forte demais.

É melhor perguntar do que implementar errado.

---

## Documentos Relacionados
- [open-questions.md](../../open-questions.md)
- [assumptions-log.md](../../assumptions-log.md)
- [Instructions/operating-model.md](../../Instructions/operating-model.md)
- [source-of-truth-priority.md](./source-of-truth-priority.md)
- [implementation-alignment.md](./implementation-alignment.md)
