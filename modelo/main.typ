// Ponto de entrada do TCC.
//
// Este arquivo apenas encadeia os três include.typ das partes do
// trabalho. A ordem dos includes define a ordem das partes no PDF:
//
//   01-pre-textuais/include.typ    capa, folha de rosto, resumo...
//   02-textuais/include.typ        introdução, desenvolvimento, conclusão
//   03-pos-textuais/include.typ    referências e opcionais
//
// Para incluir ou excluir um arquivo, NÃO edite este arquivo: abra o
// include.typ da pasta correspondente e apague (ou acrescente) o "//"
// do #include daquele arquivo.
//
// O tcc.typ desta pasta é gerado pelo gerar-pdf.bat, a partir da
// versão escolhida em ferramentas/template. Não edite o arquivo
// gerado: ele é sobrescrito a cada compilação.

#import "dados.typ": dados
#import "tcc.typ": *

#show: configurar.with(dados)

// ---------- Elementos pré-textuais ----------
#include "01-pre-textuais/include.typ"

// ---------- Elementos textuais ----------
#include "02-textuais/include.typ"

// ---------- Elementos pós-textuais ----------
#include "03-pos-textuais/include.typ"
