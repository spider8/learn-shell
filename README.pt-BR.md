<p align="center"><img src="docs/icon.png" width="160" alt="Ícone do Learn Shell"></p>

<h1 align="center">Learn Shell</h1>

<p align="center"><em>Shell script com o bash ao lado</em></p>

<p align="center"><a href="README.md">English</a> · <strong>Português</strong></p>

<p align="center">
Um app nativo para macOS para aprender shell script lendo capítulos curtos, rodando cada exemplo<br>
e resolvendo exercícios cujos testes rodam o seu script com o bash e as ferramentas de texto que já vêm no Mac.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-26%2B-black?logo=apple" alt="macOS 26+">
  <img src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white" alt="Swift 6">
  <img src="https://img.shields.io/badge/SwiftUI-Liquid%20Glass-0A84FF" alt="SwiftUI">
  <img src="https://img.shields.io/badge/bash-3.2-4EAA25?logo=gnubash&logoColor=white" alt="bash 3.2">
</p>

![Boas-vindas](docs/screenshots/pt-BR/welcome.png)

## O que tem dentro

- **10 capítulos** sobre a linguagem em si, de *Olá, shell* até *Scripts robustos*, passando por variáveis e aspas, argumentos do script, condicionais, laços, funções, expansões, redirecionamento e pipes, e arrays.
- **9 guias** depois do curso, um por família de ferramentas de texto: `grep`, expressões regulares, `cut`/`paste`/`join`, `sort`/`uniq`, `tr`/`wc`/`head`/`tail`, `sed`, `awk`, `find`/`xargs`, e uma página de receitas que junta todas em tarefas reais (os IPs que mais acessam um log, totais por região, chaves repetidas num arquivo de configuração, um CSV a partir de um log). Cada guia termina com uma cola.
- **259 exemplos que rodam ali mesmo**, 27 deles feitos para falhar ou imprimir um erro, porque é disso que o parágrafo fala. Quando um bloco termina num pipeline, **Etapas** roda um comando de cada vez e mostra o dado mudando de forma depois de cada `|`.
- **76 exercícios** de quatro tipos: **Escreva**, em que você escreve o script até os testes passarem; **Conserte**, em que o script roda mas faz a coisa errada (ou nem roda); **Preveja**, em que você lê um script e aposta no que o bash vai imprimir antes de ver; e **Refatore**, em que o script já funciona e precisa continuar funcionando sem uma palavra, como `cat`, `uniq` ou `while`.
- **Rascunho:** um script só seu, com argumentos e entrada padrão, os mesmos arquivos de exemplo do curso e os avisos do ShellCheck, se ele estiver instalado.
- **Erros explicados:** as mensagens mais comuns do bash e das ferramentas BSD (comando não encontrado, variável não definida, substituição inválida, um recurso do bash 4 no bash 3.2, fim de linha do Windows, erros de sintaxe do `sed` e do `awk` e outras 17) trazem uma explicação curta em português ao lado da mensagem original.

O app inteiro existe em português do Brasil e em inglês: interface, capítulos, exercícios, testes, nomes de arquivo e explicações. O menu **Idioma** troca na hora, e cada idioma guarda o seu progresso. Na primeira abertura, o app segue o primeiro idioma preferido do macOS (qualquer variante de português abre em português; o resto, em inglês). Nada sai da sua máquina e nada precisa ser instalado: o app roda o `/bin/bash` 3.2.57, o bash que vem com o macOS, e as ferramentas BSD de `/usr/bin`, que é o que os seus próprios scripts encontram num Mac.

## Capítulos e guias

Cada página é uma leitura em serifa numa coluna estreita. Os blocos de shell têm **Executar**: o bash roda o exemplo numa pasta temporária nova, com os arquivos de exemplo do curso (`access.log`, `app.log`, `notas.txt`, `poema.txt`, `servidor.conf`, `usuarios.txt` e `vendas.csv`), e a saída, a saída de erro e o código de saída aparecem logo abaixo. Qualquer exemplo pode ser aberto no Rascunho para mexer.

![O capítulo Laços, com um exemplo de while read executado](docs/screenshots/pt-BR/chapter.png)

