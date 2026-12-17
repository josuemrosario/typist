#import "../tcc.typ": titulo-sem-numero

// LISTA DE ABREVIATURAS E SIGLAS — elemento opcional (manual, 5.2.13).
// Relação em ordem alfabética, com a sigla, um travessão e o
// significado, uma entrada por linha. Exemplo:
//
//   ABNT — Associação Brasileira de Normas Técnicas
//   TCC — Trabalho de Conclusão de Curso
//
// Para ativar, remova o "//" do #include correspondente em _include.typ.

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
