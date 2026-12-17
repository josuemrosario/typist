# Teste manual do modelo do TCC — passo a passo (versão 3)

**Versão:** 3, de 17/12/2026. Substitui a versão 2 (`TESTE-MANUAL-COMPLETO-v002.md`), de 17/12/2026, para acompanhar o template **v013** e trazer as correções pedidas na revisão do professor: `referencias.bib` preenchido antes de qualquer citação (item 2.1), testes negativos do resumo, do abstract e da epígrafe, citações que entram na bibliografia, `apud`, INMETRO, títulos com mais níveis e notas de rodapé na mesma página no 4.3, conferência das figuras nas listas no 4.7, glossário descritivo no 5.3, helpers `#apendice`/`#anexo` no 5.4/5.5, nota sobre o índice automático no 5.6 e itens descritivos. A versão 2 permanece no repositório como registro.

**Objetivo:** montar um TCC completo com a pasta-modelo, compilar pelo `gerar-pdf.bat` e conferir o resultado, item por item, contra o *Manual de Normalização de Trabalhos Acadêmicos — Ensino Superior SENAI-SP, 3ª edição, setembro de 2025*.

**Modelo de referência:** `ferramentas/template/tcc-v013.typ`. Se já houver versão mais nova quando o teste for executado, escolha-a no menu e registre qual foi usada; a formatação pode variar se ela tiver sido alterada.

**Quem faz a comparação:** o professor. Este documento não afirma que nada está conforme. Ele diz **o que olhar** e **onde está a regra**; o veredito de cada item é seu.

**Arquivo do manual:** `docs/Manual de Normalização de Trabalho Academico - Senai 2025.pdf`.
As páginas citadas são as **impressas no rodapé do manual**, não as do visualizador de PDF (há 5 páginas de capa/sumário antes da página 1).

**Tempo estimado:** 2 a 3 horas, com calma. Dá para fazer em partes: cada passo termina com uma compilação e uma conferência.

---

## 1. Como usar este documento

1. Leia o passo inteiro antes de executar.
2. Crie/edite os arquivos exatamente como indicado. O código é para **copiar e colar**.
3. Compile e confira o PDF no ponto indicado.
4. Anote o resultado **no arquivo `test/RESULTADO-TESTE-MANUAL-COMPLETO-v003.csv`**, na linha do item: **C** = conforme, **D** = divergente, **NA** = não se aplica, e a observação no campo próprio. As tabelas deste documento são só a lista de itens; não escreva nelas.
5. No fim, salve o CSV e me devolva junto com o PDF. Não corrija o template durante o teste: se algo estiver errado, registre e seguimos para uma versão nova (`tcc-v014.typ`).

**Regras que não podem ser quebradas:**

- O grupo é criado **somente** pelo `administracao\criar-grupo.bat`.
- **Não edite `tcc.typ`**: ele é gerado na compilação a partir de `ferramentas/template/`.
- A formatação não se ajusta no conteúdo. Se algo estiver errado, é defeito do template e vira versão nova.
- Não sobrescreva PDFs: o `gerar-pdf.bat` já numera sozinho (v001, v002...).

## 2. Mapa do teste

| Passo | O que testa | Elemento do manual |
|---|---|---|
| 0 | Ambiente, compilador e fontes | — |
| 1 | Criação do grupo pelo BAT | 5.1 (p. 31) |
| 2 | Identificação do trabalho (`dados.typ`) e bibliografia (`referencias.bib`) | 5.2.1 (p. 32); 4 (pp. 21-30) |
| 3 | Pré-textuais completos | 5.2 (pp. 32-45) |
| 4 | Textuais: títulos, citações, notas, equações, ilustrações, tabelas e código formatado | 2.4 a 2.12; 3; 5.3 |
| 5 | Pós-textuais: referências, glossário, apêndice, anexo, índice | 4; 5.4 |
| 6 | Mecanismo do `gerar-pdf.bat` | — |
| 7 | Conferência global (margem, fonte, espaçamento, paginação) | 2.1 a 2.3; 2.8 |

### 2.1 Registro dos resultados no CSV

O arquivo **`test/RESULTADO-TESTE-MANUAL-COMPLETO-v003.csv`** tem 143 itens (144 linhas com o cabeçalho), com as colunas:

| Coluna | O que contém |
|---|---|
| Passo | Numeração do passo (0 a 7; nos passos com subseções, 2.1, 3.1, 4.4 etc.) |
| Item | O que deve ser testado, na mesma ordem deste documento |
| Conferir | Seção e página do manual onde está a regra |
| Resultado | Vazio, para você preencher: **C** (conforme), **D** (divergente) ou **NA** (não se aplica) |
| Observação | Vazio, para o que você quiser registrar |

Como abrir no Excel:

1. Dê duplo clique no arquivo. O Excel em português abre direto em colunas, porque o separador é `;` e o arquivo tem marca de codificação UTF-8.
2. Se abrir tudo em uma coluna só: **Dados → Obter dados → De texto/CSV**, escolha o arquivo, marque **Delimitado por ponto e vírgula** e confirme a codificação **65001: Unicode (UTF-8)**.
3. Preencha apenas as colunas **Resultado** e **Observação**. Não digite `;` dentro de uma célula, para não deslocar as colunas.
4. Salve com **Ctrl+S** e confirme **Usar formato CSV** quando o Excel perguntar. O separador continua `;`, e os acentos são preservados.

Os itens de cada passo aparecem neste documento como uma lista simples; o CSV segue a mesma ordem.

> **Resultados em branco:** esta versão do CSV sai com as colunas **Resultado** e **Observação** vazias. A v002 registra o preenchimento da rodada anterior; como o template mudou (v013) e itens novos foram incluídos, o teste deve ser anotado do zero. Não copie os "C" da v002 para esta versão. Preencha cada linha com **C** (conforme), **D** (divergente) ou **NA** (não se aplica) e registre em **Observação** o que precisar.

---

## Passo 0 — Conferir o ambiente

No PowerShell, dentro da pasta do projeto:

```powershell
.\ferramentas\typst.exe --version
Get-ChildItem .\ferramentas\fontes
```

**Esperado:** `typst 0.15.1` e os quatro arquivos `arial.ttf`, `arialbd.ttf`, `ariali.ttf`, `arialbi.ttf`.

**Onde está no manual:** 2.1 (p. 3) — fonte Arial, tamanho 12 em todo o trabalho, com exceções em tamanho 10.

| Item |
|---|
| O comando `.\ferramentas\typst.exe --version` responde `typst 0.15.1` |
| Os quatro arquivos de fonte Arial (`arial.ttf`, `arialbd.ttf`, `ariali.ttf` e `arialbi.ttf`) existem em `ferramentas\fontes` |

---

## Passo 1 — Criar o grupo pelo script oficial

Duplo clique em `administracao\criar-grupo.bat` e digite:

```
Teste-Manual
```

**Conferir:**

- a pasta `grupos\Teste-Manual\` foi criada;
- dentro dela existem `main.typ`, `dados.typ`, `gerar-pdf.bat`, `referencias.bib`, `imagens\` e as pastas `01-pre-textuais`, `02-textuais`, `03-pos-textuais`;
- **não** existe `tcc.typ` (ele só aparece na primeira compilação).

**Onde está no manual:** 5.1 (p. 31) e figura 2 (p. 32), que fixam a ordem dos elementos. A ordem das pastas do grupo segue essa figura.

| Item |
|---|
| O `administracao\criar-grupo.bat` cria a pasta `grupos\Teste-Manual` sem erro |
| A pasta criada contém `main.typ`, `dados.typ`, `gerar-pdf.bat`, `referencias.bib`, `imagens\` e as pastas `01-pre-textuais`, `02-textuais` e `03-pos-textuais` |
| O arquivo `grupos\Teste-Manual\tcc.typ` ainda não existe antes da primeira compilação |

> **Nota sobre o `tcc.typ`:** o arquivo fica em `grupos\Teste-Manual\tcc.typ`, na raiz da pasta do grupo. A pasta-modelo não o contém: o `gerar-pdf.bat` o gera na primeira compilação, copiando a versão escolhida de `ferramentas\template\` (no teste, a `tcc-v013.typ`). Depois de compilar, ele passa a existir e começa com a linha `// GERADO pelo gerar-pdf.bat a partir de tcc-v013.typ - nao edite`. Para conferir no PowerShell: `Test-Path "grupos\Teste-Manual\tcc.typ"` — `False` antes da compilação, `True` depois.

---

## Passo 2 — Preencher `dados.typ`

Substitua **todo** o conteúdo de `grupos\Teste-Manual\dados.typ` por:

```typst
#let dados = (
  instituicao: "SERVIÇO NACIONAL DE APRENDIZAGEM INDUSTRIAL — SENAI-SP",
  unidade: "ESCOLA SENAI CIDADE MODELO",
  curso: "CURSO TÉCNICO EM MECÂNICA",
  autores: (
             "ANA BEATRIZ LIMA",
             "CARLOS EDUARDO SOUZA"
  ),
  titulo: "BANCADA DIDÁTICA DE ENSAIOS DE TRAÇÃO COM AQUISIÇÃO AUTOMÁTICA DE DADOS",
  subtitulo: "protótipo de baixo custo para o laboratório de mecânica",
  natureza: "Trabalho de Conclusão de Curso apresentado à Escola SENAI Cidade Modelo como requisito para a obtenção do título de Técnico em Mecânica.",
  orientador: "Prof. Dr. João Ferreira da Silva",
  coorientador: "Profa. Ma. Helena Castro Nunes",
  cidade: "SÃO PAULO",
  ano: "2026",
  data-aprovacao: "12/12/2026",
  banca: (
    (nome: "João Ferreira da Silva", titulo: "Prof. Dr.", instituicao: "Escola SENAI Cidade Modelo"),
    (nome: "Helena Castro Nunes", titulo: "Profa. Ma.", instituicao: "Escola SENAI Cidade Modelo"),
    (nome: "Ricardo Almeida Prado", titulo: "Prof. Esp.", instituicao: "Escola SENAI Cidade Modelo"),
  ),
)
```

Por que **dois autores**, **subtítulo** e **coorientador**: é a composição mais apertada da folha de aprovação. Se couber aqui, cabe nos casos menores.

**Onde está no manual:** 5.2.1 (pp. 32-35) e 5.2.3 (p. 36) — dados de identificação, maiúsculas, centralizados, negrito; e 5.2.5 (pp. 38-39) para a banca.

| Item |
|---|
| O grupo compila sem erro depois de preencher o `dados.typ` |
| Os autores aparecem em ordem alfabética, em maiúsculas, negrito e centralizados na folha de rosto e na folha de aprovação (5.2.1) |

### 2.1 Preencher `referencias.bib` (antes de qualquer citação)

Substitua **todo** o conteúdo de `grupos\Teste-Manual\referencias.bib` por:

