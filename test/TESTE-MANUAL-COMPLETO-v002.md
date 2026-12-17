# Teste manual do modelo do TCC — passo a passo (versão 2)

**Versão:** 2, de 17/12/2026. Substitui a versão 1 (`TESTE-MANUAL-COMPLETO.md`), de 10/12/2026, para acompanhar o template **v012** e incluir o teste de **código formatado** (Passo 4.4). A versão 1 permanece no repositório como registro.

**Objetivo:** montar um TCC completo com a pasta-modelo, compilar pelo `gerar-pdf.bat` e conferir o resultado, item por item, contra o *Manual de Normalização de Trabalhos Acadêmicos — Ensino Superior SENAI-SP, 3ª edição, setembro de 2025*.

**Modelo de referência:** `ferramentas/template/tcc-v012.typ`. Se já houver versão mais nova quando o teste for executado, escolha-a no menu e registre qual foi usada; a formatação de código pode variar se ela tiver sido alterada.

**Quem faz a comparação:** o professor. Este documento não afirma que nada está conforme. Ele diz **o que olhar** e **onde está a regra**; o veredito de cada item é seu.

**Arquivo do manual:** `docs/Manual de Normalização de Trabalho Academico - Senai 2025.pdf`.
As páginas citadas são as **impressas no rodapé do manual**, não as do visualizador de PDF (há 5 páginas de capa/sumário antes da página 1).

**Tempo estimado:** 2 a 3 horas, com calma. Dá para fazer em partes: cada passo termina com uma compilação e uma conferência.

---

## 1. Como usar este documento

1. Leia o passo inteiro antes de executar.
2. Crie/edite os arquivos exatamente como indicado. O código é para **copiar e colar**.
3. Compile e confira o PDF no ponto indicado.
4. Anote o resultado **no arquivo `test/RESULTADO-TESTE-MANUAL-COMPLETO-v002.csv`**, na linha do item: **C** = conforme, **D** = divergente, **NA** = não se aplica, e a observação no campo próprio. As tabelas deste documento são só a lista de itens; não escreva nelas.
5. No fim, salve o CSV e me devolva junto com o PDF. Não corrija o template durante o teste: se algo estiver errado, registre e seguimos para uma versão nova (`tcc-v013.typ`).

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
| 2 | Identificação do trabalho (`dados.typ`) | 5.2.1 (p. 32) |
| 3 | Pré-textuais completos | 5.2 (pp. 32-45) |
| 4 | Textuais: títulos, citações, notas, equações, ilustrações, tabelas e código formatado | 2.4 a 2.12; 3; 5.3 |
| 5 | Pós-textuais: referências, glossário, apêndice, anexo, índice | 4; 5.4 |
| 6 | Mecanismo do `gerar-pdf.bat` | — |
| 7 | Conferência global (margem, fonte, espaçamento, paginação) | 2.1 a 2.3; 2.8 |

### 2.1 Registro dos resultados no CSV

O arquivo **`test/RESULTADO-TESTE-MANUAL-COMPLETO-v002.csv`** tem 119 itens (120 linhas com o cabeçalho), com as colunas:

| Coluna | O que contém |
|---|---|
| Passo | Numeração do passo (0 a 7; nos passos com subseções, 3.1, 4.4 etc.) |
| Item | O que deve ser testado, na mesma ordem deste documento |
| Conferir | Seção e página do manual onde está a regra |
| Resultado | Vazio, para você preencher: **C**, **D** ou **NA** |
| Observação | Vazio, para o que você quiser registrar |

Como abrir no Excel:

1. Dê duplo clique no arquivo. O Excel em português abre direto em colunas, porque o separador é `;` e o arquivo tem marca de codificação UTF-8.
2. Se abrir tudo em uma coluna só: **Dados → Obter dados → De texto/CSV**, escolha o arquivo, marque **Delimitado por ponto e vírgula** e confirme a codificação **65001: Unicode (UTF-8)**.
3. Preencha apenas as colunas **Resultado** e **Observação**. Não digite `;` dentro de uma célula, para não deslocar as colunas.
4. Salve com **Ctrl+S** e confirme **Usar formato CSV** quando o Excel perguntar. O separador continua `;`, e os acentos são preservados.

