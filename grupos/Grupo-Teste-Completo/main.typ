// Ponto de entrada do TCC.
// A ordem dos includes define a ordem das páginas do PDF.
//
// O tcc.typ desta pasta é gerado pelo gerar-pdf.bat, a partir da
// versão escolhida em ferramentas/template. Não edite o arquivo
// gerado: ele é sobrescrito a cada compilação.
//
// Este grupo é um documento de validação: todos os elementos
// pré-textuais, textuais e pós-textuais previstos no manual estão
// ativos, na ordem das seções 5.2, 5.3 e 5.4.

#import "dados.typ": dados
#import "tcc.typ": *

#show: configurar.with(dados)

// ---------- Elementos pré-textuais ----------
#include "01-pre-textuais/capa.typ"

#pagebreak()
#counter(page).update(1)

#include "01-pre-textuais/folha-de-rosto.typ"
// Opcional: errata (manual, 5.2.4), logo depois da folha de rosto.
#include "01-pre-textuais/errata.typ"

#pagebreak()
#include "01-pre-textuais/folha-de-aprovacao.typ"
// Opcionais, nesta ordem (manual, 5.2.6 a 5.2.8):
#include "01-pre-textuais/dedicatoria.typ"
#include "01-pre-textuais/agradecimentos.typ"
#include "01-pre-textuais/epigrafe.typ"

#pagebreak()
#include "01-pre-textuais/resumo.typ"
#pagebreak()
#include "01-pre-textuais/abstract.typ"
// Opcionais, nesta ordem, depois dos resumos (manual, 5.2.11 a 5.2.14):
#include "01-pre-textuais/lista-de-ilustracoes.typ"
#include "01-pre-textuais/lista-de-tabelas.typ"
#include "01-pre-textuais/lista-de-abreviaturas-e-siglas.typ"
#include "01-pre-textuais/lista-de-simbolos.typ"

#pagebreak()
#include "01-pre-textuais/sumario.typ"

// ---------- Elementos textuais ----------
#pagebreak()

#include "02-textuais/introducao.typ"
#include "02-textuais/desenvolvimento.typ"
#include "02-textuais/conclusao.typ"

// ---------- Elementos pós-textuais ----------
#include "03-pos-textuais/referencias.typ"
// Opcionais, nesta ordem (manual, 5.4.2 a 5.4.4 e NBR 6034):
#include "03-pos-textuais/glossario.typ"
#include "03-pos-textuais/apendice.typ"
#include "03-pos-textuais/anexo.typ"
#include "03-pos-textuais/indice.typ"