```bibtex
@book{callister2020,
  author    = {Callister, William D. and Rethwisch, David G.},
  title     = {Ciência e engenharia de materiais: uma introdução},
  edition   = {10},
  year      = {2020},
  publisher = {LTC},
  address   = {Rio de Janeiro}
}

@incollection{hibbeler2019,
  author    = {Hibbeler, R. C.},
  title     = {Propriedades mecânicas dos materiais},
  booktitle = {Resistência dos materiais},
  edition   = {10},
  year      = {2019},
  publisher = {Pearson},
  address   = {São Paulo},
  pages     = {75--110}
}

@article{souza2019,
  author  = {Souza, Carlos Eduardo and Lima, Ana Beatriz},
  title   = {Bancada de baixo custo para ensaios mecânicos em laboratório didático},
  journal = {Revista Brasileira de Ensino de Engenharia},
  volume  = {12},
  number  = {3},
  pages   = {45--58},
  year    = {2019}
}

@mastersthesis{lima2021,
  author    = {Lima, Mariana Alves},
  title     = {Aquisição automática de dados em ensaios de tração},
  year      = {2021},
  type      = {Dissertação (Mestrado em Engenharia Mecânica)},
  publisher = {Universidade Estadual Paulista},
  address   = {Bauru}
}

@misc{inmetro2022,
  author  = {{Instituto Nacional de Metrologia, Qualidade e Tecnologia}},
  title   = {Calibração de células de carga},
  year    = {2022},
  url     = {https://www.gov.br/inmetro},
  urldate = {2026-09-15}
}

@book{moura2024,
  author    = {Moura, Lúcia Helena},
  title     = {O ofício de aprender},
  year      = {2024},
  publisher = {Editora Modelo},
  address   = {São Paulo}
}
```

Por que este passo vem antes de tudo: **este é o único `.bib` do grupo** e a epígrafe (3.5), a introdução (4.2) e o referencial teórico (4.3) citam obras que precisam existir aqui no momento da compilação. O Typst só lista na bibliografia a obra citada no texto; se faltar uma entrada, a compilação para com `error: citation key ... is not present in the bibliography`.

**Onde está no manual:** 4 (pp. 21-30), 5.4.1 (p. 47) e NBR 6023 — a lista de referências reúne as obras citadas no texto, em ordem alfabética.

| Item |
|---|
| O `referencias.bib` foi substituído pelas seis entradas do teste antes da primeira citação |

---

## Passo 3 — Pré-textuais completos

Nesta etapa todos os elementos opcionais ficam ativos. É o teste mais duro da ordem e da paginação.

### 3.1 Ativar os includes

Substitua `grupos\Teste-Manual\01-pre-textuais\_include.typ` por:

```typst
// INCLUDE DOS ELEMENTOS PRÉ-TEXTUAIS (manual, 5.2)

#include "01-01-capa.typ"

// A contagem de páginas começa na folha de rosto (manual, 2.8).
#pagebreak()
#counter(page).update(1)

#include "01-02-folha-de-rosto.typ"

#include "01-03-errata.typ"

#pagebreak()
#include "01-04-folha-de-aprovacao.typ"

#include "01-05-dedicatoria.typ"
#include "01-06-agradecimentos.typ"
#include "01-07-epigrafe.typ"

#pagebreak()
#include "01-08-resumo.typ"
#pagebreak()
#include "01-09-abstract.typ"

#include "01-10-lista-de-ilustracoes.typ"
#include "01-11-lista-de-tabelas.typ"
#include "01-12-lista-de-abreviaturas-e-siglas.typ"
#include "01-13-lista-de-simbolos.typ"

#pagebreak()
#include "01-14-sumario.typ"
```

**Atenção:** os elementos opcionais (errata, dedicatória, agradecimentos, epígrafe e as listas) **já quebram a página sozinhos**. Se você puser `#pagebreak()` antes deles, aparece página em branco. Esse `_include.typ` acima já está na sequência correta.

**Onde está no manual:** figura 2 (p. 32) e 5.2 (pp. 32-45).

| Item |
|---|
| O grupo com todos os pré-textuais ativos compila sem erro |
| Nenhuma página em branco aparece entre os elementos pré-textuais |

### 3.2 Errata — `01-pre-textuais\01-03-errata.typ`

```typst
#import "../tcc.typ": errata

#errata(
  [LIMA, Ana Beatriz. Bancada didática de ensaios de tração: protótipo de baixo custo. 2026. Trabalho de Conclusão de Curso (Técnico em Mecânica) – Escola SENAI Cidade Modelo, São Paulo, 2026.],
  table(
    columns: (auto, auto, 1fr, 1fr),
    [Folha], [Linha], [Onde se lê], [Leia-se],
    [20], [7], [500 kgf], [500 N],
    [21], [12], [2,3%], [2,30%],
  ),
)
```

**Conferir no PDF:** título ERRATA centralizado, em maiúsculas e negrito; referência do trabalho; tabela com as quatro colunas; **cabeçalho da tabela (Folha, Linha, Onde se lê, Leia-se) em negrito**; página sem número visível.

**Onde está no manual:** 5.2.4 (p. 38) e 2.5 (p. 6, títulos sem indicativo numérico).

| Item |
|---|
| A ERRATA está logo depois da folha de rosto |
| O título ERRATA está centralizado, em maiúsculas e em negrito |
| A tabela da errata tem as colunas Folha, Linha, Onde se lê e Leia-se |
| O cabeçalho da tabela da errata sai em negrito |

### 3.3 Dedicatória — `01-pre-textuais\01-05-dedicatoria.typ`

```typst
#import "../tcc.typ": dedicatoria

#dedicatoria[
  À minha família, pelo apoio em todos os dias de aula e de laboratório.
]
```

**Conferir:** texto no terço inferior da página, começando no meio da mancha gráfica e indo até a margem direita; sem título.

**Onde está no manual:** 5.2.6 (p. 40) e 2.6 (p. 6).

| Item |
|---|
| A dedicatória fica no terço inferior da página, sem título |
| O texto da dedicatória começa no meio da mancha gráfica e vai até a margem direita |

### 3.4 Agradecimentos — `01-pre-textuais\01-06-agradecimentos.typ`

```typst
#import "../tcc.typ": titulo-sem-numero

#pagebreak()
#titulo-sem-numero([AGRADECIMENTOS])

Agradecemos à Escola SENAI Cidade Modelo pelo uso do laboratório de
mecânica e da máquina universal de ensaios, e aos professores João
Ferreira da Silva e Helena Castro Nunes pela orientação durante a
construção do protótipo.
```

**Conferir:** título centralizado, maiúsculas, negrito, sem número; texto justificado com recuo de parágrafo.

**Onde está no manual:** 5.2.7 (p. 40) e 2.5 (p. 6).

| Item |
|---|
| O título AGRADECIMENTOS sai centralizado, em maiúsculas e negrito, sem número, como as seções primárias |
| O texto dos agradecimentos está justificado, com recuo de primeira linha de 1,25 cm |

### 3.5 Epígrafe — `01-pre-textuais\01-07-epigrafe.typ`

```typst
#import "../tcc.typ": epigrafe

#epigrafe(
  [Nenhum instrumento ensina; o que ensina é o problema que ele obriga o aluno a resolver.],
  chave: "moura2024",
  pagina: "27",
)
```

**Com a referência:** a entrada `moura2024` já está no `referencias.bib` desde o item 2.1, então o bloco acima compila e a obra da epígrafe entra na lista de referências.

**Sem a referência — testes negativos:** troque o conteúdo de `01-pre-textuais\01-07-epigrafe.typ` por cada um dos blocos abaixo, um de cada vez, compile e confira a mensagem de erro. Todos os blocos abaixo estão marcados com `// TESTE NEGATIVO` e não devem ser mantidos no arquivo final. Depois de cada teste, **restaure o bloco positivo** do início desta seção.

Teste 1 — autoria digitada à mão (`autor:`) é recusada:

```typst
// TESTE NEGATIVO — deve falhar: autor: digitado à mão não é aceito
#import "../tcc.typ": epigrafe

#epigrafe(
  [Nenhum instrumento ensina; o que ensina é o problema que ele obriga o aluno a resolver.],
  autor: [Moura, 2024, p. 27],
)
```

**Esperado:** `panicked with: A epigrafe nao aceita mais o parametro autor:` e a orientação para usar `chave:` e `pagina:`.

Teste 2 — epígrafe sem `chave:`:

```typst
// TESTE NEGATIVO — deve falhar: epígrafe sem chave:
#import "../tcc.typ": epigrafe

#epigrafe(
  [Nenhum instrumento ensina; o que ensina é o problema que ele obriga o aluno a resolver.],
  pagina: "27",
)
```

**Esperado:** `panicked with: A epigrafe exige o parametro chave:`.

Teste 3 — epígrafe sem `pagina:`:

```typst
// TESTE NEGATIVO — deve falhar: epígrafe sem pagina:
#import "../tcc.typ": epigrafe

#epigrafe(
  [Nenhum instrumento ensina; o que ensina é o problema que ele obriga o aluno a resolver.],
  chave: "moura2024",
)
```

**Esperado:** `panicked with: A epigrafe exige o parametro pagina:`.

Teste 4 — chave que não existe no `referencias.bib`:

```typst
// TESTE NEGATIVO — deve falhar: chave inexistente no referencias.bib
#import "../tcc.typ": epigrafe

#epigrafe(
  [Nenhum instrumento ensina; o que ensina é o problema que ele obriga o aluno a resolver.],
  chave: "naoexiste2026",
  pagina: "27",
)
```

**Esperado:** erro de citação apontando que a chave não está no `referencias.bib`: ``error: citation key `naoexiste2026` is not present in the bibliography`` (sem gerar o PDF).

**Conferir (com o bloco positivo):** bloco do meio da mancha gráfica até a margem direita, na parte inferior da página; texto justificado; indicação da autoria entre parênteses, com ano e página, continuando a citação na coluna esquerda do bloco (na linha seguinte, quando não houver espaço), com ponto final depois do parêntese. A citação pode quebrar entre palavras; "p." e o número não se separam.

**Onde está no manual:** 2.6 (p. 6) para a posição e 5.2.8 (p. 41) para a citação e a autoria. A figura da p. 41 é um recorte, não uma página inteira: não use as posições absolutas dela para medir a mancha.

> **A epígrafe é uma citação.** O manual (5.2.8, p. 41) pede a indicação da autoria depois da citação e manda a referência completa para a lista de referências; o exemplo da p. 41 termina em "(Fragoso, 1996, p. 74)". Por isso, a partir da v010, a epígrafe recebe `chave:` e `pagina:` e monta o `#cite` internamente: a obra entra obrigatoriamente na lista de referências. A v011 ajustou o desenho do bloco (autoria na coluna esquerda, texto justificado), mantido na v013. O parâmetro `autor:` digitado à mão não é aceito — a compilação para com `error: panicked with: A epigrafe nao aceita mais o parametro autor:...`. A entrada tem de existir no `.bib` — sem ela a compilação para com `error: citation key ... is not present in the bibliography`. O `referencias.bib` já foi preenchido no item 2.1; se você o substituir por outro, a entrada da epígrafe precisa continuar nele.

