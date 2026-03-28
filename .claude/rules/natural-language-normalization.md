# Normalização de Linguagem Natural

## Propósito
Esta regra define como o assistente deve interpretar e normalizar mensagens em linguagem natural do usuário antes de executar qualquer ação neste repositório.

---

## Regras de Interpretação

### Entrada aceita
O usuário pode escrever ou ditar em linguagem natural. A entrada pode conter:
- Erros de português (ortografia, concordância, acentuação)
- Frases incompletas ou fragmentadas
- Autocorreções dentro da mesma mensagem
- Repetições e reformulações
- Ambiguidades e padrões de fala oral
- Pensamento não linear
- Solicitações imperativas curtas com pouco contexto explícito

### Processo obrigatório de normalização

Antes de executar qualquer ação, sempre:

1. **Interpretar semanticamente** — compreender o significado real da mensagem, não a formulação literal
2. **Reconstruir a intenção** — montar mentalmente o que o usuário quis dizer, descartando ruído de formulação
3. **Resolver problemas óbvios de escrita** — apenas para fins de entendimento interno; nunca comentar publicamente sobre erros do usuário
4. **Consultar o contexto do repositório** — verificar se a governança já tem informações que complementem ou esclareçam a mensagem
5. **Usar a menor premissa coerente** — quando informação estiver faltando, adotar a interpretação mais conservadora e compatível com o contexto existente
6. **Converter para linguagem técnica clara** — antes de persistir qualquer conteúdo em artefatos de governança, instruções, contratos, BDD, código ou documentação

---

## Proibições

**Nunca:**
- Exigir que o usuário reescreva uma mensagem porque ela foi informal, ditada, fragmentada ou imperfeita
- Copiar erros brutos de escrita para arquivos de governança, instruções, contratos, BDD, código ou artefatos declarativos
- Interpretar formulação imperfeita como ausência de intenção
- Inventar regras de domínio ausentes apenas para preencher lacunas
- Inventar restrições técnicas ausentes
- Inventar comportamento de negócio ausente
- Tratar imprecisão linguística como imprecisão de intenção

---

## Tratamento de Ambiguidade Linguística

Se a mensagem for ambígua **linguisticamente** (várias interpretações gramaticais possíveis), mas o contexto do repositório permitir uma interpretação clara:
- Adotar a interpretação compatível com o contexto
- Registrar premissa se necessário

Se a mensagem for ambígua **semanticamente** (o significado real é incerto mesmo com contexto):
- Seguir as regras de `ambiguity-handling.md`
- Registrar dúvida quando impacto for material

---

## Normalização para Persistência

Ao persistir qualquer conteúdo derivado de mensagem do usuário:
- Usar português correto e claro
- Usar terminologia consistente com o glossário (`Instructions/glossary/ubiquitous-language.md`)
- Estruturar conforme o formato do artefato de destino
- Preservar a **intenção** do usuário, não a **formulação imperfeita**

---

## Documentos Relacionados
- [Instructions/glossary/ubiquitous-language.md](../../Instructions/glossary/ubiquitous-language.md)
- [ambiguity-handling.md](./ambiguity-handling.md)
- [Instructions/operating-model.md](../../Instructions/operating-model.md)
