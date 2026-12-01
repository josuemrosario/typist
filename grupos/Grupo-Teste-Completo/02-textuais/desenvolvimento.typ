#import "../tcc.typ": citacao-longa, figura, nota, tabela

= Referencial teórico

== Ensaio de tração

O ensaio de tração<idx-ensaio> consiste em submeter um corpo de prova a
um esforço axial crescente, aplicado por uma máquina de ensaios, até a
ruptura. Durante o ensaio, registra-se a força aplicada e o deslocamento
correspondente, o que permite construir a curva força-deslocamento e,
a partir dela, a curva tensão-deformação @callister2020.

O comportamento do material costuma ser dividido em dois regimes. No
regime elástico, a deformação é reversível e proporcional à tensão, e o
material retorna à forma original quando o esforço cessa. No regime
plástico, a deformação passa a ser permanente, e o material sofre
encruamento até atingir a resistência máxima e, por fim, a ruptura
@hibbeler2019.

=== Tensão e deformação

A tensão normal<idx-tensao> é calculada pela razão entre a força
aplicada e a área inicial da seção transversal do corpo de prova:

$ sigma = F / A_0 $

em que $F$ é a força aplicada, em newtons, e $A_0$ é a área inicial da
seção transversal, em milímetros quadrados. A deformação específica é
obtida pela variação de comprimento em relação ao comprimento inicial
da região útil:

$ epsilon = (L - L_0) / L_0 $

em que $L$ é o comprimento instantâneo e $L_0$ é o comprimento inicial.
O escoamento<idx-escoamento> corresponde ao ponto em que a deformação
deixa de ser proporcional à tensão; em aços de baixo carbono, ele se
manifesta de forma nítida, o que facilita a leitura no gráfico.

== Aquisição automática de dados

Os sistemas de aquisição automática<idx-aquisicao> convertem sinais
analógicos, como a variação de resistência de uma célula de
carga<idx-celula>, em valores digitais que podem ser armazenados e
tratados por software. A qualidade do registro depende da resolução do
conversor analógico-digital, da taxa de amostragem e da calibração do
transdutor @lima2021.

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
para a difusão desses equipamentos em escolas técnicas. O mesmo autor
recomenda o uso de células de carga de baixa capacidade, associadas a
amplificadores de instrumentação de ganho ajustável.

= Materiais e métodos

== Requisitos do projeto

Os requisitos foram levantados em duas reuniões com os professores do
curso e com o técnico responsável pelo laboratório, em agosto de 2026.
O @quadro-requisitos resume o resultado.

#tabela(
  table(
    columns: (auto, 1fr, auto),
    align: (center, left, center),
    [Código], [Requisito], [Prioridade],
    [R1], [Realizar ensaios de tração em corpos de prova de até 20 mm de diâmetro], [Essencial],
    [R2], [Registrar força e deslocamento de forma automática], [Essencial],
    [R3], [Custo total inferior a R\$ 3.000,00], [Desejável],
    [R4], [Operar em bancada de laboratório, com alimentação de 220 V], [Essencial],
    [R5], [Exportar os dados para planilha eletrônica], [Desejável],
  ),
  [Requisitos levantados para a bancada didática],
  fonte: [Elaborado pelos autores, 2026.],
  tipo: [Quadro],
) <quadro-requisitos>

== Construção da bancada

A estrutura foi montada com perfis de alumínio de 40 mm por 40 mm,
fixados por cantoneiras, o que permite desmontar o conjunto para
transporte e manutenção. O esforço é aplicado por um fuso trapezoidal
acionado por motor de passo, e a força é medida por uma célula de carga
do tipo S, instalada entre a travessa superior e a garra fixa. A Figura 1 mostra a configuração
adotada.

#figura(
  "imagens/bancada.svg",
  [Bancada didática de ensaios de tração],
  fonte: [Elaborada pelos autores, 2026.],
)

Os componentes eletrônicos e os custos estão reunidos no
@quadro-componentes. Os valores foram cotados em setembro de 2026 e não
incluem a mão de obra, executada pelos próprios alunos.

#tabela(
  table(
    columns: (1fr, 1fr, auto, auto),
    align: (left, left, center, right),
    [Componente], [Especificação], [Quantidade], [Custo (R\$)],
    [Perfis de alumínio], [40 mm × 40 mm], [4 m], [420,00],
    [Fuso trapezoidal], [16 mm × 4 mm], [1], [180,00],
    [Motor de passo], [NEMA 23, 3 N·m], [1], [310,00],
    [Célula de carga], [500 kgf, tipo S], [1], [250,00],
    [Controlador], [placa com conversor de 16 bits], [1], [190,00],
    [Total], [—], [—], [1.350,00],
  ),
  [Componentes e custo da bancada],
  fonte: [Elaborado pelos autores, 2026.],
  tipo: [Quadro],
) <quadro-componentes>

=== Componentes eletrônicos

O controlador lê a célula de carga por um amplificador de instrumentação
e converte o sinal com um conversor analógico-digital de 16 bits. Com
ganho de 128 e tensão de referência de 2,5 V, a resolução teórica é de
aproximadamente 0,3 N, valor adequado à faixa de força do protótipo.

==== Calibração da célula de carga

A calibração<idx-calibracao> foi feita com massas padrão de 5 kg, 10 kg
e 20 kg, em três ciclos de carga e descarga. Ajustou-se uma reta de
regressão entre a leitura do conversor e a força aplicada, com
coeficiente de determinação de 0,9998. O procedimento seguiu, com
adaptações, a orientação para instrumentos de pesagem @inmetro2022.

===== Ajuste do ganho do amplificador

O ganho foi ajustado para que a força máxima prevista, de 50 kN,
correspondesse a 90% do fundo de escala do conversor. Essa margem evita
a saturação do sinal em ensaios com corpos de prova de maior resistência
e preserva a resolução na faixa de interesse didático.

== Procedimento de ensaio

Os ensaios seguiram procedimento adaptado da ASTM E8 @astm2022. Cada
corpo de prova<idx-corpo> foi medido com paquímetro digital, com
resolução de 0,01 mm, e a área inicial foi calculada a partir de três
medições de diâmetro. A velocidade de ensaio foi fixada em 2 mm/min, e a
aquisição de dados operou a 10 Hz. Foram ensaiados cinco corpos de prova
de aço ABNT 1020, com três repetições cada, e o mesmo conjunto foi
ensaiado na máquina universal para comparação.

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
