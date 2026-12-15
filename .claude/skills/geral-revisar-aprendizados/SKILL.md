---
name: geral-revisar-aprendizados
description: Revisão semanal e diagnóstico da central. Relê o que foi aprendido, consolida processos que cresceram só por acréscimo, transforma correções repetidas em regra, propõe processos para pedidos que se repetem e confere a saúde da pasta (fatos duplicados, processos fora do lugar, branches soltas, arquivos grandes, dados sensíveis). Use quando a última revisão em aprendizados.md tiver mais de 7 dias, quando pedirem "o que você aprendeu?", "melhora os processos", "faz um diagnóstico da central" ou chamarem /geral-revisar-aprendizados.
---

# Revisar aprendizados e diagnosticar a central

1. Rode `git pull --rebase --autostash`.
2. Passe a leitura para o `geral-leitor`: peça o que mudou desde a última revisão em `aprendizados.md`, nos processos, nas entregas e no histórico do Git, mais os itens de "Saúde da pasta", numa lista de achados com o arquivo de cada um. Se houver menos de uns cinco arquivos mudados, leia direto.
3. Com os achados na mão, abra só os arquivos que vai mudar. As decisões e as mudanças são suas.

## Aprendizados

Procure padrões:

- a mesma correção duas ou mais vezes num processo: vira regra ou passo no `SKILL.md`;
- o mesmo pedido avulso duas ou mais vezes em `entregas/`: vira proposta de processo novo;
- um processo que deu errado mais de uma vez: anote a causa e a correção no `memoria.md`;
- uma preferência que aparece em vários processos: sobe para o `contexto.md`;
- aprendizados que se contradizem ou ficaram velhos: mantenha o mais recente confirmado e retire o resto.

## Consolidação dos processos

Processos que aprendem só acrescentando ficam bagunçados. Para cada `SKILL.md` que mudou desde a última revisão:

- passos fora de ordem ou com numeração quebrada (7, 7.3, 7.1): reescreva em ordem, sem perder conteúdo;
- itens na seção errada (um fato da empresa no meio do passo a passo, uma regra dentro de um passo): mova para o lugar certo;
- um passo longo demais: divida em passos curtos ou leve o detalhe para um arquivo de apoio citado no passo;
- fatos da empresa repetidos nos processos: mova para o `contexto.md` e deixe no processo só a referência.

Consolidar não muda o que se faz, só onde está escrito. Registre no `memoria.md` de cada processo: "Consolidado em AAAA-MM-DD, sem mudar regras."

## Saúde da pasta

Confira e, se houver problema, explique em linguagem simples e proponha a correção:

- pastas com `SKILL.md` fora de `.claude/skills/`: o Claude não as enxerga como processo; proponha mover;
- branches além da `main` no GitHub (`git branch -r`): confira se há algo que não chegou à `main` e avise o responsável;
- arquivos acima de uns 10 MB (`git ls-files` com o tamanho): proponha levar para o Drive e deixar só o link;
- scripts que só rodam num sistema (por exemplo, `.swift` só no Mac, `.ps1` só no Windows): avise que outras pessoas não vão conseguir usar;
- dados sensíveis (sequências com cara de CPF, cartão, token ou senha): retire do arquivo e avise o responsável que o histórico do Git ainda guarda esses dados;
- skills instaladas que não estão em `skills-instaladas.md`: registre a origem ou pergunte de onde vieram.

## Fechar

1. Aplique sozinha o que já foi confirmado pelas pessoas e o que é só consolidação. O que for proposta (processo novo, regra que ninguém confirmou, mover ou apagar arquivos) vira pergunta, uma de cada vez, com a ferramenta de perguntas.
2. Atualize em `aprendizados.md` a linha "Última revisão" com a data e um resumo de até cinco itens.
3. Guarde com a mensagem `geral: revisão semanal`.
4. Conte à pessoa em até três frases o que melhorou, sem termo técnico, e faça as perguntas pendentes. Se ela pediu o diagnóstico, mostre numa página.

## Regras

- Não invente regras a partir de um caso só.
- Não apague entregas. Elas são o histórico.
- Não apague nem mova nada sem confirmação, a não ser na consolidação de texto dentro do mesmo `SKILL.md`.
