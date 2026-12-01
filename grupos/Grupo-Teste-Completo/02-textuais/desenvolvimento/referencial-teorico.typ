#import "../../tcc.typ": citacao-longa, figura, nota, tabela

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