Os itens de cada passo aparecem neste documento como uma lista simples; o CSV segue a mesma ordem.

> **Resultados em branco:** esta versão do CSV sai com as colunas **Resultado** e **Observação** vazias. A v001 registrava um preenchimento parcial da rodada anterior; como o template mudou (v012) e itens novos foram incluídos, o teste deve ser anotado do zero. Não copie os "C" da v001 para esta versão.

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
| Typst responde `0.15.1` |
| Os 4 arquivos de Arial existem |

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
| Grupo criado sem erro |
| Estrutura de pastas criada |
| Arquivo "Teste-Manual\tcc.typ" deve estar ausente antes da primeira compilação |

> **Nota sobre o `tcc.typ`:** o arquivo fica em `grupos\Teste-Manual\tcc.typ`, na raiz da pasta do grupo. A pasta-modelo não o contém: o `gerar-pdf.bat` o gera na primeira compilação, copiando a versão escolhida de `ferramentas\template\` (no teste, a `tcc-v012.typ`). Depois de compilar, ele passa a existir e começa com a linha `// GERADO pelo gerar-pdf.bat a partir de tcc-v012.typ - nao edite`. Para conferir no PowerShell: `Test-Path "grupos\Teste-Manual\tcc.typ"` — `False` antes da compilação, `True` depois.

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
| Compila sem erro depois de editar |
| Autores na ordem alfabética (5.2.1) |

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

| Item |
|---|
| Compila sem erro |
| Nenhuma página em branco |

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

**Conferir no PDF:** título ERRATA centralizado e em maiúsculas; referência do trabalho; tabela com as quatro colunas; página sem número visível.

**Onde está no manual:** 5.2.4 (p. 38) e 2.5 (p. 6, títulos sem indicativo numérico).

| Item |
|---|
| Posição: logo após a folha de rosto |
| Título centralizado, maiúsculas, negrito |
| Tabela com Folha / Linha / Onde se lê / Leia-se |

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
| Posição no terço inferior |
| Alinhamento do meio da mancha para a direita |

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
| Título igual ao das seções primárias |
| Texto justificado, recuo 1,25 cm |

### 3.5 Epígrafe — `01-pre-textuais\01-07-epigrafe.typ`

```typst
#import "../tcc.typ": epigrafe

#epigrafe(
  [Nenhum instrumento ensina; o que ensina é o problema que ele obriga o aluno a resolver.],
  chave: "moura2024",
  pagina: "27",
)
```

Acrescente ao `referencias.bib` (é o mesmo arquivo do passo 5.1):

```bibtex
@book{moura2024,
  author    = {Moura, Lúcia Helena},
  title     = {O ofício de aprender},
  year      = {2024},
  publisher = {Editora Modelo},
  address   = {São Paulo}
}
```

**Conferir:** bloco do meio da mancha gráfica até a margem direita, na parte inferior da página; texto justificado; indicação da autoria entre parênteses, com ano e página, continuando a citação na coluna esquerda do bloco (na linha seguinte, quando não houver espaço), com ponto final depois do parêntese. A citação pode quebrar entre palavras; "p." e o número não se separam.

**Onde está no manual:** 2.6 (p. 6) para a posição e 5.2.8 (p. 41) para a citação e a autoria. A figura da p. 41 é um recorte, não uma página inteira: não use as posições absolutas dela para medir a mancha.

> **A epígrafe é uma citação.** O manual (5.2.8, p. 41) pede a indicação da autoria depois da citação e manda a referência completa para a lista de referências; o exemplo da p. 41 termina em "(Fragoso, 1996, p. 74)". Por isso, a partir da v010, a epígrafe recebe `chave:` e `pagina:` e monta o `#cite` internamente: a obra entra obrigatoriamente na lista de referências. A v011 ajustou o desenho do bloco (autoria na coluna esquerda, texto justificado), mantido na v012. O parâmetro `autor:` digitado à mão não é aceito — a compilação para com `error: panicked with: A epigrafe nao aceita mais o parametro autor:...`. A entrada tem de existir no `.bib` — sem ela a compilação para com `error: citation key ... is not present in the bibliography`. No passo 5.1 esse arquivo é substituído, então a entrada da epígrafe precisa continuar nele.

