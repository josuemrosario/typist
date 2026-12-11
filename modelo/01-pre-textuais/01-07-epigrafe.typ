#import "../tcc.typ": epigrafe

// EPÍGRAFE - elemento sem título e sem indicativo numérico
// (manual, 2.6 e 5.2.8). É uma citação textual relacionada ao conteúdo
// do trabalho, seguida da indicação da autoria, com ano e página
// (manual, 5.2.8: "(Fragoso, 1996, p. 74)"). Fica na parte inferior da
// página, do meio da mancha gráfica até a margem direita.
//
// Como a epígrafe é uma citação, a obra precisa estar em referencias.bib
// e é citada com #cite: é isso que faz a referência completa aparecer na
// lista de referências. Sem a entrada no .bib, a compilação acusa erro.
// O "p. NN" é a página de onde a citação foi tirada.

#epigrafe(
  [Escreva aqui a citação que abre o trabalho. Edite este texto a partir do arquivo #box[01-pre-textuais\\01-07-epigrafe.typ]],
  autor: [#cite(<exemplo2025>, supplement: [p. NN])],
)
