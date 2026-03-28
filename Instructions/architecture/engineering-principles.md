# Princípios de Engenharia

> **Propósito:** Definir os princípios que governam decisões técnicas neste repositório. Cada princípio inclui motivação, implicações práticas e exceções permitidas.

---

## Estrutura de um Princípio

Cada princípio segue o formato:

- **Nome** — identificador curto e memorável
- **Descrição** — o que o princípio afirma
- **Motivação** — por que este princípio existe
- **Implicações** — o que muda na prática quando este princípio é seguido
- **Exceções** — situações em que o princípio pode ser flexibilizado (e como registrar a exceção)

---

## Princípios Fundamentais

### 1. Governança Antes de Implementação

- **Descrição:** Nenhuma decisão técnica significativa deve ser implementada sem estar previamente documentada e aprovada no fluxo de governança.
- **Motivação:** Evitar retrabalho, garantir alinhamento entre stakeholders e preservar a rastreabilidade das decisões.
- **Implicações:**
  - Toda decisão relevante deve ter uma ADR registrada antes da implementação.
  - Questões em aberto devem ser registradas em `open-questions.md` antes de serem resolvidas.
  - Premissas devem ser explicitadas em `assumptions-log.md`.
- **Exceções:** Correções emergenciais podem ser implementadas primeiro e documentadas imediatamente após, com registro explícito da exceção na ADR correspondente.

### 2. Consistência Terminológica

- **Descrição:** O mesmo conceito deve ser referenciado pelo mesmo termo em todos os artefatos do repositório.
- **Motivação:** Reduzir ambiguidade, facilitar buscas e garantir que todos os envolvidos compartilhem o mesmo entendimento.
- **Implicações:**
  - Termos de negócio devem estar definidos no glossário (`Instructions/glossary/ubiquitous-language.md`).
  - Novos termos devem ser adicionados ao glossário antes de serem usados em outros artefatos.
  - Sinônimos devem ser registrados como aliases no glossário, com indicação do termo canônico.
- **Exceções:** Termos técnicos amplamente conhecidos (ex.: API, HTTP, JSON) não precisam de entrada no glossário, salvo quando possuírem significado específico no contexto do projeto.

### 3. Rastreabilidade de Decisões

- **Descrição:** Toda decisão técnica deve ser rastreável — deve ser possível responder "por que isso foi feito assim?" a partir da documentação.
- **Motivação:** Permitir que decisões sejam revisitadas com contexto completo, evitando a perda de conhecimento institucional.
- **Implicações:**
  - Decisões arquiteturais são registradas em ADRs.
  - Cada ADR deve referenciar as questões abertas ou premissas que a motivaram.
  - Alterações em decisões existentes devem criar novas ADRs que referenciem as anteriores.
- **Exceções:** Decisões triviais (ex.: escolha de formatação de código) não exigem ADR, mas devem estar documentadas em `naming-conventions.md` ou arquivo equivalente.

### 4. Evolução Incremental

- **Descrição:** O sistema e sua documentação devem evoluir em incrementos pequenos e verificáveis, nunca em grandes saltos não validados.
- **Motivação:** Reduzir risco, facilitar revisão e permitir correção de curso com baixo custo.
- **Implicações:**
  - Documentação é criada progressivamente — seções marcadas como "a ser preenchido" são aceitáveis.
  - Estruturas são definidas antes do conteúdo completo.
  - Cada incremento deve ser coerente por si só, mesmo que incompleto.
- **Exceções:** Quando uma decisão estrutural fundamental precisa ser tomada de uma vez (ex.: definição da estrutura de pastas), o incremento pode ser maior, desde que registrado como ADR.

### 5. Menor Premissa Coerente

- **Descrição:** Ao tomar decisões, assuma o mínimo necessário. Prefira adiar decisões que dependem de informações ainda indisponíveis.
- **Motivação:** Evitar comprometimento prematuro com escolhas que podem se revelar inadequadas quando mais contexto estiver disponível.
- **Implicações:**
  - Premissas devem ser explícitas e registradas em `assumptions-log.md`.
  - Seções de documentação que dependem de decisões futuras devem ser marcadas como pendentes, não preenchidas com suposições.
  - Decisões reversíveis são preferíveis a decisões irreversíveis.
- **Exceções:** Quando o custo de adiar uma decisão é maior que o custo de revisá-la, a decisão pode ser tomada com premissas explícitas e prazo de revisão definido.

---

## Princípios Específicos do Projeto

<!-- A SER PREENCHIDO: adicione aqui princípios que emergem das necessidades específicas do projeto. Siga a mesma estrutura dos princípios fundamentais acima. -->

_Esta seção será preenchida conforme o projeto evolui e princípios específicos forem identificados._
