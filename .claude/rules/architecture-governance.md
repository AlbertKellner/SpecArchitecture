# Governança Arquitetural

## Propósito
Esta regra governa como solicitações relacionadas à arquitetura são identificadas, registradas e aplicadas neste repositório.

---

## Identificação de Solicitações Arquiteturais

Classificar como solicitação arquitetural qualquer mensagem que envolva:
- Definição ou alteração de stack tecnológico
- Definição ou alteração de padrões técnicos
- Introdução de novas integrações ou dependências externas
- Mudanças em topologia de serviços, componentes ou módulos
- Definições de infraestrutura como código
- Mudanças em organização de camadas, módulos ou pacotes
- Definição de princípios técnicos ou restrições arquiteturais
- Qualquer decisão que afete a estrutura técnica do sistema

---

## Registro de Princípios Técnicos

- Princípios técnicos devem ser registrados em `Instructions/architecture/engineering-principles.md`
- Cada princípio deve conter: nome, descrição, motivação, implicações e exceções
- Princípios não devem ser inventados — só registrar quando o usuário definir ou quando uma decisão técnica implicar

## Registro de Padrões

- Padrões técnicos devem ser registrados em `Instructions/architecture/patterns.md`
- Cada padrão deve conter: nome, descrição, quando usar, quando não usar, referências
- Padrões derivados de implementações reais devem referenciar o contexto de origem

## Registro de Restrições

- Restrições técnicas devem ser registradas em `Instructions/architecture/technical-overview.md`
- Restrições podem vir do usuário, de decisões arquiteturais ou de limitações técnicas reais

## Registro de Decisões Arquiteturais

- Decisões significativas devem gerar um ADR em `Instructions/decisions/`
- Usar o template em `Instructions/decisions/adr-template.md`
- Decisões também devem ser refletidas de forma compacta em `Instructions/architecture/architecture-decisions.md`

---

## Separação de Governança

- Governança técnica pertence a `Instructions/architecture/` e `.claude/rules/` de escopo técnico
- Governança de negócio pertence a `Instructions/business/` e `.claude/rules/` de escopo de negócio
- Não misturar regras de negócio em arquivos de arquitetura e vice-versa
- Quando uma definição afetar ambos os escopos, registrar em cada local apropriado com referência cruzada

---

## Impacto Arquitetural na Implementação

Antes de implementar qualquer mudança com impacto arquitetural:
1. Verificar se a mudança está alinhada com princípios técnicos registrados
2. Verificar se a mudança conflita com padrões existentes
3. Verificar se a mudança requer novo ADR
4. Atualizar `Instructions/architecture/` antes de implementar

---

## Regra Crítica

**Preferência arquitetural NÃO pode invalidar comportamento de negócio exigido.**

Se uma preferência arquitetural conflitar com um comportamento de negócio documentado:
- O comportamento de negócio prevalece
- O conflito deve ser registrado
- A preferência arquitetural deve ser adaptada, não o comportamento de negócio

---

## Documentos Relacionados
- [Instructions/architecture/technical-overview.md](../../Instructions/architecture/technical-overview.md)
- [Instructions/architecture/engineering-principles.md](../../Instructions/architecture/engineering-principles.md)
- [Instructions/architecture/patterns.md](../../Instructions/architecture/patterns.md)
- [Instructions/architecture/architecture-decisions.md](../../Instructions/architecture/architecture-decisions.md)
- [Instructions/decisions/README.md](../../Instructions/decisions/README.md)