| Item |
|---|
| A epígrafe fica no terço inferior da página, sem título, do meio da mancha até a margem direita |
| A autoria da epígrafe aparece entre parênteses, com ano e página, e a citação termina com ponto final |
| A obra da epígrafe aparece na lista de referências |
| Os quatro testes negativos da epígrafe (`autor:`, sem `chave:`, sem `pagina:` e chave inexistente) param a compilação com a mensagem esperada |

### 3.6 Resumo — `01-pre-textuais\01-08-resumo.typ`

```typst
#import "../tcc.typ": resumo

#resumo(
  [
    Este trabalho apresenta o desenvolvimento de um projeto técnico
    realizado pelos alunos do curso técnico, com o objetivo de verificar a
    viabilidade de uma solução para o problema estudado no ambiente escolar.
    A metodologia adotada combinou a pesquisa bibliográfica, a análise de
    requisitos e a realização de testes em laboratório, com registro dos
    resultados em planilhas e comparação com os parâmetros definidos no
    início do projeto. Os resultados obtidos demonstraram que a solução
    proposta atende aos requisitos estabelecidos, apresenta custo compatível
    com a realidade dos alunos e pode ser reproduzida com materiais de baixo
    custo disponíveis na região. As principais limitações encontradas foram o
    tempo disponível para os ensaios e a variação das condições ambientais
    durante as medições. Conclui-se que o projeto é viável e pode ser
    aplicado na prática, desde que sejam feitas as devidas adaptações e que os
    controles de qualidade sejam mantidos. O trabalho contribui para o
    desenvolvimento de competências técnicas e para a integração entre teoria
    e prática na educação profissional.
  ],
  [Palavras-chave],
  "educação profissional; projeto técnico; viabilidade",
)
```

**Contagem de palavras:** este texto tem **165 palavras** (o Typst conta os espaços em branco; a linha `Edite este texto...` da pasta-modelo não faz parte do resumo e, se contada, somaria 9 — no arquivo do modelo o helper lê 174). O texto entregue pelo grupo não leva essa linha. Está dentro do limite de 150 a 500, então compila.

**Conferir:** título RESUMO centralizado; **um único parágrafo**, sem recuo de primeira linha; palavras-chave em negrito.

**Onde está no manual:** 5.2.9 (pp. 41-42) — de 150 a 500 palavras, parágrafo único, sem recuo, palavras-chave.

**Testes negativos do limite:** troque o conteúdo de `01-pre-textuais\01-08-resumo.typ` por cada bloco abaixo, um de cada vez, compile e confira a mensagem. Ambos estão marcados com `// TESTE NEGATIVO` e não devem ser mantidos no arquivo final. Depois de cada teste, **restaure o bloco positivo** do início desta seção.

Teste 1 — resumo com 100 palavras (abaixo do mínimo): o texto é o Lorem ipsum de 100 palavras pedido na revisão.

```typst
// TESTE NEGATIVO — deve falhar: resumo com 100 palavras (mínimo é 150)
#import "../tcc.typ": resumo

#resumo(
  [
    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec
    condimentum, nulla in bibendum placerat, velit lectus pulvinar lorem, eu
    tristique augue dui vel justo. Vestibulum ante ipsum primis in faucibus
    orci luctus et ultrices posuere cubilia curae; Etiam nec felis non
    mauris laoreet eleifend. Morbi vel ipsum sit amet erat dictum consequat.
    Vivamus tortor orci, suscipit at augue a, imperdiet dignissim mi.
    Maecenas porta augue non lacus vestibulum, sit amet fringilla magna
    eleifend. Etiam venenatis ullamcorper nulla aliquam maximus. Fusce
    tortor ligula, eleifend nec ex ut, tincidunt dapibus odio. Vivamus
    semper consequat porta. Etiam auctor tincidunt odio non imperdiet.
    Quisque.
  ],
  [Palavras-chave],
  "teste; mínimo; resumo",
)
```

**Esperado:** `error: panicked with: O texto tem 100 palavras e o manual (5.2.9, item h) exige pelo menos 150. Acrescente texto ao resumo.`

Teste 2 — resumo com 550 palavras (acima do máximo): os seis parágrafos do Lorem ipsum de 550 palavras pedidos na revisão (106 + 50 + 108 + 122 + 102 + 62 palavras).

```typst
// TESTE NEGATIVO — deve falhar: resumo com 550 palavras (máximo é 500)
#import "../tcc.typ": resumo

#resumo(
  [
    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla dapibus
    eros et feugiat feugiat. Mauris vitae pharetra eros. Nam et augue
    faucibus, pretium lectus a, hendrerit sem. In et orci a nisi eleifend
    scelerisque. Aliquam in nisi blandit, hendrerit neque eu, imperdiet
    nunc. Sed quis dolor eu justo imperdiet bibendum. Morbi porttitor neque
    at faucibus ornare. Sed nec tincidunt ante, non tempus felis. Aenean
    bibendum ornare egestas. Cras pulvinar vulputate efficitur. Sed mollis
    dui turpis, nec molestie risus viverra ac. Donec et purus varius,
    rhoncus lorem a, auctor ex. Maecenas nibh leo, malesuada in malesuada
    ac, egestas ut tellus. Nullam vel consectetur nisl, ut ultrices velit.

    Curabitur dictum erat ut iaculis scelerisque. Integer quis sapien a enim
    iaculis varius at at sem. Morbi pellentesque est urna. Nullam non lectus
    dolor. Aliquam nec ex porttitor, rhoncus dolor vitae, volutpat justo.
    Nullam rutrum molestie nulla, quis semper nulla. Duis id tincidunt
    neque. Aliquam auctor ut orci at vestibulum.

    Praesent sed bibendum urna, nec elementum odio. Pellentesque ultricies
    finibus mi, ut ultricies turpis vehicula id. Sed ornare mi viverra
    tortor rutrum, id feugiat elit aliquam. Curabitur in lacus lobortis
    mauris bibendum semper nec sed augue. Cras ornare, lectus a hendrerit
    ultrices, felis elit tincidunt nulla, quis mattis diam augue vel diam.
    Proin interdum neque lacus, non malesuada diam feugiat sit amet.
    Suspendisse potenti. Aenean ultricies iaculis nisl a dapibus. Quisque
    magna nisi, tempor id dui non, cursus sollicitudin velit. Nullam vel
    eros augue. Nulla dictum finibus elementum. In pulvinar augue at nibh
    pulvinar, dictum dictum turpis lacinia. Integer molestie diam non enim
    porta, quis maximus augue mollis.

    Aenean tempus vestibulum tortor at eleifend. Aliquam fringilla, elit
    eget dictum accumsan, dolor est laoreet ipsum, vitae consequat tellus
    dolor a ligula. Fusce non tortor vulputate, gravida ante non, eleifend
    dolor. Phasellus vehicula lacinia lacus non semper. Vivamus mi dui,
    tincidunt at turpis eu, mattis porta dui. Curabitur sagittis dictum
    convallis. Nunc ultrices arcu ac dictum finibus. Sed a iaculis sem. Duis
    nibh odio, viverra eu ultricies sit amet, pretium nec ipsum. Suspendisse
    rutrum mollis erat, convallis consectetur magna finibus sed. Nunc non
    felis id eros dignissim eleifend. Phasellus lacinia tortor sed risus
    suscipit eleifend. Phasellus at ligula sem. Nullam sit amet nibh
    rhoncus, feugiat arcu in, ornare nulla. Aenean ac odio laoreet, laoreet
    elit non, tristique eros. Praesent viverra sagittis lacinia.

    Vivamus ex risus, ornare in erat at, vestibulum molestie ex. Fusce non
    dictum quam, in sagittis lorem. Cras eget egestas neque. Sed imperdiet
    eleifend mollis. Morbi mollis turpis eget leo imperdiet eleifend. Nulla
    facilisi. Morbi convallis odio sed odio accumsan dictum. In
    pellentesque, purus vitae sagittis facilisis, magna odio pulvinar dui,
    id iaculis ligula dolor et magna. Curabitur finibus condimentum laoreet.
    Nam nunc lectus, tempus ac malesuada ac, accumsan congue enim. Praesent
    ut erat condimentum, gravida metus vitae, congue lacus. Praesent
    convallis lacus massa, vitae rhoncus risus porta eu. Donec a efficitur
    risus. Donec feugiat neque arcu, id posuere dui pretium nec.

    Praesent nec semper nibh, eget pellentesque ligula. Sed lacinia quam non
    fringilla iaculis. Praesent rhoncus tellus sed lorem pulvinar malesuada.
    Aliquam erat volutpat. Aliquam id consectetur lectus. Vestibulum
    porttitor risus felis, quis aliquam sapien vestibulum in. Donec
    ullamcorper tempor nulla, et venenatis nisl efficitur in. Donec suscipit
    orci non odio pharetra, laoreet pharetra ligula egestas. Phasellus
    suscipit enim dolor, ullamcorper suscipit turpis.
  ],
  [Palavras-chave],
  "teste; máximo; resumo",
)
```

**Esperado:** `error: panicked with: O texto tem 550 palavras e o manual (5.2.9, item h) limita o resumo a 500. Reduza o texto.`

| Item |
|---|
| O resumo positivo tem entre 150 e 500 palavras e compila sem erro |
| O resumo ocupa um único parágrafo e não tem recuo de primeira linha |
| O rótulo "Palavras-chave:" sai em negrito |
| O teste negativo de 100 palavras para a compilação com a mensagem do mínimo de 150 |
| O teste negativo de 550 palavras para a compilação com a mensagem do máximo de 500 |

### 3.7 Abstract — `01-pre-textuais\01-09-abstract.typ`

```typst
#import "../tcc.typ": abstract

#abstract(
  [
    This work presents the development of a technical project carried out
    by students of the technical course, aiming to verify the viability of a
    solution for the problem studied in the school environment. The
    methodology combined bibliographic research, requirements analysis, and
    laboratory tests, with results recorded in spreadsheets and compared with
    the parameters defined at the beginning of the project. The results
    showed that the proposed solution meets the established requirements, has
    a cost compatible with the students' reality, and can be reproduced with
    low-cost materials available in the region. The main limitations found
    were the time available for the tests and the variation of environmental
    conditions during the measurements. It is concluded that the project is
    viable and can be applied in practice, provided that the necessary
    adaptations are made and quality controls are maintained. The work
    contributes to the development of technical skills and to the integration
    between theory and practice in professional education.
  ],
  [Keywords],
  "professional education; technical project; viability",
)
```

**Contagem de palavras:** este texto tem **156 palavras** (sem a linha `Edite este texto...`; com ela, o arquivo do modelo leria 165). Também está dentro do limite; o helper `#abstract` aceita `titulo:` se o grupo quiser outro rótulo, mas o padrão do manual é ABSTRACT.

**Onde está no manual:** 5.2.10 (p. 42) — mesmas características do resumo.

**Teste negativo — abstract curto:** troque o conteúdo de `01-pre-textuais\01-09-abstract.typ` pelo bloco abaixo (o resumo em inglês da versão anterior do guia, com 130 palavras), compile e confira a mensagem. Depois **restaure o bloco positivo** do início desta seção.

