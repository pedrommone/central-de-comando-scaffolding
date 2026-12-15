---
name: geral-buscar-skill
description: Procura, avalia e instala uma skill pronta de fonte confiável para uma atividade (escrever legenda, editar imagem, montar planilha, gerar PDF), lendo todos os arquivos antes e registrando a origem em skills-instaladas.md. Use ao montar ou melhorar um processo, quando a pessoa pedir "acha uma skill para X" ou "instala uma skill", ou quando chamarem /geral-buscar-skill.
---

# Buscar skill

## Fontes confiáveis, em ordem

1. Skills que já estão em `.claude/skills/`. Reaproveite antes de instalar outra.
2. A matriz do Pedro: https://github.com/pedrommone/central-de-comando-scaffolding
3. Repositórios oficiais da Anthropic, como https://github.com/anthropics/skills
4. O repositório oficial do fabricante da ferramenta, como a organização da própria empresa no GitHub, quando ele publica skills para o Claude.

Fora dessa lista, não instale sem a autorização do responsável pela central (veja `contexto.md`). Explique o risco em linguagem simples.

## Passo a passo

1. Descreva a atividade em uma frase e procure nas fontes, na ordem acima.
2. Leia você todos os arquivos da skill candidata antes de instalar, inclusive os scripts. Não passe esta leitura para um modelo menor, porque é de segurança. Descarte a skill que:
   - envia dados para fora sem a pessoa saber;
   - pede senhas, tokens ou chaves gravados em arquivo;
   - baixa e roda programas sem mostrar o que são;
   - não tem dono claro ou parece abandonada.
3. Copie a pasta da skill para `.claude/skills/<nome>/`. O nome não pode começar com `geral-`, que é reservado ao núcleo.
4. Registre em [skills-instaladas.md](../../../skills-instaladas.md) o nome, para que serve, o link da fonte, o commit ou a versão, a data, quem pediu e os processos que usam a skill.
5. Teste a skill numa tarefa pequena. Se ela não aparecer na lista de skills, peça para a pessoa abrir uma sessão nova.
6. Guarde no GitHub com a mensagem `Instala a skill <nome>`.

## Regras

- Explique à pessoa em uma frase o que a skill faz e de onde ela veio.
- Para atualizar uma skill instalada, leia de novo os arquivos novos e atualize o registro.
- Para remover uma skill, apague a pasta e tire a skill do registro e dos processos que a usam.
