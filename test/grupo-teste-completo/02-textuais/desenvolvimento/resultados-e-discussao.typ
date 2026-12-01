#import "../../tcc.typ": citacao-longa, figura, nota, tabela

= Resultados e discussão

== Comparação com a máquina universal

A @tab-forcas apresenta as forças de escoamento e máxima obtidas na
bancada e na máquina universal, para os cinco corpos de prova.

#tabela(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (center, center, center, center, center),
    stroke: (x, y) => (
      left: none,
      right: none,
      top: if y == 0 { 1pt } else if y == 1 { 0.5pt } else { 0pt },
      bottom: 0pt,
    ),
    table.header(
      [Corpo de prova],
      [Escoamento — bancada (kN)],
      [Escoamento — universal (kN)],
      [Força máxima — bancada (kN)],
      [Força máxima — universal (kN)],
    ),
    [1], [8,9], [8,7], [9,8], [9,6],
    [2], [9,1], [9,0], [10,1], [9,9],
    [3], [8,8], [8,6], [9,7], [9,4],
    [4], [9,0], [8,8], [9,9], [9,7],
    [5], [8,7], [8,5], [9,6], [9,3],
    table.hline(stroke: 1pt),
  ),
  [Forças de escoamento e máxima obtidas na bancada e na máquina universal],
  fonte: [Elaborada pelos autores, 2026.],
) <tab-forcas>

Os erros relativos, calculados em relação à máquina universal, estão na
@tab-erros. O maior erro ocorreu na força máxima do corpo de prova 3, de
3,1%, e o menor, na força de escoamento do corpo de prova 2, de 1,1%.

#tabela(
  table(
    columns: (auto, auto, auto),
    align: (center, center, center),
    stroke: (x, y) => (
      left: none,
      right: none,
      top: if y == 0 { 1pt } else if y == 1 { 0.5pt } else { 0pt },
      bottom: 0pt,
    ),
    table.header(
      [Corpo de prova],
      [Erro no escoamento (%)],
      [Erro na força máxima (%)],
    ),
    [1], [2,3], [2,1],
    [2], [1,1], [2,0],
    [3], [2,3], [3,1],
    [4], [2,3], [2,1],
    [5], [2,4], [3,1],
    table.hline(stroke: 1pt),
  ),
  [Erro relativo da bancada em relação à máquina universal],
  fonte: [Elaborada pelos autores, 2026.],
) <tab-erros>

== Curva força-deslocamento

A Figura 2 compara a força máxima obtida nos dois equipamentos. A
diferença entre as barras é pequena e compatível com a incerteza da
célula de carga do protótipo.

#figura(
  "imagens/grafico.svg",
  [Força máxima por corpo de prova: bancada e máquina universal],
  fonte: [Elaborada pelos autores, 2026.],
)

== Limitações do protótipo

O protótipo não mede a deformação diretamente, mas estima o
deslocamento a partir da rotação do fuso, o que introduz erro na região
plástica. Além disso, a amostra de cinco corpos de prova é pequena para
generalizações, e a calibração foi feita apenas com massas padrão, sem
comparação com padrão de força rastreado.
