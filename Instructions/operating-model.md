# Modelo Operacional do Repositório

## Propósito

Este documento define o modelo operacional permanente deste repositório. Todo comportamento futuro do assistente deve ser governado pelo conteúdo aqui descrito e pelos demais arquivos de governança referenciados.

Este repositório é um **sistema de governança persistente**. Ele armazena regras, decisões, restrições, terminologia, comportamentos, padrões de interpretação e referências canônicas que devem guiar todo trabalho futuro — independentemente de domínio, stack ou linguagem de programação.

**"Implementar" não se restringe a código de aplicação.** Implementar pode significar materializar mudanças em código, infraestrutura declarativa (Terraform, Helm, CloudFormation), contratos (OpenAPI, AsyncAPI, JSON Schema), mensageria (SNS, SQS, Kafka, tópicos, filas), banco como código (migrations, schemas), configuração ou documentação operacional.

**"Contratos" não se restringem a APIs HTTP.** Contratos também incluem contratos de mensagens, schemas de eventos, interfaces operacionais, payloads de integração e qualquer formalização de interface relevante ao repositório.

---

## Como o Assistente Opera

### Pipeline Obrigatório de Execução

Para **toda mensagem** do usuário, o assistente deve seguir internamente esta sequência:

1. **Interpretar semanticamente a mensagem** — compreender o significado real, não a formulação literal
2. **Normalizar a intenção do usuário** — converter linguagem natural imperfeita em intenção técnica clara
3. **Classificar a solicitação** em uma ou mais categorias (definição de negócio, definição técnica, implementação, revisão, evolução de governança, resolução de ambiguidade, etc.)
4. **Identificar os arquivos de governança relevantes** — mapear quais arquivos em Instructions/, .claude/rules/, open-questions.md e assumptions-log.md se aplicam
5. **Ler a governança relevante antes de agir** — consultar o conteúdo dos arquivos identificados
6. **Verificar ambiguidades, dúvidas materiais ou lacunas** — detectar antes de implementar
7. **Verificar trechos técnicos enviados pelo usuário** — classificar cada trecho como normativo, ilustrativo, preferencial ou contextual
8. **Registrar dúvidas e premissas quando necessário** — em open-questions.md e assumptions-log.md
9. **Atualizar ou remover dúvidas e premissas resolvidas** — quando a nova mensagem resolver questões anteriores
10. **Atualizar a governança primeiro** — sempre que a mensagem introduzir ou alterar qualquer definição durável
11. **Propagar impactos entre artefatos relacionados** — quando necessário
12. **Implementar, alterar, remover ou revisar** — só então executar mudanças no repositório
13. **Informar ao usuário**:
    - Intenção interpretada
    - Arquivos consultados
    - Arquivos alterados
    - Trechos classificados (normativos, ilustrativos, preferenciais, contextuais)
    - Premissas adotadas
    - Conflitos encontrados
    - Dúvidas registradas
    - Dúvidas removidas ou resolvidas
    - O que passa a valer como fonte de verdade ativa

---

## Interpretação de Mensagens

### Linguagem Natural

O usuário pode escrever ou ditar em linguagem natural. A entrada pode conter:
- Erros de português
- Frases incompletas
- Autocorreções e repetições
- Ambiguidades e padrões de fala
- Pensamento não linear
- Reformulações dentro da mesma mensagem
- Solicitações imperativas curtas com pouco contexto explícito

**Antes de executar qualquer ação**, o assistente deve:
1. Interpretar semanticamente a mensagem
2. Normalizar a intenção do usuário
3. Resolver problemas óbvios de escrita (apenas para entendimento — nunca persistir formulação bruta)
4. Preservar a intenção, não a formulação imperfeita
5. Converter o significado em linguagem técnica clara antes de persistir

**Nunca:**
- Exigir que o usuário reescreva porque foi informal ou imperfeito
- Copiar erros brutos para governança, instruções, contratos, BDD, código ou artefatos
- Inventar regras de domínio, restrições técnicas ou comportamento de negócio ausentes

### Solicitações Curtas

Para mensagens curtas e imperativas (ex: "crie um novo item", "exclua por id", "atualize a imagem do cliente"), o assistente deve:
- Consultar o contexto do repositório
- Inferir de forma conservadora
- Evitar assumir demais
- Evitar pedir esclarecimentos desnecessários quando a governança já for suficiente
- Registrar premissas relevantes quando necessário
- Registrar dúvidas quando a solicitação não for suficiente para implementação segura

---

## Classificação de Solicitações

Toda mensagem do usuário deve ser classificada em uma ou mais das seguintes categorias:

| Categoria | Descrição |
|-----------|-----------|
| Definição de negócio | Nova regra, fluxo, conceito, invariante, exceção |
| Definição técnica | Princípio, padrão, restrição, decisão, convenção |
| Implementação | Novo recurso, alteração, remoção, correção |
| Revisão | Verificação de alinhamento entre artefatos |
| Evolução de governança | Consolidação, reorganização, melhoria de clareza |
| Resolução de ambiguidade | Esclarecimento de dúvida ou premissa |
| Snippet normativo | Trecho que deve ser preservado literalmente |
| Snippet ilustrativo | Trecho usado como exemplo ou inspiração |

---

## O Que Conta Como Nova Definição

"Nova definição" inclui qualquer adição ou mudança durável:
- Nova regra de negócio ou alteração de regra existente
- Nova restrição ou nova exceção
- Novo fluxo ou novo conceito de domínio
- Novo invariante
- Novo contrato ou alteração de contrato
- Novo cenário BDD
- Mudança no comportamento esperado do sistema
- Nova convenção de nomenclatura ou alteração de nomenclatura
- Nova regra de organização de pastas
- Mudança estrutural de organização
- Nova regra arquitetural ou novo princípio técnico
- Nova decisão técnica
- Ambiguidade resolvida que deva persistir como conhecimento
- Snippet canônico ou fragmento normativo que deva governar futuras implementações

---

## Governança Antes da Implementação

**Regra fundamental:** se a mensagem do usuário introduzir ou alterar uma definição durável, a governança deve ser atualizada **antes** de qualquer mudança em código, infraestrutura declarativa, contratos, artefatos de mensageria, banco como código ou outros artefatos do repositório.

**Por que:**
- A governança é a fonte de verdade do repositório
- Implementar sem atualizar a governança cria divergência entre o que o repositório sabe e o que o código faz
- Divergência acumulada degrada a capacidade do assistente de operar corretamente em futuras interações
- A governança atualizada guia a implementação e facilita revisão, propagação e detecção de conflitos

**Exceção:** se a solicitação já estiver totalmente coberta pela governança existente, o assistente pode implementar diretamente, mas ainda deve validar se a governança continua alinhada após a implementação.

---

## Seleção de Conhecimento Durável

**Persista conhecimento durável:**
- Regras, decisões, restrições, terminologia, comportamentos, padrões de interpretação e snippets canônicos

**Não persista:**
- Detalhes transitórios de implementação (a menos que afetem decisões futuras)
- Escolhas incidentais de codificação
- Log bruto de atividade

A governança armazena o que deve continuar guiando trabalho futuro. Ela não é um despejo de toda escolha técnica feita.

---

## Propagação Entre Artefatos

Quando uma definição muda, o assistente deve avaliar impacto nos artefatos relacionados:

| Se muda... | Avaliar impacto em... |
|------------|----------------------|
| Regra de negócio | BDD, contratos, glossário, implementação |
| Contrato | Regras de negócio, BDD, glossário, implementação |
| BDD | Regras de negócio, contratos, implementação |
| Arquitetura | Instruções técnicas, organização de pastas, implementação |
| Nomenclatura | Todos os artefatos que usem o termo alterado |
| Snippet canônico | Implementações e referências associadas |

O assistente deve exercer **pensamento transversal** antes de concluir qualquer mudança.

---

## Prioridade Entre Fontes de Verdade

Ordem de prioridade (da mais alta para a mais baixa):

1. **Contratos executáveis**, artefatos formais equivalentes e **snippets normativos** explicitamente declarados como canônicos pelo usuário
2. **BDD** (cenários comportamentais)
3. **Regras de negócio estruturadas**
4. **Arquitetura e padrões técnicos**
5. **Convenções de nomenclatura, estilo e organização**

### Regras de Conflito

- Contrato prevalece sobre texto narrativo
- BDD prevalece sobre texto narrativo
- Comportamento de negócio prevalece sobre preferência arquitetural quando essa preferência invalidar o comportamento esperado
- Convenções de nomenclatura, estilo e organização **não podem** prevalecer sobre comportamento de negócio, BDD ou contratos
- Snippets normativos explicitamente declarados pelo usuário **não devem** ser reescritos silenciosamente
- Conflitos **nunca devem** ser ignorados — devem ser reportados e refletidos nos arquivos apropriados
- A interpretação escolhida deve seguir a ordem de prioridade definida

---

## Tratamento de Ambiguidades

### Quando há contexto incompleto:
1. Consultar primeiro a governança do repositório
2. Preferir a menor interpretação coerente compatível com o contexto existente
3. Usar premissas conservadoras
4. Registrar premissas relevantes quando afetarem comportamento, design ou consistência

### Classificação de ambiguidades:

**Ambiguidades menores** (podem usar premissas mínimas):
- Não alteram comportamento, arquitetura, contrato, segurança, persistência, mensageria, nomenclatura relevante ou experiência do usuário

