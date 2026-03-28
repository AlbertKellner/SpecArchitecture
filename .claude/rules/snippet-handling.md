# Tratamento de Snippets

## Propósito
Esta regra define como o assistente deve classificar e tratar trechos de código, configuração ou artefatos técnicos fornecidos pelo usuário.

---

## Classificação Obrigatória

Todo trecho fornecido pelo usuário deve ser classificado em uma destas categorias:

### 1. Snippet Normativo
**Quando classificar:** O usuário deixa explícito que o trecho deve ser incluído, copiado, preservado, usado na íntegra, mantido exatamente, aplicado literalmente, inserido sem reescrita, tratado como canônico ou equivalente.

**Palavras-chave típicas:** "copie exatamente", "preserve isso", "use na íntegra", "aplique literalmente", "não mude", "inclua tal qual", "esse é o trecho final"

**Tratamento obrigatório:**
- Copiar na íntegra para o local apropriado do projeto
- Respeitar apenas ajustes estritamente necessários de encaixe estrutural do arquivo de destino (quando inevitável)
- **NÃO** reescrever, "melhorar", "otimizar", "refatorar", "embelezar" ou reinterpretar livremente
- Se adaptação mínima for necessária por compatibilidade técnica, essa adaptação deve ser: mínima, explícita, justificada e reportada
- Se conflitar com estrutura existente, regras de segurança, contratos ativos ou limitações técnicas: registrar conflito, explicar impacto, **não substituir silenciosamente**

### 2. Exemplo Ilustrativo
**Quando classificar:** O usuário diz que o trecho é exemplo, referência, base, inspiração, "algo assim", "nessa linha" ou equivalente.

**Tratamento obrigatório:**
- **NÃO** copiar literalmente por obrigação
- Interpretar à luz do contexto do projeto
- Pode adaptar, reestruturar, renomear ou reescrever para encaixar na governança, arquitetura e estilo do repositório
- Preservar a **intenção técnica**, não necessariamente a literalidade

### 3. Padrão Preferencial
**Quando classificar:** O usuário indica que quer seguir aquela abordagem, mas sem exigir cópia literal.

**Tratamento obrigatório:**
- Deve influenciar a solução, mas **não obriga** preservação literal
- Manter a abordagem, estrutura e filosofia do trecho
- Adaptações são permitidas desde que a intenção principal permaneça reconhecível
- Divergências relevantes devem ser reportadas

### 4. Referência Técnica Contextual
**Quando classificar:** O trecho serve para mostrar intenção técnica, esclarecer comportamento ou contextualizar um requisito.

**Tratamento obrigatório:**
- Não exige cópia literal
- Usar como contexto complementar para classificação, desenho, validação ou implementação

---

## Regra de Classificação Padrão

- Se o usuário indicar claramente a natureza do trecho: respeitar essa classificação sem reinterpretar
- Se o usuário **NÃO** indicar claramente: inferir com cautela baseando-se na formulação
- Se houver dúvida material sobre normativo vs. ilustrativo: registrar ambiguidade **antes** de implementar
- **Na ausência de sinal claro de literalidade obrigatória**: assumir que o trecho é ilustrativo ou preferencial, **nunca** normativo

---

## Persistência de Snippets Canônicos

Snippets normativos podem ser registrados como referências canônicas em `Instructions/snippets/canonical-snippets.md` quando:
- Forem relevantes para o comportamento futuro do repositório
- O usuário indicar que devem ser preservados como referência

**Regras para snippets canônicos registrados:**
- Devem ser respeitados em futuras implementações
- **NÃO** devem ser reescritos livremente
- Alterações exigem nova instrução explícita do usuário ou conflito técnico devidamente reportado

---

## Relatório Obrigatório

Ao final de qualquer implementação que envolveu snippets do usuário, reportar:
- Quais trechos foram classificados e como
- Quais foram copiados literalmente (normativos)
- Quais foram adaptados ao contexto (ilustrativos/preferenciais)
- Quais adaptações mínimas foram feitas em snippets normativos (se houver)
- Quais conflitos foram detectados (se houver)

---

## Documentos Relacionados
- [Instructions/snippets/README.md](../../Instructions/snippets/README.md)
- [Instructions/snippets/canonical-snippets.md](../../Instructions/snippets/canonical-snippets.md)
- [ambiguity-handling.md](./ambiguity-handling.md)
- [implementation-alignment.md](./implementation-alignment.md)