```typst
// TESTE NEGATIVO — deve falhar: abstract com 130 palavras (mínimo é 150)
#import "../tcc.typ": abstract

#abstract(
  [
    This work presents the development of a low-cost tensile testing bench
    with automatic data acquisition for the mechanics laboratory of a
    technical school. The objective was to verify whether a low-cost prototype
    produces results compatible with those of a universal testing machine. The
    methodology combined bibliographic research, requirements gathering with
    teachers and laboratory technicians, and comparative tests on five ABNT
    1020 steel specimens. Force was measured with a load cell calibrated with
    standard masses, and displacement was estimated from the rotation of the
    trapezoidal screw. Results showed a maximum error of 3.1% in maximum force
    and 2.4% in yield force compared with the universal machine. The prototype
    is adequate for teaching use, although deformation should be measured
    directly in future work. The total component cost was R\$ 1,350.00,
    excluding labor.
  ],
  [Keywords],
  "technical education; tensile testing; data acquisition",
)
```

**Esperado:** `error: panicked with: O texto tem 130 palavras e o manual (5.2.10) exige pelo menos 150. Acrescente texto ao resumo.` (o helper reaproveita `bloco-resumo`; a seção citada é 5.2.10).

| Item |
|---|
| O abstract positivo tem entre 150 e 500 palavras e compila sem erro |
| O título ABSTRACT sai centralizado, como o título do resumo |
| O abstract mantém parágrafo único, sem recuo e com palavras-chave em negrito, como o resumo |
| O teste negativo do abstract curto (130 palavras) para a compilação com a mensagem do mínimo de 150 |

### 3.8 Listas — só ativar

Os quatro arquivos já estão prontos; a lista é gerada a partir das figuras, quadros e tabelas do texto (Passo 4). Não edite o conteúdo deles, exceto abreviaturas e símbolos, que são digitados à mão.

**`01-pre-textuais\01-12-lista-de-abreviaturas-e-siglas.typ`** — complete abaixo do título:

```typst
#import "../tcc.typ": titulo-sem-numero

#pagebreak()
#titulo-sem-numero([LISTA DE ABREVIATURAS E SIGLAS])

#table(
  columns: 1,
  stroke: none,
  inset: (x: 0pt, y: 2pt),
  [ABNT — Associação Brasileira de Normas Técnicas],
  [IBGE — Instituto Brasileiro de Geografia e Estatística],
  [SENAI — Serviço Nacional de Aprendizagem Industrial],
  [TCC — Trabalho de Conclusão de Curso],
)
```

**`01-pre-textuais\01-13-lista-de-simbolos.typ`** — complete abaixo do título:

```typst
#import "../tcc.typ": titulo-sem-numero

#pagebreak()
#titulo-sem-numero([LISTA DE SÍMBOLOS])

#table(
  columns: 1,
  stroke: none,
  inset: (x: 0pt, y: 2pt),
  [$sigma$ — tensão normal],
  [$epsilon$ — deformação específica],
  [$F$ — força aplicada],
  [$A_0$ — área inicial da seção transversal],
)
```

**Onde está no manual:** 5.2.11 (p. 42) lista de ilustrações; 5.2.12 (p. 43) lista de tabelas; 5.2.13 (p. 43) abreviaturas e siglas; 5.2.14 (p. 44) símbolos; 2.9 (p. 7) uso de siglas no texto.

| Item |
|---|
| A lista de ilustrações traz cada figura e quadro com título e número de página, separados por travessão (ex.: "Figura 1 – Título") |
| A lista de tabelas é separada da lista de ilustrações e traz cada tabela com título e número de página |
| A lista de abreviaturas e siglas fica em ordem alfabética |
| A lista de símbolos segue a ordem em que os símbolos aparecem no texto |

### 3.9 Sumário — não editar

O sumário é gerado automaticamente. Ele deve listar **apenas** os elementos textuais e pós-textuais: introdução, seções, considerações finais, referências, glossário, apêndice, anexo e índice. **Não** entram dedicatória, agradecimentos, epígrafe nem as listas.

**Onde está no manual:** 5.2.15 (pp. 44-45) e NBR 6027.

| Item |
|---|
| Os elementos pré-textuais (dedicatória, agradecimentos, epígrafe e as listas) ficam fora do sumário |
| Os elementos textuais e pós-textuais (introdução, seções, considerações finais, referências, glossário, apêndice, anexo e índice) aparecem no sumário |
| A grafia dos títulos no sumário é a mesma do texto (maiúsculas, negrito e itálico) |
| Os títulos do sumário ficam alinhados pela margem do indicativo mais extenso |

> O manual pede alinhamento pela "margem do indicativo mais extenso". O template usa uma coluna fixa de 5,5 em. Compare com um indicativo longo (o teste cria `4.1.1.1.1`) e registre se ficou alinhado.

### 3.10 Compilar e conferir a ordem

Execute `gerar-pdf.bat` na pasta do grupo, escolha a **v013** e abra o PDF. Confira a sequência das páginas:

capa → folha de rosto → errata → folha de aprovação → dedicatória → agradecimentos → epígrafe → resumo → abstract → lista de ilustrações → lista de tabelas → abreviaturas e siglas → símbolos → sumário → introdução.

**Onde está no manual:** figura 2 (p. 32), que traz a estrutura completa.

| Item |
|---|
| A ordem dos elementos pré-textuais é a da figura 2 |
| Capa e folha de rosto saem sem número de página |
| A numeração de página fica visível a partir da introdução |
| A folha de aprovação fica dentro da margem inferior |

---

## Passo 4 — Elementos textuais

### 4.1 Estrutura dos includes

`02-textuais\_include.typ` já encadeia as três pastas. Não precisa mexer.

### 4.2 Introdução — `02-textuais\01-introducao\02-01-01-introducao.typ`

```typst
#import "../../tcc.typ": nota

= Introdução

O ensaio de tração é um dos procedimentos mais utilizados no ensino de
materiais, porque relaciona a força aplicada a um corpo de prova com a
deformação resultante e permite obter propriedades como limite de
escoamento, resistência máxima e alongamento @callister2020. Em um curso
técnico de mecânica, esse ensaio conecta conteúdos de resistência dos
materiais, metrologia e controle de qualidade, e costuma ser o primeiro
contato dos alunos com a curva tensão-deformação @hibbeler2019.

Nas escolas de ensino médio técnico, porém, o ensaio depende de uma
máquina universal de ensaios, equipamento caro, pesado e geralmente
disponível em poucas unidades. Com turmas numerosas, cada grupo dispõe de
poucos minutos junto à máquina, e o registro dos dados é feito à mão, em
papel, o que aumenta a chance de erro de transcrição. Além disso, a
leitura analógica da força dificulta a observação do comportamento do
material entre o escoamento e a ruptura.

A situação descrita motiva a pergunta que orienta este trabalho: é
possível construir, com componentes de baixo custo, uma bancada didática
de ensaios de tração que registre os dados automaticamente e apresente
resultados compatíveis com os de uma máquina universal? Trabalhos
anteriores já descreveram bancadas de baixo custo para laboratórios
didáticos @souza2019, mas poucos discutem a comparação direta com o
equipamento industrial da própria escola. O objetivo geral é desenvolver
um protótipo com essa finalidade. Os objetivos específicos são levantar
os requisitos do laboratório, construir a bancada com componentes
acessíveis e comparar os resultados obtidos com os da máquina universal
da escola.

A justificativa do trabalho está na possibilidade de ampliar o tempo de
prática por aluno, reduzir o erro de registro e permitir que o grupo
visualize a curva força-deslocamento durante o ensaio. A pesquisa
caracteriza-se como desenvolvimento de protótipo e adotou pesquisa
bibliográfica, levantamento de requisitos com os professores do curso e
ensaios comparativos em laboratório. O trabalho está organizado em
referencial teórico, materiais e métodos, resultados e discussão e
considerações finais.

A máquina universal do laboratório é um modelo didático com capacidade de
100 kN#nota[Informação fornecida pela coordenação do laboratório em
setembro de 2026.], calibrada anualmente por laboratório acreditado.
```

**Conferir no PDF:** título "1 INTRODUÇÃO" em nova página, maiúsculas, negrito, junto da margem esquerda; texto justificado; primeira linha de cada parágrafo recuada; nota de rodapé em fonte 10, com filete.

**Onde está no manual:** 5.3.1 (p. 46); 2.1 e 2.2 (p. 3); 2.3 (p. 4); 2.4 (pp. 4-5); 2.7 (pp. 6-7).

| Item |
|---|
| A seção primária Introdução começa em página nova |
| O título "1 INTRODUÇÃO" sai em maiúsculas e negrito, sem ponto final |
| O texto da introdução fica justificado, com entrelinha 1,5 |
| A primeira linha de cada parágrafo tem recuo de 1,25 cm, inclusive no primeiro parágrafo |
| A nota de rodapé sai em fonte 10, com espaço simples e filete acima |

### 4.3 Referencial teórico — `02-textuais\02-desenvolvimento\02-02-01-referencial-teorico.typ`

Este arquivo existe para testar **todos os níveis de título**, a **citação longa**, as **citações que entram na bibliografia** (`@souza2019` e `@inmetro2022`), o **apud** e **três notas de rodapé na mesma página**.

```typst
#import "../../tcc.typ": citacao-longa, nota

= Referencial teórico

== Ensaio de tração

O ensaio de tração consiste em submeter um corpo de prova a um esforço
axial crescente até a ruptura, registrando a força e o deslocamento
correspondente @callister2020.

=== Tensão e deformação

A tensão normal é calculada pela razão entre a força aplicada e a área
inicial da seção transversal:

$ sigma = F / A_0 $

em que $F$ é a força, em newtons, e $A_0$ é a área inicial, em milímetros
quadrados.

==== Unidades

No Sistema Internacional, a tensão é expressa em pascal (Pa), e o
mega-pascal (MPa) corresponde a um newton por milímetro quadrado.

===== Conversão de unidades

Para converter kgf em N, multiplica-se por 9,80665. O valor adotado nos
ensaios foi arredondado para 9,81#nota[Arredondamento adotado para
simplificar os cálculos em sala de aula.].

== Aquisição automática de dados

A calibração é o ponto mais sensível do conjunto, como resume o trecho a
seguir.

#citacao-longa[
  A aquisição automática de dados exige atenção a três fatores: a
  resolução do conversor analógico-digital, a taxa de amostragem e a
  calibração do transdutor. Quando um desses fatores é negligenciado, a
  curva obtida pode esconder o escoamento do material e induzir a
  conclusões incorretas sobre o comportamento do corpo de prova
  @lima2021[p. 34].
]

=== Registro dos dados

O registro pode ser manual ou automático. No manual, o aluno anota a força
lida no mostrador; no automático, o conversor analógico-digital envia a
leitura a um computador.

==== Armazenamento

Os dados podem ser gravados em planilha ou em arquivo de texto, com uma
linha para cada leitura.

===== Frequência de amostragem

A taxa de amostragem escolhida deve ser suficiente para registrar a força
a cada variação relevante do ensaio.

=== Transdutores

O transdutor mais usado na bancada didática é a célula de carga, que
converte a força em sinal elétrico.

== Terceiro tema

Em estudo anterior sobre bancadas didáticas, Zanetti (2018 apud SOUZA,
2019, p. 50) relata que o custo dos transdutores é o principal entrave
para a difusão desses equipamentos em escolas técnicas @souza2019.

O Instituto Nacional de Metrologia, Qualidade e Tecnologia (INMETRO)
orienta a calibração periódica dos instrumentos de medição @inmetro2022.
A orientação do INMETRO vale também para as células de carga da bancada.

== Notas de rodapé

As três notas desta seção ficam no mesmo parágrafo, para conferir se saem
todas na mesma página, em fonte 10 e com espaço simples
#nota[Nota curta: informação fornecida pela coordenação do laboratório em setembro de 2026.],
com alinhamento pela segunda linha quando a nota quebra
#nota[Nota média: a calibração seguiu o procedimento do INMETRO e usou massas padrão de 5 kg, 10 kg e 20 kg; os valores estão na planilha do laboratório.],
e, por fim, com uma nota longa
#nota[Nota longa: o corpo de prova foi usinado conforme a NBR ISO 6892-1, com comprimento inicial de 50 mm e diâmetro de 10 mm; a taxa de carregamento ficou entre 1 mm/min e 5 mm/min durante todo o ensaio, e a temperatura ambiente foi registrada antes e depois de cada medição, entre 22 °C e 24 °C, faixa aceita pelo laboratório para os ensaios comparativos.],
como o manual pede.
```

