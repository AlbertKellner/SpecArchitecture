# Convenções de Nomenclatura

> **Propósito:** Definir as convenções de nomenclatura aplicáveis a todos os artefatos do repositório — arquivos, pastas, código e artefatos de governança.

---

## Nomenclatura de Arquivos e Pastas

Convenções estabelecidas no bootstrap do repositório:

| Regra | Convenção | Exemplo |
|-------|-----------|---------|
| Idioma dos nomes de arquivo | Inglês | `technical-overview.md`, `open-questions.md` |
| Formato de nomes de arquivo | `kebab-case` (minúsculas, separados por hífen) | `naming-conventions.md` |
| Idioma do conteúdo | Português do Brasil | Todo texto dentro dos arquivos |
| Extensão de documentação | `.md` (Markdown) | `engineering-principles.md` |
| Arquivos de índice | `README.md` (maiúsculo) | `Instructions/contracts/README.md` |
| Pastas | Inglês, `kebab-case`, plural quando coleção | `decisions/`, `snippets/`, `schemas/` |

---

## Nomenclatura de Artefatos de Governança

Convenções para identificadores de artefatos rastreáveis:

| Artefato | Prefixo | Formato | Exemplo |
|----------|---------|---------|---------|
| Questão aberta | `QA-` | `QA-NNN` | `QA-001` |
| Premissa | `AP-` | `AP-NNN` | `AP-001` |
| Decisão arquitetural | `ADR-` | `ADR-NNN` | `ADR-001` |
| Snippet canônico | `SNP-` | `SNP-NNN` | `SNP-001` |

**Regras para IDs:**
- Numeração sequencial com três dígitos, iniciando em 001.
- IDs nunca são reutilizados — um artefato removido ou substituído mantém seu ID original.
- O artefato que substitui deve referenciar o ID anterior.

---

## Nomenclatura de Código

<!-- A SER DEFINIDO: convenções de nomenclatura para código-fonte serão definidas quando a stack tecnológica for escolhida. -->

_Esta seção será preenchida após a definição da stack tecnológica (ver `technical-overview.md`). Deve cobrir:_

- _Convenções de nomes de variáveis, funções, classes e módulos_
- _Convenções de nomes de testes_
- _Convenções de nomes de branches e commits_
- _Convenções de nomes de recursos de infraestrutura_

---

## Terminologia de Negócio

Termos de negócio devem seguir a linguagem ubíqua definida no glossário.

- **Referência:** `Instructions/glossary/ubiquitous-language.md`
- **Regra:** use sempre o termo canônico definido no glossário. Sinônimos são aceitos apenas quando o glossário os registra explicitamente como aliases.
- **Novos termos:** devem ser adicionados ao glossário antes de serem utilizados em código, documentação ou artefatos de governança.