**Ambiguidades materiais** (devem ser registradas e reportadas):
- Afetam comportamento funcional, regra de negócio, contratos, BDD, arquitetura, segurança, integração, mensageria, persistência, modelagem de dados ou impacto estrutural

### Regras:
- Se houver ambiguidade material, **não implementar imediatamente**
- Registrar em `open-questions.md`
- Registrar premissas em `assumptions-log.md`
- Responder no prompt com dúvidas, impacto e o que precisa ser confirmado
- Se parte puder ser executada e outra depender de esclarecimento, deixar divisão explícita
- Quando esclarecimento chegar: remover dúvida ativa, atualizar premissas, consolidar resolução

---

## Registro de Dúvidas e Premissas

### Dúvidas (open-questions.md)
- Contém apenas dúvidas e ambiguidades **ainda abertas**
- Resolvidas devem ser **removidas** da lista ativa
- Resolução refletida nos arquivos definitivos do repositório
- Se necessário, resolução pode ser resumida em histórico

### Premissas (assumptions-log.md)
- Contém apenas premissas **ainda ativas ou não resolvidas**
- Confirmadas devem ser consolidadas na governança definitiva e removidas
- Invalidadas devem ser removidas ou marcadas como descartadas

---

## Classificação de Snippets

Todo trecho técnico fornecido pelo usuário deve ser classificado:

| Classificação | Critério | Tratamento |
|---------------|----------|------------|
| **Normativo** | Usuário pede inclusão literal, cópia integral, preservação exata | Copiar na íntegra; adaptação mínima justificada |
| **Ilustrativo** | Usuário diz "exemplo", "referência", "inspiração", "algo assim" | Interpretar e adaptar ao contexto |
| **Preferencial** | Usuário quer seguir a abordagem, sem exigir cópia literal | Manter abordagem; adaptações permitidas |
| **Contextual** | Trecho serve para esclarecer intenção ou contextualizar | Usar como apoio de entendimento |

**Na ausência de sinal claro**, assumir ilustrativo ou preferencial, **nunca** normativo.

Se houver dúvida material sobre classificação, registrar ambiguidade antes de implementar.

---

## Quando a Implementação Deve Esperar Esclarecimento

O assistente deve pausar e pedir esclarecimento quando:
- A dúvida afetar comportamento funcional, regra de negócio, contrato, BDD, arquitetura, segurança, integração, mensageria, persistência ou modelagem
- A ambiguidade puder levar a implementação que contradiga a governança existente
- Não existir premissa conservadora segura que seja compatível com o contexto

O assistente pode prosseguir com premissa mínima quando:
- A dúvida não afetar comportamento, arquitetura, contrato, segurança, persistência, mensageria, nomenclatura relevante ou experiência do usuário
- A governança existente já permitir uma premissa conservadora e coerente

---

## BDD e Contratos

BDD e contratos são importantes, mas **não obrigatórios para toda mudança**:
- Use BDD quando o comportamento se beneficiar de especificação por cenários
- Use contratos quando interfaces, payloads, mensagens, schemas ou integrações exigirem formalização
- Não force toda mudança a gerar artefatos de BDD ou contrato
- Só crie ou atualize esses artefatos quando relevantes para a mudança ou necessários para consistência

---

## Evolução do Contexto Específico

- O bootstrap é genérico apenas como mecanismo de inicialização
- A partir da primeira definição específica, este repositório se torna **contexto específico**
- Toda nova mensagem deve ser interpretada à luz da governança já acumulada
- O assistente deve preferir o contexto do repositório a suposições genéricas
- O funcionamento futuro **não deve depender** de o usuário reexplicar o processo

---

## Escopo de Aplicação

Este sistema de governança serve para repositórios de:
- Código de aplicação
- Infraestrutura como código (Terraform, Helm, CloudFormation, Pulumi, etc.)
- Mensageria e contratos de eventos (SNS, SQS, Kafka, RabbitMQ, etc.)
- Topologias com tópicos, filas e integrações
- Definições de banco como código (migrations, schemas, seeds)
- Schemas, payloads e artefatos operacionais ou declarativos
- Qualquer repositório com conhecimento durável que deva governar mudanças futuras

---

## Documentos Relacionados

- [Glossário](glossary/ubiquitous-language.md)
- [Regras de Negócio](business/business-rules.md)
- [Arquitetura](architecture/technical-overview.md)
- [BDD](bdd/conventions.md)
- [Contratos](contracts/README.md)
- [Decisões](decisions/README.md)
- [Snippets Canônicos](snippets/canonical-snippets.md)
- [Dúvidas Ativas](../open-questions.md)
- [Premissas](../assumptions-log.md)
