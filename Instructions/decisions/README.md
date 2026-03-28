# Registro de Decisões Arquiteturais (ADR)

Este diretório armazena os registros formais de decisões que impactam a arquitetura técnica ou as regras de negócio do projeto. O objetivo é garantir rastreabilidade, transparência e contexto para decisões que moldam o sistema ao longo do tempo.

---

## Quando registrar uma decisão

Registre uma ADR sempre que:

1. **Uma escolha tecnológica significativa for feita** — linguagem, framework, banco de dados, protocolo de comunicação, padrão de integração, etc.
2. **Uma regra de negócio gerar impacto estrutural** — quando a forma como um requisito é atendido altera contratos, fluxos ou componentes do sistema.
3. **Uma alternativa for descartada de forma consciente** — sempre que houver trade-off entre opções e a equipe optar por um caminho, o motivo deve ser documentado.
4. **Uma decisão anterior for substituída ou revertida** — a ADR original permanece com status "substituída" e a nova ADR referencia a anterior.
5. **Houver restrição externa que condicione o design** — regulatórias, contratuais, de infraestrutura ou organizacionais.

A regra geral: se a decisão pode gerar dúvida no futuro sobre "por que foi feito assim", ela merece uma ADR.

---

## Como registrar

Cada decisão deve ser documentada em um arquivo próprio seguindo o template disponível em `adr-template.md`. O registro deve conter:

### Contexto
Descreva a situação que levou à necessidade de decidir. Inclua restrições conhecidas, requisitos envolvidos e qualquer pressão (técnica, temporal, organizacional) relevante.

### Decisão
Declare de forma objetiva o que foi decidido. Seja direto — a decisão deve ser compreensível sem precisar ler o contexto inteiro.

### Trade-offs
Liste explicitamente o que se ganha e o que se perde com a decisão. Inclua riscos aceitos conscientemente.

### Consequências
Descreva os efeitos práticos da decisão: o que muda nos artefatos, nos fluxos, nos contratos, na operação. Inclua impactos positivos e negativos.

---

## Relação com arquitetura e negócio

As ADRs não existem isoladas. Elas se conectam diretamente com os artefatos de arquitetura e de negócio:

- **`Instructions/architecture/`** — Decisões técnicas frequentemente alteram diagramas de componentes, contratos de API, padrões de integração e modelos de dados. Toda ADR técnica deve referenciar os artefatos de arquitetura impactados.
- **`Instructions/business/`** — Decisões motivadas por regras de negócio devem referenciar os requisitos, fluxos ou políticas em `Instructions/business/` que as fundamentam. Se uma decisão altera o comportamento esperado de um fluxo de negócio, isso deve estar explícito.

Manter essas referências cruzadas garante que qualquer pessoa consiga navegar da decisão até o artefato afetado e vice-versa.

---

## Formato de nomeação

Cada arquivo de ADR deve seguir o padrão:

```
ADR-NNN-titulo-em-kebab-case.md
```

Exemplos:
- `ADR-001-escolha-do-banco-de-dados.md`
- `ADR-002-estrategia-de-autenticacao.md`
- `ADR-003-substituicao-de-fila-por-evento.md`

O número `NNN` é sequencial e nunca deve ser reutilizado, mesmo que a ADR seja descartada.

---

## Referências cruzadas

| Diretório | Relação |
|---|---|
| `Instructions/architecture/` | Artefatos técnicos impactados pelas decisões |
| `Instructions/business/` | Regras e fluxos de negócio que fundamentam ou são afetados pelas decisões |
| `assumptions-log.md` | Premissas que podem ter motivado a decisão |
| `open-questions.md` | Dúvidas que podem ter sido resolvidas pela decisão |
