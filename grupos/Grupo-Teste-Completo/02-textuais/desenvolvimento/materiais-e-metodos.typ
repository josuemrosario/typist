#import "../../tcc.typ": citacao-longa, figura, nota, tabela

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
