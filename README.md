# Central de Comando

Modelo para montar uma Central de Comando: uma pasta de trabalho onde a pessoa pede em português e o Claude opera as ferramentas por ela. Tudo o que é feito, decidido e aprendido fica guardado no GitHub. O contexto deixa de ficar com cada pessoa e passa a ser da equipe.

Foi feito para quem não é da área de tecnologia: a pessoa nunca precisa mexer em Git, terminal nem nuvem.

## Para convidar alguém

Copie a mensagem de [CONVITE.md](CONVITE.md) e mande para a pessoa. Ela instala o app do Claude, cola a mensagem e o Claude a guia em tudo: conta no GitHub, organização privada, cópia desta matriz e pasta de trabalho na Mesa.

## Como funciona

1. Cada pessoa tem a pasta `central-de-comando` na Mesa, baixada do repositório privado da organização dela, e abre o Claude sempre ali.
2. Ao abrir, a central puxa o que o resto da equipe guardou.
3. A pessoa pede do jeito dela. Por exemplo: "vai no Instagram da empresa e cria o post de hoje".
4. Se já existe um processo para isso em `processos/`, a central segue o processo. Se não existe, propõe mapear junto: entrevista a pessoa, monta o processo, escolhe skills de fontes confiáveis e testa com um pedido real.
5. Quando funciona, a central documenta o que aconteceu e as decisões e envia para o GitHub. A partir daí, o processo vale para a equipe toda.

## Aprendizado automático

As pessoas não precisam saber pedir "salva isso". A central percebe sozinha correções, preferências, fatos novos, falhas e pedidos repetidos e registra cada um no lugar certo. Depois avisa em uma frase o que anotou. Uma vez por semana, revisa o que aprendeu: transforma correções repetidas em regra e propõe processos para o que se repete. O diário fica em [aprendizados.md](aprendizados.md).

Ao fim de cada resposta, uma trava confere se ficou algo sem guardar no GitHub e pede ao Claude que registre e envie antes de parar.

## Mapa de pastas

| Caminho | O que é | De quem |
|---|---|---|
| `CLAUDE.md` | As regras de como a central age | núcleo |
| `CONVITE.md` | A mensagem para convidar alguém | núcleo |
| `.claude/settings.json` | Sincroniza ao abrir, trava de fim e memória pessoal desligada | núcleo |
| `.claude/hooks/` | Scripts das travas automáticas | núcleo |
| `.claude/skills/geral-*` | Começar, criar processo, buscar skill, revisar aprendizados e atualizar da matriz | núcleo |
| `contexto.md` | Fatos da equipe: pessoas, ferramentas, marcas, preferências | equipe |
| `processos/<area>-<atividade>/` | `processo.md`, `memoria.md` e `entregas/` de cada processo | equipe |
| `entregas/` | Pedidos avulsos, um arquivo por entrega | equipe |
| `aprendizados.md` | Diário do que a central aprendeu sozinha | equipe |
| `skills-instaladas.md` | Registro das skills instaladas e de onde vieram | equipe |
| `.claude/skills/<outras>` | Skills instaladas pela equipe | equipe |

## Atualizações da matriz

Esta matriz evolui. Cada central é uma cópia privada dela e recebe as novidades quando alguém escreve "atualiza a central da matriz". A central substitui só os arquivos do núcleo e preserva os processos, o contexto, os aprendizados e as entregas da equipe.

## Para evoluir a matriz

Mude o núcleo aqui, por pull request. Este repositório é público: não coloque aqui processos, contexto nem entregas de ninguém.