| Item |
|---|
| Posição no terço inferior |
| Autoria à direita, entre parênteses, com ano e página |
| Obra da epígrafe na lista de referências |

### 3.6 Resumo — `01-pre-textuais\01-08-resumo.typ`

```typst
#import "../tcc.typ": bloco-resumo

#bloco-resumo(
  [RESUMO],
  [
    Este trabalho apresenta o desenvolvimento de uma bancada didática de
    ensaios de tração com aquisição automática de dados, construída com
    componentes de baixo custo para o laboratório de mecânica de uma escola
    técnica. O objetivo foi verificar se um protótipo de custo reduzido
    produz resultados compatíveis com os de uma máquina universal de ensaios.
    A metodologia combinou pesquisa bibliográfica, levantamento de requisitos
    com professores e técnicos do laboratório e ensaios comparativos em cinco
    corpos de prova de aço ABNT 1020. A força foi medida por célula de carga
    calibrada com massas padrão, e o deslocamento foi estimado pela rotação do
    fuso trapezoidal. Os resultados indicaram erro máximo de 3,1% na força
    máxima e de 2,4% na força de escoamento, em relação à máquina universal.
    Conclui-se que o protótipo é adequado ao uso didático, com a ressalva de
    que a deformação deve ser medida diretamente em trabalhos futuros. O custo
    total dos componentes foi de R\$ 1.350,00, sem mão de obra.
  ],
  [Palavras-chave],
  "ensino técnico; ensaio de tração; aquisição de dados",
)
```

**Conferir:** título RESUMO centralizado; **um único parágrafo**, sem recuo de primeira linha; palavras-chave em negrito.

**Onde está no manual:** 5.2.9 (pp. 41-42) — de 150 a 500 palavras, parágrafo único, sem recuo, palavras-chave.

**Teste do limite:** conte as palavras do texto acima. Se quiser testar a regra do mínimo, apague uma frase e conte de novo.

| Item |
|---|
| Entre 150 e 500 palavras (conte) |
| Parágrafo único, sem recuo |
| "Palavras-chave:" em negrito |

### 3.7 Abstract — `01-pre-textuais\01-09-abstract.typ`

```typst
#import "../tcc.typ": bloco-resumo

#bloco-resumo(
  [ABSTRACT],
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
  secao: "5.2.10",
)
```

**Onde está no manual:** 5.2.10 (p. 42) — mesmas características do resumo.

| Item |
|---|
| Mesmo formato do resumo |
| Título ABSTRACT centralizado |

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
| Lista de ilustrações com travessão "Figura 1 – Título" |
| Lista de tabelas separada da de ilustrações |
| Abreviaturas em ordem alfabética |
| Símbolos na ordem do texto |

### 3.9 Sumário — não editar

O sumário é gerado automaticamente. Ele deve listar **apenas** os elementos textuais e pós-textuais: introdução, seções, considerações finais, referências, glossário, apêndice, anexo e índice. **Não** entram dedicatória, agradecimentos, epígrafe nem as listas.

**Onde está no manual:** 5.2.15 (pp. 44-45) e NBR 6027.

| Item |
|---|
| Pré-textuais fora do sumário |
| Pós-textuais dentro do sumário |
| Mesma grafia do texto (maiúsculas/negrito/itálico) |
| Títulos alinhados pelo indicativo mais extenso |

> O manual pede alinhamento pela "margem do indicativo mais extenso". O template usa uma coluna fixa de 5,5 em. Compare com um indicativo longo (o teste cria `4.1.1.1.1`) e registre se ficou alinhado.

### 3.10 Compilar e conferir a ordem

Execute `gerar-pdf.bat` na pasta do grupo, escolha a **v012** e abra o PDF. Confira a sequência das páginas:

capa → folha de rosto → errata → folha de aprovação → dedicatória → agradecimentos → epígrafe → resumo → abstract → lista de ilustrações → lista de tabelas → abreviaturas e siglas → símbolos → sumário → introdução.

**Onde está no manual:** figura 2 (p. 32), que traz a estrutura completa.