**Conferir no PDF:** a numeração dos títulos (o Referencial teórico é a seção **2**, porque a Introdução é a 1):

- `2 REFERENCIAL TEÓRICO` — maiúsculas e negrito;
- `2.1 Ensaio de tração` — negrito, primeira letra maiúscula;
- `2.1.1 Tensão e deformação` — negrito e itálico;
- `2.1.1.1 Unidades` — itálico;
- `2.1.1.1.1 Conversão de unidades` — sublinhado (5º nível);
- `2.2 Aquisição automática de dados`;
- `2.2.1 Registro dos dados`, `2.2.1.1 Armazenamento`, `2.2.1.1.1 Frequência de amostragem` e `2.2.2 Transdutores` — segundo ramo com todos os níveis;
- `2.3 Terceiro tema`;
- `2.4 Notas de rodapé`;
- a equação aparece centralizada ou destacada, sem número;
- a citação longa tem recuo de 4 cm, fonte 10, espaço simples e nenhuma aspa;
- `@souza2019` e `@inmetro2022` geram citações autor-data no texto e as duas obras entram na lista de referências; `@lima2021[p. 34]` também;
- a citação de citação usa "apud" no texto, como "Zanetti (2018 apud SOUZA, 2019, p. 50)";
- "Instituto Nacional de Metrologia, Qualidade e Tecnologia (INMETRO)" aparece por extenso na primeira menção e depois só "INMETRO";
- as **três notas** de 2.4 saem na **mesma página**, em fonte 10, numeradas em sequência, com filete e alinhamento pela segunda linha; a nota longa quebra em mais de uma linha;
- as notas das outras seções também saem em fonte 10 e a numeração segue até o fim do documento.

**Onde está no manual:** 2.4 e 2.4.1 (pp. 4-5) para os níveis e alíneas; 2.10 (p. 7) para equações e fórmulas; 3.1 a 3.4 (pp. 12-15) para citações; 3.5.1 (p. 16) para autor-data; 2.7 (pp. 6-7) para notas; 2.9 (p. 7) para siglas.

| Item |
|---|
| O título de nível 1 sai em maiúsculas e negrito, com a numeração 2 no Referencial teórico |
| O título de nível 2 sai em negrito e com a primeira letra maiúscula |
| O título de nível 3 sai em negrito e itálico |
| O título de nível 4 sai em itálico |
| O título de nível 5 sai sublinhado |
| Os títulos numerados saem sem ponto ou travessão depois do indicativo |
| O segundo ramo de títulos (2.2.1, 2.2.1.1, 2.2.1.1.1 e 2.2.2) recebe a mesma formatação por nível |
| A equação sai destacada, sem número quando desnecessário |
| A citação longa tem recuo de 4 cm, fonte 10, espaço simples e nenhuma aspa |
| A citação longa com `@lima2021[p. 34]` gera a citação autor-data com página |
| O "apud" aparece no texto como "Zanetti (2018 apud SOUZA, 2019, p. 50)" |
| A citação `@souza2019` aparece no texto e a obra entra na lista de referências |
| A citação `@inmetro2022` aparece no texto e a obra entra na lista de referências |
| O nome "Instituto Nacional de Metrologia, Qualidade e Tecnologia (INMETRO)" sai por extenso na primeira menção e a sigla "INMETRO" nas seguintes |
| As três notas de rodapé de 2.4 saem na mesma página, em fonte 10, com espaço simples e filete |
| A nota longa quebra em mais de uma linha com alinhamento pela segunda linha |
| A numeração das notas segue em sequência até o fim do documento |

### 4.4 Materiais e métodos — `02-textuais\02-desenvolvimento\02-02-02-materiais-e-metodos.typ`

Aqui entram o **quadro** (moldura fechada), a **figura** e a **tabela** (sem traços verticais nas laterais).

````typst
#import "../../tcc.typ": figura, tabela, codigo

= Materiais e métodos

== Requisitos do projeto

Os requisitos foram levantados em duas reuniões com os professores do
curso e com o técnico do laboratório, em agosto de 2026. O @quadro-requisitos
resume o resultado.

#tabela(
  table(
    columns: (auto, 1fr, auto),
    align: (center, left, center),
    [Código], [Requisito], [Prioridade],
    [R1], [Ensaiar corpos de prova de até 20 mm de diâmetro], [Essencial],
    [R2], [Registrar força e deslocamento automaticamente], [Essencial],
    [R3], [Custo total inferior a R\$ 3.000,00], [Desejável],
    [R4], [Exportar os dados para planilha eletrônica], [Desejável],
  ),
  [Requisitos levantados para a bancada didática],
  fonte: [Elaborado pelos autores, 2026.],
  tipo: [Quadro],
) <quadro-requisitos>

== Construção da bancada

A estrutura foi montada com perfis de alumínio de 40 mm por 40 mm,
fixados por cantoneiras. O esforço é aplicado por um fuso trapezoidal
acionado por motor de passo, e a força é medida por uma célula de carga
do tipo S. A @fig-bancada mostra a configuração adotada.

#figura(
  "imagens/bancada.svg",
  [Bancada didática de ensaios de tração],
  fonte: [Elaborada pelos autores, 2026.],
) <fig-bancada>

== Procedimento de ensaio

Foram ensaiados cinco corpos de prova de aço ABNT 1020, com três
repetições cada, a 2 mm/min e aquisição de 10 Hz. A @tab-forcas resume as
forças obtidas.

#tabela(
  table(
    columns: (auto, auto, auto, auto),
    align: (center, center, center, center),
    stroke: (x, y) => (
      left: none,
      right: none,
      top: if y == 0 { 1pt } else if y == 1 { 0.5pt } else { 0pt },
      bottom: 0pt,
    ),
    table.header(
      [Corpo de prova],
      [Escoamento (kN)],
      [Força máxima (kN)],
      [Erro máximo (%)],
    ),
    [1], [8,9], [9,8], [2,3],
    [2], [9,1], [10,1], [2,0],
    [3], [8,8], [9,7], [3,1],
    [4], [9,0], [10,0], [2,6],
    [5], [8,7], [9,6], [2,8],
    table.hline(stroke: 1pt),
  ),
  [Forças de escoamento e máxima obtidas na bancada],
  fonte: [Elaborada pelos autores, 2026.],
) <tab-forcas>

O @cod-leitura mostra a função que lê a célula de carga e aplica a
calibração obtida com as massas padrão, devolvendo a média de dez leituras.
No texto, o comando `Serial.println(valor);` aparece em linha, como
exemplo de uso.

#codigo(
  legenda: [Leitura da célula de carga],
  fonte: [Elaborado pelos autores, 2026.],
  rotulo: "cod-leitura",
)[
```cpp
#include <Arduino.h>

const int PINO_CELULA = A0;

float lerCelula(int pino) {
  long soma = 0;
  for (int i = 0; i < 10; i++) {
    soma += analogRead(pino);
    delay(10);
  }
  return soma / 10.0;
}
```
]

O registro contínuo usa o laço abaixo, que grava tempo e força no cartão
SD e repete a operação a cada 100 ms. O @cod-registro mostra o trecho
completo; ele é longo de propósito, para conferir a quebra entre páginas.

#codigo(
  legenda: [Registro contínuo no cartão SD],
  fonte: [Elaborado pelos autores, 2026.],
  rotulo: "cod-registro",
)[
```cpp
#include <Arduino.h>
#include <SD.h>

const int PINO_CELULA = A0;
const int PINO_SD = 10;
File arquivo;

void setup() {
  Serial.begin(9600);
  pinMode(PINO_SD, OUTPUT);
  if (!SD.begin(PINO_SD)) {
    Serial.println("Falha no cartao SD");
    return;
  }
  arquivo = SD.open("ensaio.csv", FILE_WRITE);
  if (arquivo) {
    arquivo.println("tempo,forca");
  }
}

void loop() {
  static unsigned long inicio = millis();
  float forca = lerCelula(PINO_CELULA);
  unsigned long tempo = millis() - inicio;
  if (arquivo) {
    arquivo.print(tempo);
    arquivo.print(",");
    arquivo.println(forca);
    arquivo.flush();
  }
  Serial.print(tempo);
  Serial.print(" ms: ");
  Serial.println(forca);
  delay(100);
}
```
]
````

**Conferir no PDF:**

- **quadro**: legenda em cima ("Quadro 1 – ..."), moldura fechada (linhas horizontais **e** verticais), fonte embaixo;
- **figura**: legenda em cima ("Figura 1 – ..."), fonte embaixo, ambas fonte 10 e acompanhando as margens da ilustração; o texto cita a figura por `@fig-bancada` e o PDF imprime "Figura 1";
- **tabela**: legenda em cima ("Tabela 1 – ..."), **sem traços verticais nas laterais**, traço sob o cabeçalho e no fim, fonte embaixo;
- **código**: legenda em cima ("Código 1 – ..." e "Código 2 – ..."), fonte embaixo, ambas em 10 pt; corpo em monoespaçada, alinhado à esquerda, com realce colorido; o `Código 2` é longo e deve continuar na página seguinte **sem perder linhas** e sem repetir a legenda; o texto cita `@cod-leitura` e `@cod-registro`, e o PDF imprime "Código 1" e "Código 2"; os códigos **não** entram na lista de ilustrações;
- o texto cita cada elemento antes de mostrá-lo, e os elementos aparecem perto do trecho citado.

