# Evolução do Contexto do Repositório

## Propósito
Esta regra define como o contexto específico do repositório evolui ao longo do tempo e como o assistente deve operar com base nesse contexto acumulado.

---

## Princípios de Evolução

### O bootstrap é genérico apenas como mecanismo de inicialização
- A estrutura de governança foi criada de forma agnóstica a domínio, stack, framework e linguagem
- Isso foi intencional: o bootstrap deve ser reutilizável
- A partir da primeira definição específica feita pelo usuário, o repositório deixa de ser genérico

### A governança se torna específica pelo uso
- Cada definição de negócio, decisão técnica, convenção de nomenclatura, contrato e cenário BDD acumula contexto específico
- O repositório evolui de genérico para específico conforme é usado
- Essa evolução é permanente e cumulativa

### Decisões futuras preferem o histórico do repositório
- Quando o assistente precisar tomar decisões, deve consultar primeiro:
  - Regras de negócio registradas
  - Princípios técnicos registrados
  - Decisões arquiteturais registradas
  - Convenções de nomenclatura registradas
  - Glossário de termos
  - Premissas ativas
  - Dúvidas abertas
- **Suposições genéricas só devem ser usadas quando o contexto do repositório for insuficiente**

### O assistente opera com base no contexto acumulado
- Toda mensagem do usuário é interpretada à luz da governança existente
- Não tratar cada mensagem como se o repositório fosse novo
- Não ignorar definições previamente registradas
- Não contradizer decisões ativas sem justificativa explícita

### O usuário não precisa reapresentar o comportamento de processo
- O modelo operacional está definido em `Instructions/operating-model.md`
- As regras estão definidas em `.claude/rules/`
- As skills estão definidas em `.claude/skills/`
- O usuário não deve precisar dizer "consulte a governança", "normalize a entrada", "verifique ambiguidades" — esses comportamentos são permanentes

---

## Governança como Memória Persistente

Este repositório funciona como **memória persistente** do assistente:
- O que está registrado na governança é o que o assistente sabe sobre este projeto
- Se uma informação não está na governança, o assistente não sabe — e deve perguntar ou registrar premissa
- Se uma informação está na governança, o assistente deve usá-la — e não inventar alternativa

---

## Documentos Relacionados
- [Instructions/operating-model.md](../../Instructions/operating-model.md)
- [Instructions/architecture/architecture-decisions.md](../../Instructions/architecture/architecture-decisions.md)
- [Instructions/business/business-rules.md](../../Instructions/business/business-rules.md)
- [Instructions/glossary/ubiquitous-language.md](../../Instructions/glossary/ubiquitous-language.md)