| Item |
|---|
| Ordem igual à figura 2 |
| Capa e folha de rosto sem número de página |
| Numeração visível a partir da introdução |
| Folha de aprovação dentro da margem inferior |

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
| Seção primária em nova página |
| Título maiúsculas + negrito, sem ponto final |
| Texto justificado, entrelinha 1,5 |
| Recuo 1,25 cm, inclusive no 1º parágrafo |
| Nota: fonte 10, espaço simples, filete |

### 4.3 Referencial teórico — `02-textuais\02-desenvolvimento\02-02-01-referencial-teorico.typ`

Este arquivo existe para testar **todos os níveis de título** e a **citação longa**.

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

Em estudo anterior sobre bancadas didáticas, Zanetti (2018 apud SOUZA,
2019, p. 50) relata que o custo dos transdutores é o principal entrave
para a difusão desses equipamentos em escolas técnicas.

O INMETRO (2022) orienta a calibração periódica dos instrumentos de
medição. No texto, a sigla aparece primeiro por extenso e depois só como
sigla, como o manual pede.
```

**Conferir no PDF:**

- `1 REFERENCIAL TEÓRICO` — maiúsculas e negrito;
- `1.1 Ensaio de tração` — negrito, primeira letra maiúscula;
- `1.1.1 Tensão e deformação` — negrito e itálico;
- `1.1.1.1 Unidades` — itálico;
- `1.1.1.1.1 Conversão de unidades` — sublinhado;
- a equação aparece centralizada ou destacada, sem número;
- a citação longa tem recuo de 4 cm, fonte 10, espaço simples e nenhuma aspa;
- a citação de citação usa "apud" no texto;
- todas as notas em fonte 10, numeradas em sequência até o fim do documento.

**Onde está no manual:** 2.4 e 2.4.1 (pp. 4-5) para os níveis e alíneas; 2.10 (p. 7) para equações e fórmulas; 3.1 a 3.4 (pp. 12-15) para citações; 3.5.1 (p. 16) para autor-data; 2.7 (pp. 6-7) para notas; 2.9 (p. 7) para siglas.

| Item |
|---|
| Nível 1: maiúsculas + negrito |
| Nível 2: negrito |
| Nível 3: negrito + itálico |
| Nível 4: itálico |
| Nível 5: sublinhado |
| Sem ponto/travessão após o indicativo |
| Equação destacada; numeração só se necessário |
| Citação longa: recuo 4 cm, fonte 10, simples, sem aspas |
| "apud" na ordem do manual |
| Notas: fonte 10, filete, alinhamento na 2ª linha |
| Sigla por extenso na 1ª menção |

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
| Legenda acima, fonte abaixo, ambas 10 |
| "'Fonte:' com elaborado/elaboração própria" |
| Quadro com moldura fechada |
| Tabela sem verticais nas laterais |
| Numeração independente (Figura/Quadro/Tabela/Código) |
| Elementos citados no texto antes de aparecer |
| Figura citada por rótulo (`@fig-bancada`), sem digitar "Figura 1" |
| Código inline em monoespaçada 10, na linha do texto |
| Código com legenda acima e fonte abaixo, ambas 10 |
| Código em monoespaçada 10, alinhado à esquerda, sem recuo |
| Realce de sintaxe colorido no bloco |
| Código 2 quebra entre páginas sem perder linhas |
| Código citado por rótulo (`@cod-...`), sem digitar "Código 1" |
| Códigos fora da lista de ilustrações |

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
| Ordem das entradas na lista de ilustrações |
| Figura 2 numerada corretamente |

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
| Aparece depois do desenvolvimento |
| Título numerado como seção primária |

### 4.7 Imagens

Crie `grupos\Teste-Manual\imagens\bancada.svg`:

```xml
<svg xmlns="http://www.w3.org/2000/svg" width="600" height="320" viewBox="0 0 600 320">
  <rect x="40" y="250" width="520" height="18" fill="#555"/>
  <rect x="80" y="90" width="18" height="160" fill="#777"/>
  <rect x="502" y="90" width="18" height="160" fill="#777"/>
  <rect x="80" y="90" width="440" height="16" fill="#777"/>
  <rect x="250" y="106" width="100" height="90" fill="#bbb" stroke="#333"/>
  <line x1="300" y1="196" x2="300" y2="250" stroke="#333" stroke-width="3"/>
  <text x="300" y="60" font-family="Arial" font-size="20" text-anchor="middle">Bancada didática</text>
  <text x="300" y="150" font-family="Arial" font-size="14" text-anchor="middle">corpo de prova</text>