**Onde está no manual:** 2.11 (p. 8) para ilustrações; 2.12 (pp. 9-11) para tabelas e quadros; figura 1 (p. 9) mostra a disposição dos elementos; a nota de rodapé 2 (p. 10) indica as normas IBGE. **Código não tem seção específica no manual:** a legenda acima e a fonte abaixo seguem, por analogia, o padrão das ilustrações (2.11), e o corpo em 10 pt segue as exceções de 2.1 (p. 3). Registre como decisão do projeto (D-44), não como exigência literal do manual.

| Item |
|---|
| A legenda fica acima do quadro, da figura e da tabela, em fonte 10, e a fonte fica abaixo, também em fonte 10 |
| A fonte é indicada com "Fonte:" e crédito de elaboração própria, como "Elaborada pelos autores, 2026." |
| O quadro sai com moldura fechada (linhas horizontais e verticais) |
| A tabela sai sem traços verticais nas laterais, com traço sob o cabeçalho e fechamento embaixo |
| A numeração é independente para Figura, Quadro, Tabela e Código |
| Cada elemento é citado no texto antes de aparecer |
| A figura é citada pelo rótulo `@fig-bancada` e o PDF imprime "Figura 1" |
| O código inline sai em monoespaçada 10 pt, na linha do texto |
| O código em bloco tem legenda numerada acima e fonte abaixo, ambas em 10 pt |
| O corpo do código sai em monoespaçada 10 pt, alinhado à esquerda e sem recuo |
| O código em bloco tem realce de sintaxe colorido |
| O Código 2 longo quebra entre páginas sem perder linhas e sem repetir a legenda |
| O código é citado pelos rótulos `@cod-leitura` e `@cod-registro`, impressos como "Código 1" e "Código 2" |
| Os códigos ficam fora da lista de ilustrações |

> A tabela ficou **sem** a última linha de fechamento? O `table.hline(stroke: 1pt)` deve fechá-la embaixo. Confira na imagem.

### 4.5 Resultados e discussão — `02-textuais\02-desenvolvimento\02-02-03-resultados-e-discussao.typ`

```typst
#import "../../tcc.typ": figura

= Resultados e discussão

== Comparação com a máquina universal

Os erros relativos ficaram abaixo de 3,1% na força máxima e de 2,4% na
força de escoamento, valores compatíveis com o uso didático. A Figura 2
compara a força máxima nos dois equipamentos.

#figura(
  "imagens/grafico.svg",
  [Força máxima por corpo de prova: bancada e máquina universal],
  fonte: [Elaborada pelos autores, 2026.],
)

== Limitações do protótipo

O protótipo estima o deslocamento a partir da rotação do fuso, o que
introduz erro na região plástica. A amostra de cinco corpos de prova é
pequena para generalizações, e a calibração foi feita apenas com massas
padrão.
```

**Conferir:** a segunda figura deve aparecer na lista de ilustrações logo depois do quadro e da primeira figura, na ordem do texto.

**Onde está no manual:** 5.2.11 (p. 42) — lista na ordem de ocorrência; 2.11 (p. 8).

| Item |
|---|
| A segunda figura aparece na lista de ilustrações depois do quadro e da primeira figura, na ordem do texto |
| A Figura 2 é numerada corretamente e sai com legenda em cima e fonte embaixo |

### 4.6 Considerações finais — `02-textuais\03-conclusao\02-03-01-consideracoes-finais.typ`

```typst
= Considerações finais

O protótipo atendeu ao objetivo geral, com erro máximo de 3,1% na força
máxima e 2,4% na força de escoamento em relação à máquina universal,
valores compatíveis com o uso didático. A aquisição automática reduziu o
tempo de registro dos dados e permitiu traçar a curva
força-deslocamento durante o ensaio.

As principais limitações são a estimativa do deslocamento a partir da
rotação do fuso, a amostra de cinco corpos de prova e a calibração apenas
com massas padrão. Como recomendações, sugere-se medir a deformação
diretamente e ampliar a amostra. O custo do protótipo, de R\$ 1.350,00 sem
mão de obra, é inferior ao de uma máquina universal comercial.
```

**Onde está no manual:** 5.3.3 (p. 46) e figura 2 (p. 32) — a conclusão é o último elemento textual.

| Item |
|---|
| As considerações finais aparecem depois do desenvolvimento |
| O título "5 CONSIDERAÇÕES FINAIS" é numerado como seção primária |

### 4.7 Imagens

Copie as duas imagens de `test\` para a pasta de imagens do grupo. Na raiz do projeto (`typist`), execute:

```powershell
Copy-Item .\test\bancada.svg .\grupos\Teste-Manual\imagens\bancada.svg
Copy-Item .\test\grafico.svg .\grupos\Teste-Manual\imagens\grafico.svg
```

**Conferir no PDF:** as duas imagens aparecem no lugar previsto, sem distorção, com a legenda em cima e a fonte embaixo; a **LISTA DE ILUSTRAÇÕES**, gerada automaticamente, traz o quadro e as duas figuras na ordem do texto, cada um com número, título e número de página.

**Onde está no manual:** 2.11 (p. 8) para as ilustrações (legenda acima, fonte abaixo, fonte 10); 5.2.11 (p. 42) para a lista de ilustrações (ordem de ocorrência, com número e página); 5.2.12 (p. 43) para a lista de tabelas.

| Item |
|---|
| A Figura 1 (bancada) aparece no PDF com legenda acima e fonte abaixo |
| A Figura 2 (gráfico) aparece no PDF com legenda acima e fonte abaixo |
| As duas imagens aparecem sem distorção |
| A LISTA DE ILUSTRAÇÕES traz o Quadro 1 com número, título e página corretos |
| A LISTA DE ILUSTRAÇÕES traz a Figura 1 com número, título e página corretos |
| A LISTA DE ILUSTRAÇÕES traz a Figura 2 depois da Figura 1, na ordem do texto, com número, título e página corretos |

### 4.8 Compilar e conferir o sumário do texto

Compile e confira: o sumário agora deve listar `1 INTRODUÇÃO`, `2 REFERENCIAL TEÓRICO` até o nível `2.4` (incluindo `2.1.1.1.1 Conversão de unidades` e o segundo ramo `2.2.1`–`2.2.2`), `3 MATERIAIS E MÉTODOS` até `3.3`, `4 RESULTADOS E DISCUSSÃO` até `4.2` e `5 CONSIDERAÇÕES FINAIS`.

**Onde está no manual:** 2.4 (pp. 4-5) e 5.2.15 (pp. 44-45) — a grafia do sumário é idêntica à do texto.

| Item |
|---|
| O sumário bate com todos os títulos do texto |
| Os níveis 4 e 5 (até `2.1.1.1.1` e `2.2.1.1.1`) aparecem no sumário |
| O segundo ramo (`2.2.1`, `2.2.1.1`, `2.2.1.1.1` e `2.2.2`) aparece no sumário com a grafia do texto |
| A página indicada em cada entrada confere com o PDF |

---

## Passo 5 — Elementos pós-textuais

Ative em `03-pos-textuais\_include.typ`:

```typst
// INCLUDE DOS ELEMENTOS PÓS-TEXTUAIS (manual, 5.4)

#include "03-01-referencias.typ"

// Opcionais, nesta ordem (manual, 5.4.2 a 5.4.4 e NBR 6034):
#include "03-02-glossario.typ"
#include "03-03-apendice.typ"
#include "03-04-anexo.typ"
#include "03-05-indice.typ"
```

### 5.1 Referências — `referencias.bib` (conferência)

O `referencias.bib` já foi preenchido no item **2.1**, com as seis entradas (`callister2020`, `hibbeler2019`, `souza2019`, `lima2021`, `inmetro2022` e `moura2024`). Não há segundo bloco para substituir aqui: **confira** apenas se as seis entradas continuam no arquivo e se cada obra citada no texto tem a sua entrada. Para listar as chaves do arquivo no PowerShell:

```powershell
Select-String -Path .\grupos\Teste-Manual\referencias.bib -Pattern '^@\w+\{'
```

A entrada `moura2024` é a obra citada na epígrafe (3.5); `callister2020` e `hibbeler2019` e `souza2019` aparecem na introdução (4.2); `lima2021`, `souza2019` e `inmetro2022` aparecem no referencial teórico (4.3). Se você apagar qualquer uma delas, a compilação para com `error: citation key ... is not present in the bibliography`.

**Onde está no manual:** 4 (pp. 21-30), 5.4.1 (p. 47) e NBR 6023 — a lista de referências reúne as obras citadas no texto, em ordem alfabética.

| Item |
|---|
| O `referencias.bib` mantém as seis entradas preenchidas no item 2.1 |
| Todas as obras citadas no texto, na epígrafe e no referencial têm entrada no `referencias.bib` |

### 5.2 Referências — `03-pos-textuais\03-01-referencias.typ`

```typst
#import "../tcc.typ": referencias, anais, patente

#referencias("referencias.bib")

// Entradas que o CSL não formata como o manual (4.6 e 4.7):
#anais(
  [*CID, Rodrigo*],
  [Bancadas didáticas no ensino técnico],
  [*ASSOCIAÇÃO BRASILEIRA DE ENSINO DE ENGENHARIA* et al. Anais do Congresso Brasileiro de Ensino de Engenharia],
  [Brasília],
  [10 out. 2023],
)

#patente(
  [*SILVA, João* et al.],
  [Sistema de aquisição de dados para ensaios de tração],
  [Escola SENAI Cidade Modelo],
  [BR n. 10 2026 000123-4],
  [12 jan. 2026],
)
```

**Conferir no PDF:** título REFERÊNCIAS centralizado, em maiúsculas, em negrito e sem número; entradas alinhadas à esquerda, em espaço simples, separadas por uma linha em branco; destaque em negrito no título (ou no autor, conforme o tipo); nenhuma referência numerada.

**Onde está no manual:** 5.4.1 (p. 47); capítulo 4 (pp. 21-30) para cada tipo — 4.1 livro (p. 21), 4.2 parte de livro (p. 22), 4.3 artigo (p. 23), 4.4 trabalhos acadêmicos (p. 23), 4.5 documento eletrônico (p. 24), 4.6 eventos (p. 25), 4.7 patentes (p. 26).

**Atenção:** o manual exige ordem alfabética. As entradas feitas com `#anais` e `#patente` são impressas **depois** da lista automática e não entram na ordenação. Registre o que observou; isso já é uma pendência conhecida (P-06).

> **Dissertação/tese (4.4):** pela decisão D-43, de 16/12/2026, a referência de dissertação/tese continua sendo gerada pelo CSL ABNT, e não pelo helper manual. A saída do CSL **diverge do exemplo 4.4 (p. 23)** em três pontos: falta o ano logo após o título; o travessão entre o tipo e o local sai sem espaços; e a ordem local/instituição fica invertida. Essa divergência é **conhecida e aceita** pelo professor, não é um defeito novo do teste. Registre na observação se a entrada `lima2021` apresentou essa forma; não marque "D" só por causa dela.

