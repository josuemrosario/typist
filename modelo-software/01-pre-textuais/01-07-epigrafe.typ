#import "../tcc.typ": epigrafe

// EPÍGRAFE - elemento sem título e sem indicativo numérico
// (manual, 2.6 e 5.2.8). É uma citação textual relacionada ao conteúdo
// do trabalho, seguida da indicação da autoria, com ano e página
// (manual, 5.2.8: "(Fragoso, 1996, p. 74)"). Fica na parte inferior da
// página, do meio da mancha gráfica até a margem direita.
//
// A epígrafe é uma citação e a obra precisa entrar na lista de
// referências: informe a chave da entrada em referencias.bib (chave:) e
// a página de onde a citação foi tirada (pagina:). O template monta o
// #cite; sem a entrada no .bib, a compilação acusa erro. Não use autor:
// digitado à mão: a v010 recusa esse parâmetro para não deixar a obra
// fora das referências. O "p. NN" é a página de onde a citação saiu.

#epigrafe(
  [Escreva aqui a citação que abre o trabalho. Edite este texto a partir do arquivo #box[01-pre-textuais\\01-07-epigrafe.typ]],
  chave: "exemplo2025",
  pagina: "NN",
)
