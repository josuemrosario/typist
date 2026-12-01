// ANEXO — elemento opcional, com documento de outra autoria, que
// fundamenta, comprova ou ilustra o trabalho (manual, 5.4.4). O título
// é "ANEXO", uma letra maiúscula consecutiva, um travessão e o título
// do anexo. No fim do anexo, cite a fonte, e inclua a referência
// completa em referencias.bib.
// Para ativar, remova o "//" do #include correspondente em main.typ.

#pagebreak()
#heading(level: 1, numbering: none)[ANEXO A – FICHA TÉCNICA DA CÉLULA DE CARGA]

#table(
  columns: (1fr, 1fr),
  align: (left, left),
  [Modelo], [S-500],
  [Capacidade nominal], [500 kgf],
  [Sensibilidade], [2,0 mV/V],
  [Erro combinado], [±0,05% do fundo de escala],
  [Temperatura de operação], [−10 °C a 65 °C],
  [Proteção], [IP66],
)

#v(0.5em)
#block[
  #set par(first-line-indent: 0pt)
  Fonte: #cite(<fabricante2026>, form: "prose").
]