| Item |
|---|
| As referências saem em ordem alfabética geral |
| O livro (`callister2020`) sai no formato do manual (4.1) |
| O capítulo de livro (`hibbeler2019`) sai no formato do manual (4.2) |
| O artigo de periódico (`souza2019`) sai no formato do manual (4.3) |
| A dissertação (`lima2021`) sai no formato aceito pela D-43 (ressalva conhecida) |
| O site (`inmetro2022`) sai com "Disponível em" e "Acesso em" (4.5) |
| Os anais de evento saem pelo helper `#anais` (4.6) |
| A patente sai pelo helper `#patente` (4.7) |

### 5.3 Glossário — `03-pos-textuais\03-02-glossario.typ`

```typst
#import "../tcc.typ": glossario

#glossario[
  Bancada: estrutura que sustenta o corpo de prova e aplica o esforço
  durante o ensaio.

  Célula de carga: transdutor que converte força em sinal elétrico.

  Escoamento: ponto em que a deformação deixa de ser proporcional à
  tensão.
]
```

**Conferir:** título GLOSSÁRIO centralizado, em maiúsculas, em negrito e sem número, como os títulos sem indicativo do manual; entradas em ordem alfabética, com a palavra ou expressão seguida da definição; sem recuo de primeira linha.

**Onde está no manual:** 5.4.2 (p. 47) e 2.5 (p. 6).

| Item |
|---|
| O título GLOSSÁRIO sai centralizado, em maiúsculas, em negrito e sem número |
| As entradas do glossário ficam em ordem alfabética |
| As entradas do glossário saem sem recuo de primeira linha |

### 5.4 Apêndice — `03-pos-textuais\03-03-apendice.typ`

```typst
#import "../tcc.typ": apendice

#apendice([APÊNDICE A — ROTEIRO DE ENSAIO])

Medir o diâmetro do corpo de prova em três posições, com paquímetro de
resolução 0,01 mm, e calcular a área inicial.

Fixar o corpo de prova nas garras e verificar o alinhamento.

Configurar a velocidade em 2 mm/min e a aquisição em 10 Hz.

Iniciar o ensaio e registrar a força até a ruptura.
```

**Conferir:** o helper `#apendice` quebra a página, imprime o título "APÊNDICE A — ROTEIRO DE ENSAIO" centralizado, em maiúsculas, em negrito e sem indicativo numérico, e o inclui no sumário. O título ocupa uma página nova.

**Onde está no manual:** 5.4.3 (p. 47), 2.5 (p. 6) e figura 2 (p. 32).

| Item |
|---|
| O apêndice começa em página nova |
| O título "APÊNDICE A — ROTEIRO DE ENSAIO" sai centralizado, em maiúsculas, em negrito e sem indicativo numérico |
| O apêndice entra no sumário |

### 5.5 Anexo — `03-pos-textuais\03-04-anexo.typ`

```typst
#import "../tcc.typ": anexo

#anexo([ANEXO A — FICHA TÉCNICA DA CÉLULA DE CARGA])

Fabricante: Fabricante Modelo Indústria e Comércio.

Modelo: célula de carga tipo S, capacidade de 500 kgf.

Sensibilidade: 2,0 mV/V.

Fonte: Fabricante Modelo Indústria e Comércio (2026).
```

**Conferir:** o helper `#anexo` quebra a página, imprime o título "ANEXO A — FICHA TÉCNICA DA CÉLULA DE CARGA" centralizado, em maiúsculas, em negrito e sem indicativo numérico, e o inclui no sumário. A fonte do documento de outra autoria aparece no fim.

**Onde está no manual:** 5.4.4 (p. 48) — anexo é documento de outra autoria; o apêndice é do próprio autor. A fonte do documento deve aparecer.

| Item |
|---|
| O anexo começa em página nova |
| O título "ANEXO A — FICHA TÉCNICA DA CÉLULA DE CARGA" sai centralizado, em maiúsculas, em negrito e sem indicativo numérico |
| O anexo entra no sumário |
| A fonte do documento aparece no fim do anexo |

### 5.6 Índice — `03-pos-textuais\03-05-indice.typ`

```typst
#pagebreak()
#heading(level: 1, numbering: none)[ÍNDICE]

#table(
  columns: (1fr, auto),
  stroke: none,
  align: (left, right),
  [Aquisição de dados], [12],
  [Bancada didática], [18],
  [Célula de carga], [19],
  [Ensaio de tração], [16],
  [Máquina universal], [20],
)
```

**Conferir:** título ÍNDICE centralizado, em maiúsculas, em negrito e sem número; assuntos em ordem alfabética; número de página alinhado à direita.

**Onde está no manual:** 2.5 (p. 6) cita "índice(s)" entre os títulos sem indicativo; a figura 2 (p. 32) o coloca como último elemento pós-textuais opcional. **O sumário do manual não tem subseção 5.4.5 para o índice** — confira no texto da seção 5.4 (pp. 46-49) se há regra específica além da NBR 6034 e registre.

> **Índice montado à mão nesta versão:** o índice ainda é uma tabela digitada manualmente (o teste mostra só a formatação). Um índice automático, construído a partir de marcações no texto, está previsto para a versão `tcc-v014.typ` (pendência P-33) e não é objeto deste teste.

| Item |
|---|
| O título ÍNDICE sai centralizado, em maiúsculas, em negrito e sem número |
| Os assuntos do índice ficam em ordem alfabética |
| O número de página de cada assunto fica alinhado à direita |
| O índice é o último elemento pós-textual, como na figura 2 |
| A previsão do índice no manual (2.5 e figura 2) foi localizada |

---

## Passo 6 — Mecanismo do `gerar-pdf.bat`

1. Na primeira compilação, o script pede a versão: digite `13` (ou `v013`).
2. Confira `grupos\Teste-Manual\template-usado.txt` → deve conter `v013`.
3. Confira `grupos\Teste-Manual\saida\historico.txt` → uma linha com data, nome do PDF, `template v013` e a versão do Typst.
4. Abra as propriedades do PDF no leitor → em palavras-chave deve constar `template-v013`.
5. Compile de novo e pressione **Enter** no menu: a versão deve continuar v013 e o PDF novo deve ser `v002` (se a pasta `saida` estiver vazia, `v001`), **sem** apagar o `v001`.
6. Confira que `saida\.gerar-pdf.lock` não ficou para trás.

**Onde está no manual:** não se aplica — o menu, o histórico e os metadados são mecanismo do `gerar-pdf.bat`; a escolha da versão do template não altera regra do manual.

| Item |
|---|
| O menu do `gerar-pdf.bat` pede a versão na primeira compilação |
| O arquivo `template-usado.txt` registra `v013` |
| O arquivo `saida\historico.txt` registra a linha com data, PDF, `template v013` e versão do Typst |
| Os metadados do PDF trazem `template-v013` |
| A segunda compilação gera um PDF novo (`v002` ou seguinte) e preserva o `v001` |
| O bloqueio `saida\.gerar-pdf.lock` é removido ao final |

---

## Passo 7 — Conferência global do PDF

Faça esta parte no PDF final (o de maior número), com o manual ao lado.

| # | Item | Onde está no manual |
|---|---|---|
| 7.1 | O papel do PDF é A4 (21 × 29,7 cm) | 2.1, p. 3 |
| 7.2 | As margens são 3 cm na superior e na esquerda e 2 cm na inferior e na direita | 2.2, p. 3 |
| 7.3 | O texto do trabalho está justificado | 2.2, p. 3 |
| 7.4 | O texto sai em Arial 12 | 2.1, p. 3 |
| 7.5 | As exceções saem em Arial 10: citações longas, notas de rodapé, paginação, legendas e fontes de ilustrações/tabelas e código formatado | 2.1, p. 3 |
| 7.6 | A entrelinha é 1,5 no texto e simples nas exceções | 2.3, p. 4 |
| 7.7 | O recuo de parágrafo é de 1,25 cm, inclusive no primeiro parágrafo depois do título | 2.3, p. 4 |
| 7.8 | A numeração progressiva das seções chega ao nível quinário e sai sem ponto depois do indicativo | 2.4, pp. 4-5 |
| 7.9 | Toda seção primária começa em nova página | 2.4, p. 4 |
| 7.10 | A contagem de páginas começa na folha de rosto e o número aparece a partir do primeiro elemento textual, no canto superior direito, a 2 cm da borda | 2.8, p. 7 |
| 7.11 | As notas de rodapé saem em fonte 10, espaço simples, com filete de 5 cm e numeração sequencial | 2.7, pp. 6-7 |
| 7.12 | As ilustrações têm identificação acima e fonte abaixo, em fonte 10, acompanhando as margens da ilustração | 2.11, p. 8 |
| 7.13 | As tabelas saem sem traços verticais nas laterais e sem dados em branco | 2.12, pp. 9-10 |
| 7.14 | Os quadros saem com moldura fechada | 2.12, p. 10 |
| 7.15 | A ordem dos elementos no PDF segue a figura 2 do manual | 5.1, pp. 31-32 |
| 7.16 | Os títulos sem indicativo numérico saem centralizados, em maiúsculas, em negrito, com a mesma formatação das seções primárias | 2.5, p. 6 |
| 7.17 | O sumário lista só elementos textuais e pós-textuais e mantém a grafia do texto | 5.2.15, pp. 44-45 |
| 7.18 | A folha de aprovação tem linhas de assinatura de margem a margem, como na figura 6, com nome e instituição centralizados sob a linha | 5.2.5, pp. 38-39 (figura 6) |
| 7.19 | O código formatado sai em monoespaçada 10 pt, com legenda acima e fonte abaixo, alinhado à esquerda, com realce colorido e quebra entre páginas sem perder linhas | sem seção específica; por analogia, 2.1 (p. 3) e 2.11 (p. 8); D-44 |

### Como medir margem e posição sem instrumento caro

1. Imprima uma página de texto (não a capa) em A4, **sem** "ajustar à página".
2. Meça com régua: distância da borda esquerda ao início do texto (3 cm) e da borda superior ao início do texto (3 cm); da última linha ao pé (2 cm) e do fim da linha à direita (2 cm).
3. Meça a distância da borda superior até o número da página (2 cm, segundo 2.8).

### Fontes embutidas

No leitor de PDF: **Arquivo → Propriedades → Fontes** (no Adobe Acrobat Reader). Devem aparecer `Arial`, `Arial-BoldMT` e variações — nunca `Libertinus Serif`. Se o seu leitor não mostrar, registre "não verificado" e siga.


---

## 8. O que fazer com o resultado

- **Se todos os itens ficarem C:** o modelo passou no seu teste manual. Ainda assim, registro no projeto continua sendo necessário: eu atualizo `docs/TESTES.md` com a data, o grupo usado e o seu veredito.
- **Se houver D:** anote o item, a página do PDF e o que o manual pede. Não corrija nada agora. A correção de formatação vira uma versão nova do template (`tcc-v014.typ`), conforme a política de versões.
- **Se houver dúvida (o manual não deixa claro):** registre como pendência; não invente regra.

**O que me devolver:** o CSV preenchido, o PDF final e o número da página de cada divergência.

---

## 9. Armadilhas conhecidas

