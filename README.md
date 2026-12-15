# Central de Comando

Modelo para montar uma Central de Comando: uma pasta de trabalho onde a pessoa pede em português e o Claude opera as ferramentas por ela. Tudo o que é feito, decidido e aprendido fica guardado no GitHub, e o contexto deixa de ficar com cada pessoa e passa a ser da equipe.

Foi feito para quem não é da área de tecnologia, como arquitetos e advogados: a pessoa nunca precisa mexer em Git, terminal nem nuvem.

## Dois prompts

- **[INSTALAR.md](INSTALAR.md)**: para alguém que vai ter a própria central. O Claude ensina a criar o GitHub, cria a organização, faz um fork privado desta matriz e deixa a pasta na Mesa.
- **[CONVIDAR.md](CONVIDAR.md)**: para colocar alguém numa central que já existe. Você escreve "convida a <nome>" na sua central, ela envia o convite e devolve a mensagem pronta para mandar.

Os prompts são curtos de propósito: eles mandam o Claude baixar e seguir uma skill desta matriz (`geral-instalar` ou `geral-entrar-na-central`). Para melhorar a instalação, basta mudar a skill. Os prompts já enviados continuam valendo.

## Como funciona

1. Cada pessoa tem a pasta `central-de-comando` na Mesa, baixada do repositório privado da organização dela, e abre o Claude sempre ali.
2. Ao abrir, a central puxa o que o resto da equipe guardou.
3. A pessoa pede do jeito dela. Por exemplo: "vai no Instagram da empresa e cria o post de hoje".
4. Se já existe um processo para o pedido, a central segue esse processo. Se não existe, propõe mapear junto: entrevista a pessoa, cria o processo como skill, escolhe skills de fontes confiáveis e testa com um pedido real.
5. Quando funciona, a central documenta o que aconteceu e as decisões e envia para o GitHub. A partir daí, o processo vale para a equipe toda.

## Jeito de trabalhar

- **Fala simples.** Um passo por vez, com palavras do dia a dia, sem comando, caminho de arquivo nem termo técnico.
- **Pergunta com opções.** A pessoa clica na resposta em vez de escrever, na instalação e no dia a dia.
- **Usa as ferramentas.** Faz pela ligação direta ou pelo navegador e só pede para a pessoa o que só ela pode fazer.
- **Mostra em páginas.** Prévia, comparação, relatório e painel viram um artefato: uma página que a pessoa abre, vê e aprova. O conteúdo também fica em `entregas/`, para a equipe toda.
- **Faz o plano render.** A conversa roda no Sonnet, e a central é orientada a passar leitura longa e produção em volume para modelos menores.
- **Divide o que é grande.** Tarefa com dezenas de itens vira microtarefas. A central testa com uma amostra e sugere um workflow dinâmico, avisando que gasta mais do plano.

No app do Claude, o modelo da conversa é o que está na lista embaixo da caixa de texto. A instalação orienta a pessoa a escolher "Sonnet". O `"model": "sonnet"` do `settings.json` cobre quem usa pelo terminal.

## Aprendizado automático

As pessoas não precisam saber pedir "salva isso". A central percebe sozinha correções, preferências, fatos novos, falhas e pedidos repetidos, registra cada um no lugar certo e avisa em uma frase. Quando não fica claro se é regra, ela pergunta: "Isso vale sempre ou foi só desta vez?".

Uma vez por semana, a central revisa o que aprendeu e faz um diagnóstico da pasta:

- consolida processos que cresceram só por acréscimo;
- transforma correções repetidas em regra;
- propõe processos para o que se repete;
- encontra fatos duplicados, processos fora do lugar, arquivos grandes e dados sensíveis.

Ao fim de cada resposta, uma trava pede ao Claude que guarde o que ficou pendente. Se ainda sobrar algo, a trava salva e envia sozinha.

## Mapa de pastas

| Caminho | O que é | De quem |
|---|---|---|
| `CLAUDE.md` | As regras de como a central age | núcleo |
| `INSTALAR.md`, `CONVIDAR.md` | Os dois prompts | núcleo |
| `.claude/settings.json` | Sincroniza ao abrir, trava de fim, permissões liberadas, modelo padrão e memória pessoal desligada | núcleo |
| `.claude/hooks/` | Script da trava de fim | núcleo |
| `.claude/skills/geral-*` | Instalar, criar o GitHub, entrar na central, convidar, começar, criar processo, buscar skill, revisar aprendizados e atualizar da matriz | núcleo |
| `.claude/skills/<area>-<processo>/` | Um processo: `SKILL.md`, `memoria.md` e `entregas/` | equipe |
| `contexto.md` | Fatos da equipe: pessoas, ferramentas, marcas, preferências | equipe |
| `entregas/` | Pedidos avulsos, um arquivo por entrega | equipe |
| `aprendizados.md` | Diário do que a central aprendeu sozinha | equipe |
| `skills-instaladas.md` | Registro das skills de fora e de onde vieram | equipe |

## Atualizações da matriz

Esta matriz evolui. Cada central é um **fork privado** dela: um repositório privado na organização da equipe, com o mesmo histórico desta matriz, ligado a ela pelo remoto `matriz`. Quando alguém escreve "atualiza a central da matriz", as novidades entram por merge. O núcleo fica igual ao da matriz, e os processos, o contexto, os aprendizados e as entregas da equipe ficam como estão.

> **Não clique em "Fork" no GitHub.** O fork de um repositório público é sempre público, e tudo o que a central guardar ficaria aberto na internet. Use o prompt de [INSTALAR.md](INSTALAR.md), que cria o fork privado do jeito certo.

## Para evoluir a matriz

Mude o núcleo aqui. Este repositório é público e é só a base: não coloque aqui processos, contexto, aprendizados nem entregas de nenhuma empresa.
