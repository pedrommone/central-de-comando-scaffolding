---
name: geral-revisar-aprendizados
description: Revisão semanal da central. Relê as entregas e os aprendizados recentes, transforma correções repetidas em regra do processo, propõe processos para pedidos avulsos que se repetem e limpa o que ficou velho ou contraditório. Use quando a última revisão em aprendizados.md tiver mais de 7 dias, quando a pessoa perguntar "o que você aprendeu?" ou "melhora os processos", ou quando chamarem /geral-revisar-aprendizados.
---

# Revisar aprendizados

1. Rode `git pull --rebase --autostash`.
2. Leia `aprendizados.md` e as entregas criadas desde a última revisão, em `entregas/` e em `processos/*/entregas/`. Use o histórico do Git para achar o que mudou desde então.
3. Procure padrões:
   - a mesma correção duas ou mais vezes num processo: vira regra ou passo no `processo.md`;
   - o mesmo pedido avulso duas ou mais vezes: vira proposta de processo novo;
   - um processo que deu errado mais de uma vez: anote a causa e a correção no `memoria.md`;
   - aprendizados que se contradizem ou ficaram velhos: mantenha o mais recente confirmado e retire o resto;
   - preferência que aparece em vários processos: suba para o `contexto.md`.
4. Aplique sozinha o que já foi confirmado pelas pessoas. O que for proposta (processo novo, regra que ninguém confirmou) vira pergunta para a pessoa, uma de cada vez.
5. Atualize em `aprendizados.md` a linha "Última revisão" com a data e um resumo de até cinco itens do que mudou.
6. Guarde no GitHub com a mensagem `Revisão semanal de aprendizados`.
7. Conte à pessoa em até três frases o que melhorou e faça as perguntas pendentes.

## Regras

- Não invente regras a partir de um caso só.
- Não apague entregas. Elas são o histórico.
- Mudanças em `processo.md` ganham uma linha no `memoria.md` dizendo o que mudou, quando e por quê.
