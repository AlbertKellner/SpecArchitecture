# Decisões Arquiteturais

> **Propósito:** Registro compacto das decisões arquiteturais ativas do repositório. Cada ADR aqui é apresentada em formato inline resumido. Para o formato detalhado e completo, consulte `Instructions/decisions/`.

---

## Formato Compacto

Cada decisão segue a estrutura:

- **ID** — identificador único (`ADR-NNN`)
- **Status** — `proposta` | `aceita` | `substituída` | `descontinuada`
- **Contexto** — situação que motivou a decisão
- **Decisão** — o que foi decidido
- **Consequências** — impactos positivos e negativos da decisão

---

## Decisões Ativas

### ADR-001: Adoção do Framework de Governança Persistente

- **Status:** aceita
- **Data:** 2026-03-28
- **Contexto:** Projetos de software frequentemente perdem contexto de decisões ao longo do tempo. Informações ficam dispersas em conversas, e-mails e documentos avulsos, dificultando a continuidade e a revisão de escolhas anteriores. Era necessário estabelecer um mecanismo estruturado que preservasse o conhecimento decisório desde o início do projeto.
- **Decisão:** Adotar um framework de governança persistente baseado em artefatos versionados no repositório. O framework inclui: registro de questões abertas (`open-questions.md`), registro de premissas (`assumptions-log.md`), decisões arquiteturais (ADRs), glossário de linguagem ubíqua, e um modelo operacional que define como esses artefatos interagem.
- **Consequências:**
  - **Positivas:** rastreabilidade completa de decisões; contexto preservado para membros atuais e futuros; redução de retrabalho por decisões não documentadas; base sólida para evolução incremental.
  - **Negativas:** overhead inicial de documentação; necessidade de disciplina contínua para manter os artefatos atualizados; curva de aprendizado para novos membros.

---

### ADR-002: Estrutura de Pastas do Repositório

- **Status:** aceita
- **Data:** 2026-03-28
- **Contexto:** O repositório precisava de uma organização que separasse claramente artefatos de governança, documentação técnica, documentação de negócio e contratos de interface. A estrutura deveria ser intuitiva, evitar proliferação de pastas e suportar evolução incremental sem reorganizações frequentes.
- **Decisão:** Adotar a estrutura canônica documentada em `Instructions/architecture/folder-structure.md`, com as seguintes divisões de primeiro nível: raiz para artefatos globais, `.claude/` para configuração do assistente, e `Instructions/` como contenedor de toda a documentação estruturada, subdividida em `architecture/`, `business/`, `bdd/`, `contracts/`, `glossary/`, `decisions/` e `snippets/`.
- **Consequências:**
  - **Positivas:** localização previsível de qualquer artefato; separação clara de responsabilidades entre pastas; estrutura extensível sem necessidade de reorganização.
  - **Negativas:** qualquer alteração na estrutura de primeiro nível exige uma nova ADR; pastas inicialmente com poucos arquivos podem parecer excessivas até o projeto crescer.

---

### ADR-003: Idioma dos Artefatos

- **Status:** aceita
- **Data:** 2026-03-28
- **Contexto:** O projeto opera em contexto brasileiro, com equipe e stakeholders que se comunicam em português. Ao mesmo tempo, convenções técnicas amplamente adotadas (nomes de arquivos, identificadores, branches) funcionam melhor em inglês por compatibilidade com ferramentas, evitando problemas com acentos e caracteres especiais.
- **Decisão:** Adotar uma convenção bilíngue: nomes de arquivos, pastas, branches e identificadores técnicos em inglês; todo conteúdo textual (documentação, comentários, descrições em ADRs, entradas de glossário) em português do Brasil.
- **Consequências:**
  - **Positivas:** conteúdo acessível para todos os stakeholders no idioma nativo; compatibilidade técnica preservada com ferramentas e ecossistema; convenção clara e fácil de seguir.
  - **Negativas:** necessidade de atenção ao alternar entre idiomas; termos técnicos em inglês dentro de texto em português podem gerar inconsistência se não forem tratados no glossário.

---

## Decisões Substituídas ou Descontinuadas

_Nenhuma decisão foi substituída ou descontinuada até o momento._

---

## Instruções Operacionais

1. **Nova decisão:** adicione uma nova seção em "Decisões Ativas" seguindo o formato compacto. Se a decisão for complexa, crie também uma ADR detalhada em `Instructions/decisions/`.
2. **Substituição:** ao substituir uma ADR, altere seu status para `substituída`, adicione referência à nova ADR e mova-a para a seção "Decisões Substituídas ou Descontinuadas".
3. **Numeração:** mantenha a numeração sequencial (`ADR-NNN`). IDs nunca são reutilizados.
4. **Referências cruzadas:** sempre que uma ADR for mencionada em outro artefato, use o formato `ADR-NNN` para facilitar buscas.
