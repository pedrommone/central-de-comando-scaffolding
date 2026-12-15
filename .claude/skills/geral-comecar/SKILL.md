---
name: geral-comecar
description: Primeira conversa de uma pessoa com a central. Explica como ela funciona, entrevista a pessoa sobre o trabalho dela e registra tudo no contexto.md. Use quando a pessoa disser "começar", "sou novo aqui" ou "como funciona", quando chamarem /geral-comecar ou quando o contexto.md não disser quem ela é.
---

# Começar

1. Rode `git pull --rebase --autostash`.
2. Apresente a central em até quatro frases, sem termo técnico: a pessoa pede do jeito dela, a central faz usando as ferramentas, tudo o que é feito fica guardado para a equipe, e o que se repete vira processo, que melhora a cada correção.
3. Descubra quem é a pessoa pelo Git (`git config user.name`) e veja se o `contexto.md` já fala dela.
   - Se ela chegou a uma equipe que já usa a central, mostre em poucas linhas os processos que existem (as pastas de `.claude/skills/` que não começam com `geral-`, com a primeira frase da description de cada uma) e vá para o passo 5.
4. Entreviste com a ferramenta de perguntas, uma pergunta de cada vez e com opções prontas (nas ferramentas e nas tarefas, deixe marcar mais de uma):
   - nome, função e empresa ou equipe;
   - o que ela faz numa semana normal;
   - quais ferramentas e sites usa (Instagram, Canva, Drive, planilhas, e-mail...);
   - as três tarefas que mais se repetem ou mais tomam tempo;
   - como prefere receber as respostas: curtas, detalhadas, com exemplos ou numa página para ver.
5. Registre no `contexto.md` só o que ela confirmou. Se for a primeira pessoa da central, registre também que ela é a responsável pela central.
6. Das ferramentas que ela citou, veja quais já estão ligadas ao Claude. Ofereça ligar agora a mais usada.
7. Ofereça ensinar agora a tarefa que mais se repete: "Quer me ensinar essa agora? Da próxima vez, já sai pronta." Se ela aceitar, siga `/geral-criar-processo`.
8. Salve um resumo em `entregas/AAAA-MM-DD-comeco-<nome>.md`, anote a chegada em `aprendizados.md` e guarde com a mensagem `geral: chegada de <nome>`.
9. Termine com cinco dicas curtas:
   - "Para pedir qualquer coisa, abra o Claude nesta pasta e escreva do seu jeito."
   - "Se eu errar, me corrija. Eu anoto e não repito."
   - "Pergunte 'o que você consegue fazer?' quando quiser ideias."
   - "Para assunto novo, abra uma conversa nova: o seu plano rende mais."
   - "Para trazer alguém da equipe, escreva 'convida a <nome>'."
