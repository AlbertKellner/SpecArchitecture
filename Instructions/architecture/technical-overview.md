# Visão Técnica do Repositório

> **Propósito:** Documento consolidado que descreve a visão técnica do repositório — stack, componentes, integrações e restrições. Serve como ponto de entrada para qualquer pessoa que precise entender o sistema em nível técnico.

---

## Visão Geral

<!-- A SER PREENCHIDO: descreva aqui o propósito técnico do sistema, seu escopo e seus limites. -->

_Esta seção deve ser preenchida assim que a visão do produto estiver validada._

---

## Stack Tecnológico

<!-- A SER DEFINIDO: liste linguagens, frameworks, plataformas, serviços de infraestrutura e ferramentas de build. -->

| Camada | Tecnologia | Versão | Justificativa |
|--------|-----------|--------|---------------|
| _exemplo: linguagem_ | _a definir_ | — | — |
| _exemplo: framework_ | _a definir_ | — | — |
| _exemplo: banco de dados_ | _a definir_ | — | — |
| _exemplo: infraestrutura_ | _a definir_ | — | — |

---

## Componentes Principais

<!-- A SER DEFINIDO: descreva os módulos, serviços ou pacotes que compõem o sistema. -->

_Esta seção deve ser preenchida quando os primeiros componentes forem identificados. Cada componente deve incluir: nome, responsabilidade, dependências e fronteiras._

---

## Integrações

<!-- A SER DEFINIDO: liste sistemas externos, APIs de terceiros, filas, webhooks e qualquer ponto de integração. -->

| Integração | Tipo | Direção | Protocolo | Status |
|------------|------|---------|-----------|--------|
| _a definir_ | — | — | — | — |

---

## Restrições Técnicas Ativas

Restrições que devem ser respeitadas por todas as decisões técnicas até serem explicitamente revogadas.

1. **Governança antes de implementação** — nenhuma decisão técnica significativa deve ser implementada sem registro prévio em `Instructions/decisions/`.
2. **Idioma dos artefatos** — nomes de arquivos e identificadores em inglês; conteúdo textual em português do Brasil (ver ADR-003 em `architecture-decisions.md`).
3. **Rastreabilidade** — toda decisão técnica deve ser rastreável até uma questão aberta (`open-questions.md`) ou premissa (`assumptions-log.md`).

---

## Referências Cruzadas

| Assunto | Arquivo |
|---------|---------|
| Princípios de engenharia | `Instructions/architecture/engineering-principles.md` |
| Padrões técnicos | `Instructions/architecture/patterns.md` |
| Convenções de nomenclatura | `Instructions/architecture/naming-conventions.md` |
| Estrutura de pastas | `Instructions/architecture/folder-structure.md` |
| Decisões arquiteturais | `Instructions/architecture/architecture-decisions.md` |
| Glossário de negócio | `Instructions/glossary/ubiquitous-language.md` |
| Modelo operacional | `Instructions/operating-model.md` |

---

## Instruções Operacionais de Atualização

Este arquivo deve ser atualizado sempre que:

1. **Uma decisão técnica for tomada** — atualize a seção correspondente (stack, componentes, integrações ou restrições) e registre a ADR associada em `architecture-decisions.md`.
2. **Uma nova integração for identificada** — adicione uma linha na tabela de integrações, mesmo que o status seja "planejada".
3. **Uma restrição for adicionada ou removida** — atualize a seção de restrições e documente a mudança como ADR.
4. **A stack tecnológica for definida ou alterada** — atualize a tabela de stack com versão e justificativa.

**Quem atualiza:** qualquer membro da equipe pode propor alterações. Alterações em restrições devem passar por revisão.

**Formato de atualização:** mantenha as tabelas e seções existentes. Não remova seções — marque como "descontinuado" se necessário, com data e referência à ADR.
