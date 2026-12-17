// INCLUDE DOS ELEMENTOS PRÉ-TEXTUAIS (manual, 5.2)

#include "01-01-capa.typ"

// A contagem de páginas começa na folha de rosto (manual, 2.8).
#pagebreak()
#counter(page).update(1)

#include "01-02-folha-de-rosto.typ"

#include "01-03-errata.typ"

#pagebreak()
#include "01-04-folha-de-aprovacao.typ"

#include "01-05-dedicatoria.typ"
#include "01-06-agradecimentos.typ"
#include "01-07-epigrafe.typ"

#pagebreak()
#include "01-08-resumo.typ"
#pagebreak()
#include "01-09-abstract.typ"

#include "01-10-lista-de-ilustracoes.typ"
#include "01-11-lista-de-tabelas.typ"
#include "01-12-lista-de-abreviaturas-e-siglas.typ"
#include "01-13-lista-de-simbolos.typ"

#pagebreak()
#include "01-14-sumario.typ"
