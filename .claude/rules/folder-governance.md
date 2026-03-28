# Governança de Estrutura de Pastas

## Propósito
Esta regra define como a organização de pastas e arquivos do repositório é governada, documentada e mantida.

---

## Registro de Estrutura

- A estrutura canônica de pastas é documentada em `Instructions/architecture/folder-structure.md`
- Toda mudança na estrutura de pastas deve ser refletida nesse arquivo
- Novas pastas ou arquivos de governança devem ter propósito claro e documentado

---

## Decisões sobre Mudanças Estruturais

Antes de criar nova pasta ou arquivo:
1. Verificar se já existe local apropriado na estrutura existente
2. Verificar se a nova pasta/arquivo tem propósito distinto dos existentes
3. Se for mudança significativa, registrar como decisão em `Instructions/architecture/architecture-decisions.md`
4. Atualizar `Instructions/architecture/folder-structure.md`

---

## Prevenção de Proliferação

**Não criar:**
- Pastas vazias sem propósito definido
- Arquivos compostos apenas por placeholders sem valor operacional
- Duplicação de estrutura existente com nome diferente
- Artefatos "por precaução" que não tenham uso real

**Antes de criar novo artefato, verificar:**
- O conteúdo pode ser adicionado a um arquivo existente?
- A nova pasta/arquivo tem audiência ou propósito distinto?
- A criação é necessária para manter a governança ou organização?

---

## Impacto de Mudanças em Pastas

Quando a estrutura de pastas mudar:
1. Atualizar `Instructions/architecture/folder-structure.md`
2. Atualizar referências cruzadas em outros arquivos de governança
3. Atualizar referências em `CLAUDE.md` se imports forem afetados
4. Atualizar referências em rules que mencionem caminhos de arquivos
5. Verificar se scripts ou hooks referenciam caminhos alterados

---

## Documentos Relacionados
- [Instructions/architecture/folder-structure.md](../../Instructions/architecture/folder-structure.md)
- [Instructions/architecture/architecture-decisions.md](../../Instructions/architecture/architecture-decisions.md)
- [change-propagation.md](./change-propagation.md)