</svg>
```

Crie `grupos\Teste-Manual\imagens\grafico.svg`:

```xml
<svg xmlns="http://www.w3.org/2000/svg" width="600" height="340" viewBox="0 0 600 340">
  <rect x="60" y="20" width="520" height="280" fill="none" stroke="#333"/>
  <rect x="120" y="140" width="60" height="160" fill="#4472c4"/>
  <rect x="200" y="130" width="60" height="170" fill="#ed7d31"/>
  <rect x="300" y="150" width="60" height="150" fill="#4472c4"/>
  <rect x="380" y="140" width="60" height="160" fill="#ed7d31"/>
  <text x="150" y="325" font-family="Arial" font-size="14" text-anchor="middle">CP 1</text>
  <text x="330" y="325" font-family="Arial" font-size="14" text-anchor="middle">CP 3</text>
  <text x="330" y="60" font-family="Arial" font-size="16" text-anchor="middle">Força máxima (kN)</text>
</svg>
```

**Conferir:** as duas imagens aparecem no PDF, sem distorção, e as legendas continuam em cima delas.

| Item |
|---|
| Figura 1 renderizada |
| Figura 2 renderizada |

### 4.8 Compilar e conferir o sumário do texto

Compile e confira: o sumário agora deve listar `1 INTRODUÇÃO`, `2 REFERENCIAL TEÓRICO` até o nível `2.2`, `3 MATERIAIS E MÉTODOS` até `3.3`, `4 RESULTADOS E DISCUSSÃO`, `5 CONSIDERAÇÕES FINAIS`.

**Onde está no manual:** 2.4 (pp. 4-5) e 5.2.15 (pp. 44-45) — a grafia do sumário é idêntica à do texto.

| Item |
|---|
| Sumário bate com os títulos do texto |
| Níveis 4 e 5 aparecem no sumário |
| Página indicada em cada entrada confere |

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

### 5.1 Referências — `referencias.bib`

Substitua o conteúdo por:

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

> **A entrada `moura2024` é a obra citada na epígrafe (3.5).** Ela aparece aqui porque este é o único `.bib` do grupo: se você apagar a entrada, a compilação para com `error: citation key ... is not present in the bibliography`. O mesmo vale para qualquer obra que você citar no texto.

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

**Conferir no PDF:** título REFERÊNCIAS centralizado e sem número; entradas alinhadas à esquerda, espaço simples, separadas por uma linha em branco; destaque em negrito no título (ou no autor, conforme o tipo); nenhuma referência numerada.

**Onde está no manual:** 5.4.1 (p. 47); capítulo 4 (pp. 21-30) para cada tipo — 4.1 livro (p. 21), 4.2 parte de livro (p. 22), 4.3 artigo (p. 23), 4.4 trabalhos acadêmicos (p. 23), 4.5 documento eletrônico (p. 24), 4.6 eventos (p. 25), 4.7 patentes (p. 26).

**Atenção:** o manual exige ordem alfabética. As entradas feitas com `#anais` e `#patente` são impressas **depois** da lista automática e não entram na ordenação. Registre o que observou; isso já é uma pendência conhecida (P-06).

> **Dissertação/tese (4.4):** pela decisão D-43, de 16/12/2026, a referência de dissertação/tese continua sendo gerada pelo CSL ABNT, e não pelo helper manual. A saída do CSL **diverge do exemplo 4.4 (p. 23)** em três pontos: falta o ano logo após o título; o travessão entre o tipo e o local sai sem espaços; e a ordem local/instituição fica invertida. Essa divergência é **conhecida e aceita** pelo professor, não é um defeito novo do teste. Registre na observação se a entrada `lima2021` apresentou essa forma; não marque "D" só por causa dela.

| Item |
|---|
| Ordem alfabética geral |
| Livro no formato do manual (4.1) |
| Capítulo (4.2) |
| Artigo (4.3) |
| Dissertação (4.4) |
| Site com "Disponível em"/"Acesso em" (4.5) |
| Anais pelo helper (4.6) |
| Patente pelo helper (4.7) |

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

