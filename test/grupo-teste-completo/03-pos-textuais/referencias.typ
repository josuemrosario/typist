#import "../tcc.typ": anais, patente, referencias

#referencias("referencias.bib")

// Referências que o gerador automático (CSL ABNT) não formata no padrão
// do manual (anais de evento e patente) entram manualmente, com os
// helpers do template. As duas entradas abaixo têm sobrenome iniciado
// por "Z", para ficarem na posição alfabética correta no fim da lista.

#v(0.75em)
#anais(
  [*ZANETTI, Rodrigo* et al.],
  [Bancada didática de baixo custo para ensaios de tração],
  [*Congresso Brasileiro de Ensino de Engenharia*, 12],
  [São Paulo],
  [set. 2024],
  url: [https://exemplo.org/anais/cbee2024],
  acesso: [15 set. 2026],
)

#v(0.75em)
#patente(
  [*ZORZI, Paulo Henrique* et al.],
  [Dispositivo de fixação de célula de carga para máquinas de ensaio],
  [Escola SENAI Cidade Modelo],
  [BR n. 10 2024 012345-6],
  [12 jun. 2024],
  procurador: [Marcos Vinícius Andrade],
  concessao: [30 set. 2026],
)
