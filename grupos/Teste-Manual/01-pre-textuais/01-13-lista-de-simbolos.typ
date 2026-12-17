#import "../tcc.typ": titulo-sem-numero

// LISTA DE SÍMBOLOS — elemento opcional (manual, 5.2.14). Relação dos
// símbolos usados no trabalho, com o significado, na ordem em que
// aparecem no texto. Exemplo:
//
//   % — porcentagem
//   °C — grau Celsius
//
// Para ativar, remova o "//" do #include correspondente em _include.typ.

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