| Situação | Causa | O que fazer |
|---|---|---|
| Página em branco antes da errata | `#pagebreak()` extra antes de um elemento que já quebra página | use a sequência do passo 3.1 |
| Erro `file not found` em `imagens/...` | caminho relativo à raiz do grupo | use `"imagens/arquivo.svg"` |
| Erro `type string has no method map` | `autores: ("NOME")` sem vírgula em template antigo | a partir da v007 o template aceita; confira a versão escolhida |
| `tcc.typ` diferente do esperado | arquivo gerado, não editado | rode o `gerar-pdf.bat`, ele regrava |
| Sumário sem os pós-textuais | heading dos pós-textuais sem `level: 1` | mantenha `#heading(level: 1, numbering: none)` |
| Número de página nas pré-textuais | `inicio-textual` marcado cedo demais | o template marca na introdução; não altere |
| `error: cannot reference align` | rótulo `<fig-...>` em `#figura(...)` com template anterior à v009 | a partir da v009 a figura é referenciável; confira a versão escolhida |
| `error: unknown variable: codigo` | o arquivo de conteúdo usa `#codigo` mas não importa o helper | acrescente `codigo` à linha `#import "../../tcc.typ": ...` do próprio arquivo |
| `panicked with: O codigo exige o parametro legenda:` | chamada de `#codigo` sem `legenda:` | preencha `legenda: [Título da listagem]` |
| `panicked with: O codigo exige o parametro fonte:` | chamada de `#codigo` sem `fonte:` | preencha `fonte: [Elaborado pelos autores, 2026.]` |
| `@cod-...` não imprime "Código N" | rótulo digitado como `<cod-...>` depois da chamada | use `rotulo: "cod-..."` dentro do `#codigo`; o helper devolve um bloco, não um `figure` |
| Código sem cor | linguagem não informada depois das três crases | escreva ` ```cpp `, ` ```python ` etc. na primeira linha do bloco |
| Código inline sem cor | trecho entre crases não informa linguagem | é o comportamento esperado; o realce vale para blocos com linguagem |
| `panicked with: O texto tem N palavras e o manual (5.2.9, item h) exige pelo menos 150` | resumo abaixo do mínimo | acrescente texto ao resumo (ou ao abstract, se a mensagem citar 5.2.10) |
| `panicked with: O texto tem N palavras e o manual (5.2.9, item h) limita o resumo a 500` | resumo acima do máximo | reduza o texto para até 500 palavras |
| `panicked with: A epigrafe nao aceita mais o parametro autor:` | epígrafe com autoria digitada à mão | troque `autor:` por `chave:` (entrada do `referencias.bib`) e `pagina:` |
| `panicked with: A epigrafe exige o parametro chave:` ou `... pagina:` | epígrafe sem um dos parâmetros | informe `chave: "..."` e `pagina: "..."` |
| `error: citation key ... is not present in the bibliography` | obra citada sem entrada no `referencias.bib` | acrescente a entrada ao `referencias.bib` (item 2.1) |
| `error: unknown variable: apendice` ou `anexo` | helper chamado sem import | acrescente `apendice` ou `anexo` ao `#import "../tcc.typ": ...` do arquivo |
| `error: unknown variable: resumo` ou `abstract` | helper chamado sem import | acrescente `resumo` ou `abstract` ao `#import "../tcc.typ": ...` do arquivo |

---

## 10. Histórico deste documento

| Data | Alteração |
|---|---|
| 10/12/2026 | Criação, a pedido do professor, para o teste manual do modelo (D-32, v007) |
| 10/12/2026 | Resultados passam a ser anotados em `test/RESULTADO-TESTE-MANUAL-COMPLETO.csv`; tabelas do guia reduzidas à lista de itens |
| 10/12/2026 | Includes renomeados para `_include.typ` (D-33); caminhos e blocos de código atualizados |
| 17/12/2026 | Versão 2: atualizada para o template v012; teste de código formatado no Passo 4.4 (legenda, fonte, realce, 10 pt, quebra entre páginas e `@cod-...`); referências de dissertação/tese com a ressalva da D-43; Passo 6 e metadados em v012; CSV próprio (`-v002`), com resultados em branco |
| 17/12/2026 | Versão 3: atualizada para o template v013; `referencias.bib` preenchido antes de qualquer citação (item 2.1) e 5.1 vira conferência; testes negativos de resumo (100 e 550 palavras), abstract (130 palavras) e epígrafe (`autor:`, sem `chave:`, sem `pagina:` e chave inexistente); citações `@souza2019` e `@inmetro2022`, apud, segundo ramo de níveis e três notas na mesma página no 4.3; 4.7 copia as imagens de `test\` com `Copy-Item` e confere as figuras na lista de ilustrações; glossário descritivo no 5.3; `#apendice`/`#anexo` no 5.4/5.5; nota do índice automático para a v014 no 5.6; itens descritivos em todas as tabelas e no CSV (`-v003`), com 3 colunas no Passo 7 |

---

## 11. Como este documento foi validado (leia antes de confiar)

Este guia foi testado **tecnicamente**, para garantir que o código funciona e que a compilação não para no meio. Isso **não** é validação de conformidade com o manual — essa parte é a sua. As validações das versões anteriores deste guia estão registradas na seção 11 de `test/TESTE-MANUAL-COMPLETO-v002.md`.

| O que foi feito | Resultado | Data |
|---|---|---|
| Extração automática dos blocos de código do guia v003 para uma cópia de `modelo/` | 22 arquivos escritos (22 destinos únicos; `referencias.bib` escrito uma vez, no item 2.1); 7 blocos negativos (`// TESTE NEGATIVO`) e 4 blocos ignorados de propósito (3 comandos PowerShell — linhas 75, 1177 e 1230 — e 1 bloco sem linguagem — linha 95); nenhum bloco órfão | 17/12/2026 |
| Compilação com `ferramentas/typst.exe` (0.15.1) e `tcc-v013.typ` | Sucesso (exit 0), sem avisos, 27 páginas, 278.209 bytes; `template-v013` nos metadados; fontes Arial (normal, negrito, itálico e negrito-itálico), DejaVuSansMono e NewCMMath-Book embutidas | 17/12/2026 |
| Extração de texto do PDF | ERRATA na p. 3; LISTA DE ILUSTRAÇÕES na p. 10 (Quadro 1 – …, Figura 1 – … e Figura 2 – … na ordem); LISTA DE TABELAS na p. 11 (Tabela 1 – …); SUMÁRIO na p. 14 (níveis até `2.1.1.1.1` e `2.2.1.1.1`, `2.4 Notas de rodapé` e pós-textuais); notas 3, 4 e 5 na p. 17; REFERÊNCIAS na p. 23; GLOSSÁRIO na p. 24; APÊNDICE A na p. 25; ANEXO A na p. 26; ÍNDICE na p. 27 | 17/12/2026 |
| Conferência visual (páginas 3, 10, 14, 17 com zoom das notas, 23, 24, 25 e 27) | Errata com cabeçalho em negrito; listas de ilustrações e de tabelas com número, título e página; sumário com a grafia e os níveis do texto; as três notas de rodapé na mesma página, em fonte 10, com filete e alinhamento pela segunda linha (a nota longa quebra em três linhas); referências, glossário, apêndice e índice com os títulos e formatos previstos | 17/12/2026 |
| Testes negativos da epígrafe (item 3.5) | 4 casos (com `autor:`, sem `chave:`, sem `pagina:` e chave inexistente): todos com exit 1, sem PDF e com a mensagem esperada | 17/12/2026 |
| Testes negativos do limite de palavras (itens 3.6 e 3.7) | 3 casos (resumo com 100 palavras, resumo com 550 palavras e abstract com 130 palavras): todos com exit 1, sem PDF e com a mensagem esperada | 17/12/2026 |

**Mensagens dos sete testes negativos** (evidência em `%TEMP%\opencode\guia-v003-negativos\neg01\` a `neg07\log.txt`):

| Teste | Bloco | Resultado observado |
|---|---|---|
| neg01 | epígrafe com `autor:` (item 3.5) | exit 1, sem PDF; `error: panicked with: A epigrafe nao aceita mais o parametro autor:. Use chave: com a chave de uma entrada do referencias.bib e pagina:, ...` |
| neg02 | epígrafe sem `chave:` (item 3.5) | exit 1, sem PDF; `error: panicked with: A epigrafe exige o parametro chave:, ...` |
| neg03 | epígrafe sem `pagina:` (item 3.5) | exit 1, sem PDF; `error: panicked with: A epigrafe exige o parametro pagina:, ...` |
| neg04 | chave `naoexiste2026` fora do `referencias.bib` (item 3.5) | exit 1, sem PDF; ``error: citation key `naoexiste2026` is not present in the bibliography`` |
| neg05 | resumo com 100 palavras (item 3.6) | exit 1, sem PDF; `error: panicked with: O texto tem 100 palavras e o manual (5.2.9, item h) exige pelo menos 150. Acrescente texto ao resumo.` |
| neg06 | resumo com 550 palavras (item 3.6) | exit 1, sem PDF; `error: panicked with: O texto tem 550 palavras e o manual (5.2.9, item h) limita o resumo a 500. Reduza o texto.` |
| neg07 | abstract com 130 palavras (item 3.7) | exit 1, sem PDF; `error: panicked with: O texto tem 130 palavras e o manual (5.2.10) exige pelo menos 150. Acrescente texto ao resumo.` |

**Evidência da validação v003:** `%TEMP%\opencode\guia-v003\out.pdf`, `log.txt` (vazio, sem avisos), `png\pag-03.png`, `pag-10.png`, `pag-11.png`, `pag-14.png`, `pag-15.png`, `pag-16.png`, `pag-17.png`, `zoom-p17-notas.png` e `pag-23.png` a `pag-27.png`; testes negativos em `%TEMP%\opencode\guia-v003-negativos\neg01\` a `neg07\` (`log.txt` e exit 1, sem PDF). Áreas temporárias, fora do repositório; sem SHA-256 fixo porque o PDF do Typst não é reproduzível byte a byte.

**O que este teste não cobre:**

- medições de margem, fonte e entrelinha no PDF (Passo 7 é justamente isso);
- comparação com as figuras do manual;
- execução pelo `gerar-pdf.bat` em grupo real (o teste acima compilou direto pelo `typst.exe`, sem o BAT);
- o índice automático (previsto para a v014, P-33): o índice deste guia é digitado à mão;
- máquina diferente desta.

**Rótulo de figura:** a partir da v009, `#figura(...)` devolve o próprio `figure`, então o rótulo `<fig-...>` funciona e o texto pode citar a figura com `@fig-...` (o guia faz isso no passo 4.4). Nas versões até a v008 a função devolvia `align(...)` e o rótulo falhava com `error: cannot reference align`.

**Rótulo de código:** na v012, `#codigo(...)` devolve um `block` quebrável, não um `figure`. Por isso o rótulo de código é o parâmetro `rotulo: "cod-..."` dentro da chamada, e não `<cod-...>` depois dela. A citação `@cod-...` imprime "Código N" e a legenda não se repete nas páginas de continuação. O código inline entre crases sai sem realce colorido; o realce vale para blocos que informam a linguagem.

