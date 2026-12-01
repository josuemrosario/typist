// ÍNDICE — elemento opcional (manual, 5.4, último item dos elementos
// pós-textuais; elaborado conforme a ABNT NBR 6034). Relação de
// assuntos em ordem alfabética, com o número da página onde aparecem.
// Para ativar, remova o "//" do #include correspondente em main.typ.
//
// O Typst não gera índice automático. Neste documento de teste, cada
// assunto está marcado no texto com um rótulo (<idx-...>) e o número da
// página é lido do próprio PDF, com #locate. Assim, o índice continua
// correto depois de qualquer recompilação.
//
// Usa-se counter(page).at(...) e não locate(...).page(): o segundo
// devolve a página física do arquivo, que é 1 a mais que a numeração
// impressa, porque a contagem começa na folha de rosto (manual, 2.8).

#pagebreak()
#heading(level: 1, numbering: none)[ÍNDICE]

#let pag(rotulo) = context counter(page).at(locate(rotulo)).first()

#let entrada(termo, rotulo) = grid(
  columns: (1fr, auto),
  align: (left, right),
  row-gutter: 0.35em,
  termo,
  pag(rotulo),
)

#entrada([Aquisição de dados], <idx-aquisicao>)
#entrada([Calibração], <idx-calibracao>)
#entrada([Célula de carga], <idx-celula>)
#entrada([Corpo de prova], <idx-corpo>)
#entrada([Escoamento], <idx-escoamento>)
#entrada([Ensaio de tração], <idx-ensaio>)
