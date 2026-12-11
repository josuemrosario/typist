// INCLUDE DOS ELEMENTOS PRÉ-TEXTUAIS (manual, 5.2)
//
// Este arquivo lista, na ordem do manual, os arquivos desta pasta.
// A ordem das linhas define a ordem das páginas no PDF.
//
// Para USAR um elemento opcional, apague o "//" do início do #include.
// Para EXCLUIR um elemento, coloque "//" no início da linha.
//
// Os elementos obrigatórios (capa, folha de rosto, folha de aprovação,
// resumo, abstract e sumário) não devem ser excluídos.
//
// ATENÇÃO: os elementos opcionais já quebram a página por conta
// própria (ou pelo helper do template). Por isso NÃO coloque
// #pagebreak() antes deles: criaría uma página em branco.

#include "01-01-capa.typ"

// A contagem de páginas começa na folha de rosto (manual, 2.8).
#pagebreak()
#counter(page).update(1)

#include "01-02-folha-de-rosto.typ"

// Erraria (manual, 5.2.4), logo depois da folha de rosto:
// #include "01-03-errata.typ"

#pagebreak()
#include "01-04-folha-de-aprovacao.typ"

// Opcionais, nesta ordem (manual, 5.2.6 a 5.2.8):
// #include "01-05-dedicatoria.typ"
// #include "01-06-agradecimentos.typ"
// #include "01-07-epigrafe.typ"

#pagebreak()
#include "01-08-resumo.typ"
#pagebreak()
#include "01-09-abstract.typ"

// Opcionais, nesta ordem (manual, 5.2.11 a 5.2.14):
// #include "01-10-lista-de-ilustracoes.typ"
// #include "01-11-lista-de-tabelas.typ"
// #include "01-12-lista-de-abreviaturas-e-siglas.typ"
// #include "01-13-lista-de-simbolos.typ"

#pagebreak()
#include "01-14-sumario.typ"