**Conferir:** título GLOSSÁRIO centralizado; entradas sem recuo de parágrafo; ordem alfabética.

**Onde está no manual:** 5.4.2 (p. 47) e 2.5 (p. 6).

| Item |
|---|
| Sem recuo de primeira linha |
| Ordem alfabética |

### 5.4 Apêndice — `03-pos-textuais\03-03-apendice.typ`

```typst
#pagebreak()
#heading(level: 1, numbering: none)[APÊNDICE A — ROTEIRO DE ENSAIO]

Medir o diâmetro do corpo de prova em três posições, com paquímetro de
resolução 0,01 mm, e calcular a área inicial.

Fixar o corpo de prova nas garras e verificar o alinhamento.

Configurar a velocidade em 2 mm/min e a aquisição em 10 Hz.

Iniciar o ensaio e registrar a força até a ruptura.
```

**Conferir:** título "APÊNDICE A — ..." centralizado, sem indicativo numérico; aparece no sumário.

**Onde está no manual:** 5.4.3 (p. 47), 2.5 (p. 6) e figura 2 (p. 32).

| Item |
|---|
| Título com letra e travessão |
| Entra no sumário |
| Sem numeração de seção |

### 5.5 Anexo — `03-pos-textuais\03-04-anexo.typ`

```typst
#pagebreak()
#heading(level: 1, numbering: none)[ANEXO A — FICHA TÉCNICA DA CÉLULA DE CARGA]

Fabricante: Fabricante Modelo Indústria e Comércio.

Modelo: célula de carga tipo S, capacidade de 500 kgf.

Sensibilidade: 2,0 mV/V.

Fonte: Fabricante Modelo Indústria e Comércio (2026).
```

**Onde está no manual:** 5.4.4 (p. 48) — anexo é documento de outra autoria; o apêndice é do próprio autor. A fonte do documento deve aparecer.

| Item |
|---|
| Título "ANEXO A — ..." |
| Fonte indicada no fim |
| Distinção apêndice × anexo respeitada |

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

**Conferir:** título ÍNDICE centralizado; assuntos em ordem alfabética; número de página alinhado à direita.

**Onde está no manual:** 2.5 (p. 6) cita "índice(s)" entre os títulos sem indicativo; a figura 2 (p. 32) o coloca como último elemento pós-textuais opcional. **O sumário do manual não tem subseção 5.4.5 para o índice** — confira no texto da seção 5.4 (pp. 46-49) se há regra específica além da NBR 6034 e registre.

| Item |
|---|
| Ordem alfabética |
| Página alinhada à direita |
| Previsão do índice no manual localizada |

---

## Passo 6 — Mecanismo do `gerar-pdf.bat`

1. Na primeira compilação, o script pede a versão: digite `12` (ou `v012`).
2. Confira `grupos\Teste-Manual\template-usado.txt` → deve conter `v012`.
3. Confira `grupos\Teste-Manual\saida\historico.txt` → uma linha com data, nome do PDF, `template v012` e a versão do Typst.
4. Abra as propriedades do PDF no leitor → em palavras-chave deve constar `template-v012`.
5. Compile de novo e pressione **Enter** no menu: a versão deve continuar v012 e o PDF novo deve ser `v002`, **sem** apagar o `v001`.
6. Confira que `saida\.gerar-pdf.lock` não ficou para trás.

| Item |
|---|
| Menu pede a versão na 1ª compilação |
| `template-usado.txt` = v012 |
| `historico.txt` com a linha correta |
| Metadados do PDF com `template-v012` |
| 2ª compilação gera v002 e preserva v001 |
| Lock removido ao final |

---

## Passo 7 — Conferência global do PDF

Faça esta parte no PDF final (o de maior número), com o manual ao lado.

