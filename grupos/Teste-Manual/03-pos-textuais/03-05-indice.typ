// ÍNDICE — elemento opcional (manual, 5.4, último item dos elementos
// pós-textuais; elaborado conforme a ABNT NBR 6034). Relação de
// assuntos em ordem alfabética, com o número da página onde aparecem.
// Para ativar, remova o "//" do #include correspondente em _include.typ.
//
// O título é um heading sem numeração para aparecer no sumário, como o
// manual pede para os elementos pós-textuais; a formatação vem do
// template.
//
// O Typst não gera índice automático: monte a lista manualmente, um
// assunto por linha, com o número da página alinhado à direita.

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
