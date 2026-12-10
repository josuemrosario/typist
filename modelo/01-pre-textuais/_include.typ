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

#include "capa.typ"

// A contagem de páginas começa na folha de rosto (manual, 2.8).
#pagebreak()
#counter(page).update(1)

#include "folha-de-rosto.typ"

// Erraria (manual, 5.2.4), logo depois da folha de rosto:
// #include "errata.typ"

#pagebreak()
#include "folha-de-aprovacao.typ"

// Opcionais, nesta ordem (manual, 5.2.6 a 5.2.8):
// #include "dedicatoria.typ"
// #include "agradecimentos.typ"
// #include "epigrafe.typ"

#pagebreak()
#include "resumo.typ"
#pagebreak()
#include "abstract.typ"

// Opcionais, nesta ordem (manual, 5.2.11 a 5.2.14):
// #include "lista-de-ilustracoes.typ"
// #include "lista-de-tabelas.typ"
// #include "lista-de-abreviaturas-e-siglas.typ"
// #include "lista-de-simbolos.typ"

#pagebreak()
#include "sumario.typ"