| # | O que conferir | O que se espera | Onde está no manual |
|---|---|---|---|
| 7.1 | Tamanho do papel | A4 (21 × 29,7 cm) | 2.1, p. 3 |
| 7.2 | Margens | superior e esquerda 3 cm; inferior e direita 2 cm | 2.2, p. 3 |
| 7.3 | Alinhamento | texto justificado | 2.2, p. 3 |
| 7.4 | Fonte do texto | Arial 12 | 2.1, p. 3 |
| 7.5 | Exceções em 10 | citações longas, notas, paginação, legendas e fontes de ilustrações/tabelas e código formatado | 2.1, p. 3 |
| 7.6 | Entrelinha | 1,5 no texto; simples nas exceções | 2.3, p. 4 |
| 7.7 | Recuo de parágrafo | 1,25 cm, inclusive no primeiro após o título | 2.3, p. 4 |
| 7.8 | Numeração progressiva | até o nível quinário, sem ponto após o indicativo | 2.4, pp. 4-5 |
| 7.9 | Seção primária | sempre em nova página | 2.4, p. 4 |
| 7.10 | Paginação | contagem desde a folha de rosto; número a partir do 1º elemento textual, no canto superior direito, a 2 cm da borda | 2.8, p. 7 |
| 7.11 | Notas de rodapé | fonte 10, espaço simples, filete de 5 cm, numeração sequencial | 2.7, pp. 6-7 |
| 7.12 | Ilustrações | identificação acima, fonte abaixo, fonte 10, margens da ilustração | 2.11, p. 8 |
| 7.13 | Tabelas | sem verticais nas laterais; sem dados em branco | 2.12, pp. 9-10 |
| 7.14 | Quadros | moldura fechada | 2.12, p. 10 |
| 7.15 | Ordem dos elementos | igual à figura 2 | 5.1, pp. 31-32 |
| 7.16 | Títulos sem indicativo | centralizados, mesma formatação das seções primárias | 2.5, p. 6 |
| 7.17 | Sumário | só textuais e pós-textuais; mesma grafia do texto | 5.2.15, pp. 44-45 |
| 7.18 | Folha de aprovação | linhas de assinatura de margem a margem, como na figura 6; nome e instituição centralizados sob a linha | 5.2.5, pp. 38-39 (figura 6) |
| 7.19 | Código formatado | monoespaçada 10 pt, legenda acima e fonte abaixo, alinhado à esquerda, realce colorido e quebra entre páginas sem perder linhas | sem seção específica; por analogia, 2.1 (p. 3) e 2.11 (p. 8); D-44 |

### Como medir margem e posição sem instrumento caro

1. Imprima uma página de texto (não a capa) em A4, **sem** "ajustar à página".
2. Meça com régua: distância da borda esquerda ao início do texto (3 cm) e da borda superior ao início do texto (3 cm); da última linha ao pé (2 cm) e do fim da linha à direita (2 cm).
3. Meça a distância da borda superior até o número da página (2 cm, segundo 2.8).

### Fontes embutidas

No leitor de PDF: **Arquivo → Propriedades → Fontes** (no Adobe Acrobat Reader). Devem aparecer `Arial`, `Arial-BoldMT` e variações — nunca `Libertinus Serif`. Se o seu leitor não mostrar, registre "não verificado" e siga.


---

## 8. O que fazer com o resultado

- **Se todos os itens ficarem C:** o modelo passou no seu teste manual. Ainda assim, registro no projeto continua sendo necessário: eu atualizo `docs/TESTES.md` com a data, o grupo usado e o seu veredito.
- **Se houver D:** anote o item, a página do PDF e o que o manual pede. Não corrija nada agora. A correção de formatação vira uma versão nova do template (`tcc-v013.typ`), conforme a política de versões.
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

---

## 10. Histórico deste documento

| Data | Alteração |
|---|---|
| 10/12/2026 | Criação, a pedido do professor, para o teste manual do modelo (D-32, v007) |
| 10/12/2026 | Resultados passam a ser anotados em `test/RESULTADO-TESTE-MANUAL-COMPLETO.csv`; tabelas do guia reduzidas à lista de itens |
| 10/12/2026 | Includes renomeados para `_include.typ` (D-33); caminhos e blocos de código atualizados |
| 17/12/2026 | Versão 2: atualizada para o template v012; teste de código formatado no Passo 4.4 (legenda, fonte, realce, 10 pt, quebra entre páginas e `@cod-...`); referências de dissertação/tese com a ressalva da D-43; Passo 6 e metadados em v012; CSV próprio (`-v002`), com resultados em branco |

---

## 11. Como este documento foi validado (leia antes de confiar)

