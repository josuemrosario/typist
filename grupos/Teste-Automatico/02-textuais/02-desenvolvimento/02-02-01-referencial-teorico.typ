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
