#import "../tcc.typ": errata

// ERRATA — elemento condicionado à necessidade (manual, 5.2.4).
// Entra logo depois da folha de rosto e só é usado quando o trabalho
// já impresso precisa de correção. Para ativar, remova o "//" do
// #include correspondente em _include.typ.
//
// Preencha a referência completa do trabalho e a tabela de correções,
// com as colunas Folha, Linha, Onde se lê e Leia-se. Exemplo de
// referência:
//
//   SILVA, Antonia da. Administração da produção. São Paulo: Artller, 2010.
//
// A formatação (título centralizado, tabela com travessão) vem do
// template, via #errata.
//
// A folha de rosto ocupa a página inteira e o próprio #errata() já
// quebra a página; por isso este arquivo NÃO repete o #pagebreak().

#errata(
  [SILVA, Antonia da. Administração da produção. São Paulo: Artller, 2010.],
  table(
    columns: (auto, auto, 1fr, 1fr),
    [Folha], [Linha], [Onde se lê], [Leia-se],
    [12], [3], [produção], [produção industrial],
  ),
)

Edite este texto a partir do arquivo #box[01-pre-textuais\\01-03-errata.typ]