Este guia foi testado **tecnicamente**, para garantir que o código funciona e que a compilação não para no meio. Isso **não** é validação de conformidade com o manual — essa parte é a sua.

| O que foi feito | Resultado | Data |
|---|---|---|
| Extração automática de todos os blocos de código do guia para uma cópia de `modelo/` | 24 arquivos escritos, sem bloco órfão | 10/12/2026 |
| Compilação com `ferramentas/typst.exe` (0.15.1) e `tcc-v007.typ` | Sucesso, sem avisos, 25 páginas | 10/12/2026 |
| Metadados do PDF | `template-v007` presente | 10/12/2026 |
| Conferência visual das páginas geradas | Sumário com níveis 1 a 5; quadro com moldura fechada; tabela sem verticais laterais; figuras com legenda em cima e fonte embaixo; listas de ilustrações e de tabelas na ordem do texto | 10/12/2026 |
| Revalidação depois da renomeação dos includes para `_include.typ` (D-33) | Sucesso, sem avisos, 25 páginas | 10/12/2026 |
| Recompilação do guia com `tcc-v008.typ` (linha de assinatura em toda a largura) | Sucesso, sem avisos, 25 páginas; `template-v008` nos metadados | 10/12/2026 |
| Recompilação do guia com `tcc-v009.typ` (figura referenciável, P-22) | Sucesso, sem avisos, 25 páginas; `template-v009` nos metadados; `@fig-bancada` impresso como "Figura 1" | 11/12/2026 |
| Extração automática do guia v002 para uma cópia de `modelo/` | 25 arquivos escritos (`referencias.bib` escrito duas vezes; prevalece o do passo 5.1); 2 blocos ignorados de propósito (o comando PowerShell do Passo 0 e o nome do grupo do Passo 1); nenhum bloco órfão | 17/12/2026 |
| Compilação do guia v002 com `ferramentas/typst.exe` (0.15.1) e `tcc-v012.typ` | Sucesso, sem avisos, 26 páginas, 249.529 bytes; `template-v012` nos metadados; Arial e DejaVuSansMono embutidas no PDF | 17/12/2026 |
| Conferência visual das páginas de código (Passo 4.4) | Código 1 e Código 2 com legenda numerada em cima, fonte embaixo, 10 pt, alinhados à esquerda e com realce colorido; o Código 2 quebrou entre as páginas impressas 17 e 18, sem repetir a legenda e com a fonte ao final; `@cod-leitura` e `@cod-registro` impressos como "Código 1" e "Código 2" | 17/12/2026 |
| Teste negativo do import faltante (`codigo` fora do `#import`) | Exit 1, sem PDF, `error: unknown variable: codigo` | 17/12/2026 |

**Evidência da validação v002:** `%TEMP%\opencode\guia-v002\out.pdf`, `log.txt` (vazio, sem avisos), `png\pag-18.png` e `pag-19.png`; teste negativo do import faltante em `%TEMP%\opencode\codigo-sem-import\` (exit 1, sem PDF, `error: unknown variable: codigo`). Áreas temporárias, fora do repositório; sem SHA-256 fixo porque o PDF do Typst não é reproduzível byte a byte.

**O que este teste não cobre:**

- medições de margem, fonte e entrelinha no PDF (Passo 7 é justamente isso);
- comparação com as figuras do manual;
- execução pelo `gerar-pdf.bat` em grupo real (o teste acima compilou direto pelo `typst.exe`, sem o BAT);
- máquina diferente desta.

**Rótulo de figura:** a partir da v009, `#figura(...)` devolve o próprio `figure`, então o rótulo `<fig-...>` funciona e o texto pode citar a figura com `@fig-...` (o guia faz isso no passo 4.4). Nas versões até a v008 a função devolvia `align(...)` e o rótulo falhava com `error: cannot reference align`.

**Rótulo de código:** na v012, `#codigo(...)` devolve um `block` quebrável, não um `figure`. Por isso o rótulo de código é o parâmetro `rotulo: "cod-..."` dentro da chamada, e não `<cod-...>` depois dela. A citação `@cod-...` imprime "Código N" e a legenda não se repete nas páginas de continuação. O código inline entre crases sai sem realce colorido; o realce vale para blocos que informam a linguagem.