Os guias são escritos para as ferramentas como elas são no macOS. Onde a versão BSD difere da GNU que a maioria dos tutoriais supõe (`sed -i ''`, o `a\` do `sed` com o texto na linha de baixo, nada de `head -n -2`, nada de `gensub` no `awk`, o `\d` que o `grep` aceita e o `sed` não), o guia avisa e mostra o que funciona no Mac.

![O guia Receitas, com um pipeline executado etapa por etapa](docs/screenshots/pt-BR/stages.png)

## Exercícios

Cada exercício é um arquivo `.sh`. **⌘↩** confere a sintaxe com `bash -n` primeiro e depois roda cada teste na sua própria pasta temporária, com os seus argumentos, entrada padrão e arquivos, e um limite de 3 segundos: um laço que nunca termina num teste não derruba os outros junto. Um teste pode conferir o que o script imprime, o que ele escreve na saída de erro, o código de saída, os arquivos que ele deixa e os que ele devia ter apagado. Quando um teste falha, o app mostra o esperado e o obtido, linha por linha.

![O exercício O ranking da prova final, com um teste mostrando a saída esperada e a obtida](docs/screenshots/pt-BR/exercise.png)

As dicas abrem uma de cada vez. A solução fica a um clique, com confirmação, e pode ser carregada no editor ou só comparada com a sua. Os exercícios de um guia têm um link de volta para ele.

| Onde | Exercício | Tipo | O que pratica |
| --- | --- | --- | --- |
| 1 | Olá, shell | Escreva | echo e o primeiro script |
| 1 | Tabela de preços | Escreva | printf com largura e alinhamento |
| 1 | Falhe direito | Conserte | saída de erro e exit |
| 1 | O que sai? | Preveja | echo -n e printf reusando o modelo |
| 2 | Repita a linha | Escreva | IFS= read -r e aspas |
| 2 | Total do pedido | Conserte | atribuição e \$(( )) |
| 2 | Média das notas | Escreva | read com vários nomes e contas com decimais |
| 2 | Onde o nome termina | Preveja | chaves e aspas simples |
| 3 | Cumprimente todos | Escreva | "\$@", printf e a mensagem de uso |
| 3 | Cópia de segurança | Conserte | argumentos com aspas e valor padrão |
| 3 | Lista com título | Escreva | `shift`, `$#` e `"$@"` |
| 3 | Quantos argumentos? | Preveja | \$\* com e sem aspas |
| 4 | Arquivo ou pasta? | Conserte | aspas dentro de [ ] |
| 4 | Sim ou não | Escreva | case com alternativas |
| 4 | Situação do aluno | Escreva | validar com =~ e comparar com (( )) |
| 4 | Texto, número ou padrão | Preveja | [[ ]] e (( )) comparando 10 e 9 |
| 5 | Nomes dos usuários | Conserte | while read em vez de for com \$(cat) |
| 5 | Valor da configuração | Escreva | while read com campos, continue e exit no laço |
| 5 | Conte sem laço | Refatore | grep -c no lugar de um laço |
| 5 | Quanto vale n? | Preveja | o while depois de um \| |
| 6 | O shell de cada usuário | Escreva | função que imprime o resultado ou devolve 1 |
| 6 | A tabuada que para cedo | Conserte | local para a variável do laço |
| 6 | A mensagem que entrou no total | Conserte | mensagens de uma função na saída de erro |
| 6 | O contador que não conta | Preveja | \$( ) roda a função numa cópia do shell |
| 7 | Um arquivo, três cortes | Preveja | % e %% e # do começo e do fim |
| 7 | Trocar a extensão | Escreva | \${nome%.\*} e o glob que não casa |
| 7 | Fotos numeradas | Conserte | chaves não aceitam variáveis |
| 7 | Só o nome | Refatore | \${caminho##\*/} e \${nome%.\*} no lugar de basename e sed |
| 8 | A ordem dos redirecionamentos | Preveja | > arq 2>&1 e 2>&1 > arq |
| 8 | Gerar a configuração | Escreva | here-document com variáveis e um \$ que fica |
| 8 | As queixas que escaparam do log | Conserte | > arquivo 2>&1, nessa ordem |
| 8 | Sem o cat | Refatore | o arquivo vai direto para o comando, sem cat |
| 9 | Quantos itens? | Preveja | "\${a[@]}", \${a[@]}, "\${a[\*]}" e \${#a} |
| 9 | Ao contrário | Escreva | copiar "\$@" para um array e andar pelos índices |
| 9 | A coluna pelo nome | Escreva | read -a no cabeçalho e "\${!a[@]}" |
| 9 | A lista que se partiu | Conserte | uma lista de arquivos num array, e não num texto |
| 10 | Onde o set -e para | Preveja | set -e não vale do lado esquerdo do && |
| 10 | A região que derruba o script | Conserte | grep sem resultado com set -e, e o \|\| true |
| 10 | Funciona no Linux, quebra no Mac | Conserte | "\${a[@]}" de array vazio com set -u no bash 3.2 |
| 10 | A soma da coluna | Escreva | validar, mensagens com o nome do script e códigos de saída |
| Guia 1 | Acessos de um IP | Escreva | -F e -w para procurar um IP |
| Guia 1 | Tem ERROR no log? | Conserte | grep -q num if |
| Guia 1 | Sem o wc | Refatore | grep -c no lugar de grep \| wc -l |
| Guia 1 | Zero, mas com qual código? | Preveja | grep -c e o código de saída |
| Guia 2 | Datas no texto | Escreva | grep -oE com {n} |
| Guia 2 | E-mails no texto | Escreva | classes POSIX e o fim do padrão |
| Guia 2 | IPs no texto | Conserte | a regex estendida precisa de -E |
| Guia 2 | Até qual aspa? | Preveja | .\* é guloso |
| Guia 3 | Três espaços | Preveja | cut e separadores repetidos |
| Guia 3 | Logins numa linha | Escreva | paste -s junta linhas |
| Guia 3 | A extensão do arquivo | Conserte | rev \| cut \| rev pega o último campo |
| Guia 3 | Média com nome | Escreva | join com as duas entradas ordenadas |
| Guia 4 | Sem o uniq | Refatore | sort -u no lugar de sort \| uniq |
| Guia 4 | As páginas mais pedidas | Escreva | sort \| uniq -c \| sort com desempate |
| Guia 4 | O ranking da prova final | Conserte | sort -k com -n e o fim da chave |
| Guia 4 | uniq sem sort | Preveja | o uniq só junta vizinhos |
| Guia 5 | Quantas linhas? | Preveja | wc -l conta quebras de linha |
| Guia 5 | Quantos registros? | Conserte | tail -n +2 pula o cabeçalho |
| Guia 5 | Linhas do meio | Escreva | head e tail juntos |
| Guia 5 | Minúsculas sem o cat | Refatore | o tr só lê a entrada padrão: use < |
| Guia 6 | p sem -n | Preveja | o sed já imprime toda linha; p imprime de novo |
| Guia 6 | Trocar um valor da configuração | Escreva | sed -i '' com s, ^ e outro delimitador |
| Guia 6 | Datas no formato brasileiro | Escreva | grupos com sed -E, \1 e o g |
| Guia 6 | O bloco do banco, sem laço | Refatore | faixa de endereços /ini/,/fim/ com sed -n |
| Guia 7 | Mudar um campo | Preveja | mudar um campo remonta a linha com o OFS |
| Guia 7 | Ações por usuário | Escreva | contar por grupo com um array, sub e sort |
| Guia 7 | A região do argumento | Conserte | -v passa uma variável do shell para o awk |
| Guia 7 | O total sem laço | Refatore | somar com awk em vez de um laço com bc |
| Guia 8 | xargs de dois em dois | Preveja | o xargs separa em espaços e quebras de linha |
| Guia 8 | Apagar os temporários | Conserte | find -delete, ou -print0 com xargs -0 |
| Guia 8 | Arquivos por extensão | Escreva | find com sed, tr, sort e uniq -c |
| Guia 8 | De .jpeg para .jpg | Escreva | find -print0 com while IFS= read -r -d '' e \${f%.jpeg} |
| Guia 9 | Relatório por produto | Escreva | somar por grupo com awk, printf e sort por coluna numérica |
| Guia 9 | O pedido mais lento de cada usuário | Escreva | sed para extrair, sort com duas chaves e awk para o primeiro de cada grupo |
| Guia 9 | Do log para CSV, sem laço | Refatore | awk com BEGIN, filtro e sub no lugar de um while read |
| Guia 9 | Logins por shell | Escreva | juntar valores por grupo num array e ordenar antes e depois |

Num **Preveja**, o script é só para leitura. Depois que você responde, o app mostra se acertou, explica por quê e roda o script de verdade, com a saída ao lado da explicação. Num **Refatore**, as palavras proibidas (fora de comentários e de textos entre aspas) recusam a resposta antes de rodar, com a linha de cada uma.

![Um Preveja respondido errado, com a explicação e o que o bash imprimiu](docs/screenshots/pt-BR/predict.png)

## Rascunho

![O Rascunho com o exemplo que lê linhas da entrada padrão](docs/screenshots/pt-BR/playground.png)

O Rascunho roda o `rascunho.sh` com os argumentos e a entrada padrão que você digitar, numa pasta temporária nova com os arquivos de exemplo, que também é o `HOME` dele: um `rm` ali não toca em nada seu. O `bash -n` confere a sintaxe antes, e com o [ShellCheck](https://www.shellcheck.net) instalado os avisos dele aparecem ao lado das linhas que apontam. Seis exemplos ficam a um clique. O script é interrompido depois de 5 segundos. Script, entrada e argumentos ficam salvos entre uma abertura e outra.

## Como rodar

Requisitos: macOS 26 ou mais novo e Xcode 26 (ou o toolchain do Swift 6.2). O bash e as ferramentas de texto vêm com o macOS. O ShellCheck é opcional:

```bash
brew install shellcheck
```

O app procura o `shellcheck` em `/opt/homebrew/bin`, `/usr/local/bin` e `/opt/local/bin`. Sem ele, tudo funciona, e o Rascunho só não mostra os avisos dele.

```bash
git clone https://github.com/spider8/learn-shell.git
```

```bash
cd learn-shell && ./build.sh run
```

O `build.sh` compila em modo release, compila o ícone e monta `build/Learn Shell.app`. Com `run`, ele também abre o app. Dá para abrir direto numa tela, por exemplo `./build.sh run -route exercise:ola` ou `-route chapter:awk` (os ids são os mesmos nos dois idiomas). Os outros argumentos estão no cabeçalho do `build.sh`: `-lang en` ou `-lang pt` (abre naquele idioma só nesta execução, sem mudar o escolhido no menu), `-appearance light`, `-window 1160x732`, `-test solution` (roda os testes ao abrir, sem gravar no progresso), `-shellcheck missing` (finge que o ShellCheck não está instalado) e `-anchor <título>` (rola o capítulo aberto até essa seção).

A janela precisa de pelo menos 1160 × 732 pt com a barra lateral e o painel abertos.

O progresso (o código de cada exercício, as dicas abertas, os capítulos lidos e o Rascunho) fica em `~/Library/Application Support/LearnShell/`, em `progresso.json` para o português e `progress-en.json` para o inglês. **Learn Shell › Zerar o progresso…** apaga o progresso do idioma atual depois de uma confirmação.

### Testes

```bash
swift test
```

Os 36 testes (alguns repetidos para cada exercício ou idioma) conferem, nos dois idiomas, que:

- a solução de cada exercício passa em todos os testes, e o código inicial não (nos **Conserte** o inicial pode nem passar pelo `bash -n`, e aí o primeiro erro tem explicação no glossário; nos **Refatore** o inicial é recusado pela palavra proibida e passa nos testes quando essa conferência é desligada);
- 152 respostas erradas plausíveis por idioma, em 58 exercícios, falham em pelo menos um teste ou são recusadas;
- a resposta certa de cada **Preveja** é o que o bash imprime para aquele script;
- cada exemplo dos capítulos faz o que a marcação dele diz: termina com código 0 e nada na saída de erro, falha, ou imprime o erro que o texto cita;
- a última etapa de cada pipeline imprime o mesmo que o bloco inteiro, inclusive etapas escritas em várias linhas;
- as palavras proibidas só contam fora de comentários e de textos entre aspas, os arquivos de dados existem e todo título de seção é de segundo nível;
- um script que nunca termina é interrompido, e a saída dele é cortada num limite;
- português e inglês têm os mesmos capítulos, seções, exemplos (com as mesmas marcações e etapas), exercícios, testes e dicas; os exercícios em inglês usam nomes de arquivo em inglês, e nenhum dos dois idiomas tem palavras sobrando do outro;
- o idioma da primeira abertura vem das preferências do macOS, e o glossário de erros tem as mesmas entradas nos dois idiomas.

## Atalhos

| Atalho | Ação |
| --- | --- |
| ⌘↩ | Testa o exercício (ou responde, num **Preveja**), ou executa o Rascunho |
| ⌘[ e ⌘] | Exercício anterior e próximo |
| ⌥⌘0 | Mostra ou esconde o painel |
| ⌘+, ⌘− e ⌘0 | Aumenta, diminui e volta o texto ao normal |

## Organização

```
Sources/ShellCore/     o núcleo, sem interface: roda o bash, lê os erros e corrige os testes
  Shell.swift            a versão do bash, o ShellCheck e o ambiente com que os scripts rodam
  Process.swift          roda um processo no seu próprio grupo, com limite de tempo e de saída
  ShellRunner.swift      os testes dos exercícios, o Rascunho, os exemplos e as etapas
  Pipeline.swift         divide o último pipeline de um bloco em etapas
  Diagnostic.swift       mensagens do bash e do ShellCheck, com as linhas
  ErrorGlossary.swift    explicações das mensagens mais comuns, em português e em inglês
  Example.swift          os blocos de código dos capítulos e as marcações deles
  Course.swift           capítulos e exercícios lidos de Resources/<idioma>/
  AppLanguage.swift      os dois idiomas e em qual abrir
  Highlighter.swift      realce de sintaxe do shell
Sources/LearnShell/    o app em SwiftUI
Resources/en/, pt/     o curso em cada idioma, com os mesmos ids:
  chapters/              os capítulos e guias em Markdown e o índice
  exercises/             cada exercício: enunciado, script inicial, solução e testes
  data/                  os arquivos de exemplo com que os exemplos e o Rascunho rodam
Tests/ShellCoreTests/  testes do núcleo e respostas erradas de cada exercício (WrongAnswers/en e pt)
Icon/                  o ícone em camadas (Icon Composer) e o script que o compila
```

### Blocos de código dos capítulos

A linha que abre o bloco diz o que o app faz com ele. As marcações são as mesmas nos dois idiomas:

| Marcação | O que acontece |
| --- | --- |
| ` ```bash ` | Roda com **Executar**, e precisa terminar com código 0 e nada na saída de erro |
| ` ```bash,falha ` | Precisa terminar com um código diferente de 0 |
| ` ```bash,erro:<texto> ` | Precisa imprimir o texto na saída de erro, e mesmo assim terminar com código 0 |
| ` ```bash,falha,erro:<texto> ` | As duas coisas: código diferente de 0 e o texto na saída de erro |
| ` ```bash,ignore `, ` ```console ` e ` ```text ` | Só para leitura |

Linhas que começam com `#| ` rodam mas não aparecem. Os exemplos rodam como `exemplo.sh` em português e `example.sh` em inglês, numa pasta com os arquivos de exemplo daquele idioma.

## Inspiração

O conteúdo é original, escrito em português e em inglês, tendo como referência as páginas de manual do macOS, o [Bash Reference Manual](https://www.gnu.org/software/bash/manual/), a Greg's Wiki ([BashGuide](https://mywiki.wooledge.org/BashGuide) e [BashPitfalls](https://mywiki.wooledge.org/BashPitfalls)) e a [wiki do ShellCheck](https://www.shellcheck.net/wiki/). Cada exemplo e exercício é conferido com o bash 3.2 e as ferramentas BSD que vêm com o macOS.

## Licença

MIT. Veja [LICENSE](LICENSE).
