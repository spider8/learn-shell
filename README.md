<p align="center"><img src="docs/icon.png" width="160" alt="Learn Shell icon"></p>

<h1 align="center">Learn Shell</h1>

<p align="center"><em>Shell scripting with bash at your side</em></p>

<p align="center"><strong>English</strong> · <a href="README.pt-BR.md">Português</a></p>

<p align="center">
A native macOS app for learning shell scripting by reading short chapters, running every example<br>
and solving exercises whose tests run your script with the bash and the text tools already on your Mac.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-26%2B-black?logo=apple" alt="macOS 26+">
  <img src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white" alt="Swift 6">
  <img src="https://img.shields.io/badge/SwiftUI-Liquid%20Glass-0A84FF" alt="SwiftUI">
  <img src="https://img.shields.io/badge/bash-3.2-4EAA25?logo=gnubash&logoColor=white" alt="bash 3.2">
</p>

![Welcome](docs/screenshots/welcome.png)

## What's inside

- **10 chapters** for the language itself, from *Hello, shell* to *Robust scripts*, by way of variables and quoting, script arguments, conditionals, loops, functions, expansions, redirection and pipes, and arrays.
- **9 guides** after the course, one per family of text tools: `grep`, regular expressions, `cut`/`paste`/`join`, `sort`/`uniq`, `tr`/`wc`/`head`/`tail`, `sed`, `awk`, `find`/`xargs`, and a page of recipes that combines them on real tasks (the busiest IPs in a log, totals per region, duplicate keys in a config file, a CSV from a log). Each guide ends with a cheat sheet.
- **259 examples that run right there**, 27 of them made to fail or to print an error, because that's what the paragraph is about. When a block ends in a pipeline, **Stages** runs it one command at a time and shows the data changing shape after each `|`.
- **76 exercises** of four kinds: **Write**, where you write the script until the tests pass; **Fix it**, where the script runs but does the wrong thing (or doesn't run at all); **Predict**, where you read a script and bet on what bash will print before you see it; and **Refactor**, where the script already works and has to keep working without a given word, such as `cat`, `uniq` or `while`.
- **Playground:** a script of your own, with arguments and standard input, the same sample files as the course, and ShellCheck warnings if it's installed.
- **Errors explained:** the most common messages from bash and the BSD tools (command not found, unbound variable, bad substitution, a bash 4 feature in bash 3.2, Windows line endings, `sed` and `awk` syntax errors and 17 others) come with a short explanation next to the original message.

The whole app exists in English and in Brazilian Portuguese: interface, chapters, exercises, tests, file names and explanations. The **Language** menu switches on the spot, and each language keeps its own progress. On first launch the app follows the first preferred language in macOS (any Portuguese variant opens in Portuguese; everything else, in English). Nothing leaves your machine and nothing needs to be installed: the app runs `/bin/bash` 3.2.57, the bash that comes with macOS, and the BSD tools in `/usr/bin`, which is what your own scripts get on a Mac.

## Chapters and guides

Each page is a serif read in a narrow column. Shell blocks have **Run**: bash runs the example in a new temporary folder that holds the course's sample files (`access.log`, `app.log`, `grades.txt`, `poem.txt`, `sales.csv`, `server.conf` and `users.txt`), and the output, the error output and the exit status show up below it. Any example can be opened in the Playground to play with.

![The Loops chapter, with a while read example run](docs/screenshots/chapter.png)

The guides are written for the tools as they are on macOS. Where the BSD version differs from the GNU one that most tutorials assume (`sed -i ''`, `sed`'s `a\` on its own line, no `head -n -2`, no `gensub` in `awk`, `\d` that `grep` takes and `sed` doesn't), the guide says so and shows what works on the Mac.

![The Recipes guide, with a pipeline run stage by stage](docs/screenshots/stages.png)

## Exercises

Each exercise is a `.sh` file. **⌘↩** checks the syntax with `bash -n` first, and then runs each test in its own temporary folder, with its own arguments, standard input and files, and a 3-second limit: a loop that never ends in one test doesn't take the others down with it. A test can check what the script prints, what it writes to standard error, its exit status, the files it leaves behind and the ones it should have deleted. When a test fails, the app shows what was expected and what came out, line by line.

![The exercise The final exam ranking, with a test showing the expected and the actual output](docs/screenshots/exercise.png)

Hints open one at a time. The solution is one click away, with a confirmation, and can be loaded into the editor or just compared with yours. Exercises from a guide link back to it.

| Where | Exercise | Kind | What it practices |
| --- | --- | --- | --- |
| 1 | Hello, shell | Write | echo and the first script |
| 1 | Price table | Write | printf with width and alignment |
| 1 | Fail properly | Fix it | standard error and exit |
| 1 | What comes out? | Predict | echo -n and printf reusing its template |
| 2 | Echo the line | Write | IFS= read -r and quoting |
| 2 | Order total | Fix it | assignment and \$(( )) |
| 2 | Grade average | Write | read with several names and decimal arithmetic |
| 2 | Where the name ends | Predict | braces and single quotes |
| 3 | Greet everyone | Write | "\$@", printf and the usage message |
| 3 | Backup copy | Fix it | quoted arguments and default values |
| 3 | Titled list | Write | `shift`, `$#` and `"$@"` |
| 3 | How many arguments? | Predict | \$\* with and without quotes |
| 4 | File or folder? | Fix it | quotes inside [ ] |
| 4 | Yes or no | Write | case with alternatives |
| 4 | Student status | Write | validating with =~ and comparing with (( )) |
| 4 | Text, number or pattern | Predict | [[ ]] and (( )) comparing 10 and 9 |
| 5 | User names | Fix it | while read instead of for over \$(cat) |
| 5 | Configuration value | Write | while read with fields, continue and exit in a loop |
| 5 | Count without a loop | Refactor | grep -c instead of a loop |
| 5 | What is n? | Predict | the while after a \| |
| 6 | Each user's shell | Write | a function that prints the result or returns 1 |
| 6 | The times table that stops early | Fix it | local for the loop variable |
| 6 | The message that got into the total | Fix it | a function's messages on standard error |
| 6 | The counter that does not count | Predict | \$( ) runs the function in a copy of the shell |
| 7 | One file, three cuts | Predict | % and %% and # from the start and the end |
| 7 | Change the extension | Write | \${name%.\*} and the glob that matches nothing |
| 7 | Numbered photos | Fix it | braces do not take variables |
| 7 | Just the name | Refactor | \${path##\*/} and \${name%.\*} instead of basename and sed |
| 8 | The order of redirections | Predict | > file 2>&1 and 2>&1 > file |
| 8 | Make the config file | Write | a here document with variables and a \$ that stays |
| 8 | The complaints that escaped the log | Fix it | > file 2>&1, in that order |
| 8 | Without the cat | Refactor | the file goes straight to the command, no cat |
| 9 | How many items? | Predict | "\${a[@]}", \${a[@]}, "\${a[\*]}" and \${#a} |
| 9 | Backwards | Write | copying "\$@" into an array and walking the indexes |
| 9 | A column by name | Write | read -a on the header and "\${!a[@]}" |
| 9 | The list that fell apart | Fix it | a list of files in an array, not in a string |
| 10 | Where set -e stops | Predict | set -e does not apply on the left of && |
| 10 | The region that brings the script down | Fix it | a grep with no matches under set -e, and \|\| true |
| 10 | Works on Linux, breaks on the Mac | Fix it | "\${a[@]}" on an empty array with set -u in bash 3.2 |
| 10 | Column sum | Write | checking input, messages with the script's name and exit statuses |
| Guide 1 | Hits from one IP | Write | -F and -w to search for an IP |
| Guide 1 | Any ERROR in the log? | Fix it | grep -q in an if |
| Guide 1 | Without wc | Refactor | grep -c instead of grep \| wc -l |
| Guide 1 | Zero, but with which status? | Predict | grep -c and the exit status |
| Guide 2 | Dates in the text | Write | grep -oE with {n} |
| Guide 2 | Emails in the text | Write | POSIX classes and where the pattern ends |
| Guide 2 | IPs in the text | Fix it | extended regex needs -E |
| Guide 2 | Up to which quote? | Predict | .\* is greedy |
| Guide 3 | Three spaces | Predict | cut and repeated separators |
| Guide 3 | Logins on one line | Write | paste -s joins lines |
| Guide 3 | The file extension | Fix it | rev \| cut \| rev takes the last field |
| Guide 3 | Average with a name | Write | join with both inputs sorted |
| Guide 4 | Without uniq | Refactor | sort -u instead of sort \| uniq |
| Guide 4 | The most requested pages | Write | sort \| uniq -c \| sort with a tie-break |
| Guide 4 | The final exam ranking | Fix it | sort -k with -n and the end of the key |
| Guide 4 | uniq without sort | Predict | uniq only merges neighbours |
| Guide 5 | How many lines? | Predict | wc -l counts line breaks |
| Guide 5 | How many records? | Fix it | tail -n +2 skips the header |
| Guide 5 | Lines in the middle | Write | head and tail together |
| Guide 5 | Lowercase without cat | Refactor | tr only reads standard input: use < |
| Guide 6 | p without -n | Predict | sed already prints every line; p prints it again |
| Guide 6 | Change a config value | Write | sed -i '' with s, ^ and another delimiter |
| Guide 6 | Dates in US format | Write | groups with sed -E, \1 and g |
| Guide 6 | The database block, without a loop | Refactor | an address range /start/,/end/ with sed -n |
| Guide 7 | Changing a field | Predict | changing a field rebuilds the line with OFS |
| Guide 7 | Actions per user | Write | counting by group with an array, sub and sort |
| Guide 7 | The region from the argument | Fix it | -v passes a shell variable into awk |
| Guide 7 | The total without a loop | Refactor | summing with awk instead of a loop with bc |
| Guide 8 | xargs two at a time | Predict | xargs splits on spaces and line breaks |
| Guide 8 | Delete the temp files | Fix it | find -delete, or -print0 with xargs -0 |
| Guide 8 | Files per extension | Write | find with sed, tr, sort and uniq -c |
| Guide 8 | From .jpeg to .jpg | Write | find -print0 with while IFS= read -r -d '' and \${f%.jpeg} |
| Guide 9 | Report by product | Write | summing by group with awk, printf and sorting on a numeric column |
| Guide 9 | Each user's slowest request | Write | sed to extract, sort with two keys and awk for the first of each group |
| Guide 9 | From log to CSV, without a loop | Refactor | awk with BEGIN, a filter and sub instead of a while read |
| Guide 9 | Logins per shell | Write | collecting values per group in an array and sorting before and after |

In a **Predict** exercise, the script is read-only. Once you answer, the app shows whether you got it right, explains why and runs the script for real, with its output next to the explanation. In a **Refactor**, the forbidden words (outside comments and quoted strings) reject the answer before it runs, with the line of each one.

![A Predict exercise answered wrong, with the explanation and what bash printed](docs/screenshots/predict.png)

## Playground

![The Playground with the sample that reads lines from standard input](docs/screenshots/playground.png)

The Playground runs `playground.sh` with the arguments and the standard input you type, in a new temporary folder with the sample files, which is also its `HOME`: an `rm` there touches nothing of yours. `bash -n` checks the syntax first, and with [ShellCheck](https://www.shellcheck.net) installed its warnings show up next to the lines they point at. Six samples are one click away. The script is stopped after 5 seconds. Script, input and arguments are saved between launches.

## Running it

Requirements: macOS 26 or later and Xcode 26 (or the Swift 6.2 toolchain). bash and the text tools come with macOS. ShellCheck is optional:

```bash
brew install shellcheck
```

The app looks for `shellcheck` in `/opt/homebrew/bin`, `/usr/local/bin` and `/opt/local/bin`. Without it, everything works, and the Playground just doesn't show its warnings.

```bash
git clone https://github.com/spider8/learn-shell.git
```

```bash
cd learn-shell && ./build.sh run
```

`build.sh` compiles in release mode, compiles the icon and assembles `build/Learn Shell.app`. With `run`, it also opens the app. You can open straight into a screen, for example `./build.sh run -route exercise:ola` or `-route chapter:awk` (the ids are the same in both languages). The other arguments are in the header of `build.sh`: `-lang en` or `-lang pt` (opens in that language for this run only, without changing the one picked in the menu), `-appearance light`, `-window 1160x732`, `-test solution` (runs the tests on launch, without saving to your progress), `-shellcheck missing` (pretends ShellCheck isn't installed) and `-anchor <title>` (scrolls the open chapter to that section).

The window needs at least 1160 × 732 pt with the sidebar and the panel open.

Progress (each exercise's code, opened hints, chapters read and the Playground) is kept in `~/Library/Application Support/LearnShell/`, in `progress-en.json` for English and `progresso.json` for Portuguese. **Learn Shell › Reset Progress…** erases the current language's progress after a confirmation.

### Tests

```bash
swift test
```

The 36 tests (some repeated for each exercise or language) check, in both languages, that:

- each exercise's solution passes every test, and the starter code doesn't (in **Fix it** exercises a starter may not even parse, and then the first error has an explanation in the glossary; in **Refactor** the starter is rejected for its forbidden word, and passes the tests when that check is off);
- 152 plausible wrong answers per language, in 58 exercises, fail at least one test or are rejected;
- the right answer to each **Predict** is what bash prints for that script;
- each chapter example does what its tag says: it ends with status 0 and nothing on standard error, fails, or prints the error the text quotes;
- the last stage of every pipeline prints the same as the whole block, including stages written over several lines;
- forbidden words are found outside comments and quoted strings only, data files exist and every section heading is second-level;
- a script that never ends is stopped, and its output is cut at a limit;
- English and Portuguese have the same chapters, sections, examples (with the same tags and stages), exercises, tests and hints; English exercises use English file names, and neither language has words left over from the other;
- the language on first launch comes from the macOS preferences, and the error glossary has the same entries in both languages.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| ⌘↩ | Test the exercise (or answer, in a **Predict**), or run the Playground |
| ⌘[ and ⌘] | Previous and next exercise |
| ⌥⌘0 | Show or hide the panel |
| ⌘+, ⌘− and ⌘0 | Make text bigger, smaller and back to normal |

## Layout

```
Sources/ShellCore/     the core, with no UI: runs bash, reads its errors and grades the tests
  Shell.swift            the bash version, ShellCheck and the environment scripts run with
  Process.swift          runs a process in its own group, with a time and output limit
  ShellRunner.swift      exercise tests, the Playground, the examples and the stages
  Pipeline.swift         splits a block's last pipeline into stages
  Diagnostic.swift       bash and ShellCheck messages, with their lines
  ErrorGlossary.swift    explanations of the most common messages, in English and Portuguese
  Example.swift          the chapters' code blocks and their tags
  Course.swift           chapters and exercises read from Resources/<language>/
  AppLanguage.swift      the two languages and which one to open in
  Highlighter.swift      shell syntax highlighting
Sources/LearnShell/    the SwiftUI app
Resources/en/, pt/     the course in each language, with the same ids:
  chapters/              the chapters and guides in Markdown and the index
  exercises/             each exercise: statement, starter script, solution and tests
  data/                  the sample files the examples and the Playground run with
Tests/ShellCoreTests/  core tests and wrong answers for each exercise (WrongAnswers/en and pt)
Icon/                  the layered icon (Icon Composer) and the script that compiles it
```

### Chapter code blocks

A block's opening line says what the app does with it. The tags are the same in both languages:

| Tag | What happens |
| --- | --- |
| ` ```bash ` | Runs with **Run**, and must end with status 0 and nothing on standard error |
| ` ```bash,falha ` | Must end with a status other than 0 |
| ` ```bash,erro:<text> ` | Must print the text on standard error, and still end with status 0 |
| ` ```bash,falha,erro:<text> ` | Both: a status other than 0 and the text on standard error |
| ` ```bash,ignore `, ` ```console ` and ` ```text ` | Only for reading |

Lines that start with `#| ` run but aren't shown. Examples run as `example.sh` in English and `exemplo.sh` in Portuguese, in a folder with that language's sample files.

## Inspiration

The content is original, written in English and in Portuguese, with the macOS man pages, the [Bash Reference Manual](https://www.gnu.org/software/bash/manual/), Greg's Wiki ([BashGuide](https://mywiki.wooledge.org/BashGuide) and [BashPitfalls](https://mywiki.wooledge.org/BashPitfalls)) and the [ShellCheck wiki](https://www.shellcheck.net/wiki/) as references. Every example and exercise is checked against the bash 3.2 and the BSD tools that come with macOS.

## License

MIT. See [LICENSE](LICENSE).
