#import "../tcc.typ": errata

// ERRATA — elemento condicionado à necessidade (manual, 5.2.4).
// Entra logo depois da folha de rosto e só é usado quando o trabalho
// já impresso precisa de correção. Para ativar, remova o "//" do
// #include correspondente em main.typ.
//
// Preencha a referência completa do trabalho e a tabela de correções,
// com as colunas Folha, Linha, Onde se lê e Leia-se. Exemplo de
// referência:
//
//   SILVA, Antonia da. Administração da produção. São Paulo: Artller, 2010.
//
// A formatação (título centralizado, tabela com travessão) vem do
// template, via #errata.

// A folha de rosto ocupa a página inteira, então a errata já começa em
// página nova; por isso este arquivo não repete o #pagebreak().

#errata(
  [LIMA, Ana Beatriz; SOUZA, Carlos Eduardo; PEREIRA, Mariana Alves. *Bancada didática de ensaios de tração com aquisição automática de dados*. São Paulo: Escola SENAI Cidade Modelo, 2026.],
  table(
    columns: (auto, auto, 1fr, 1fr),
    [Folha], [Linha], [Onde se lê], [Leia-se],
    [24], [12], [célula de carga de 300 kgf], [célula de carga de 500 kgf],
    [31], [4], [erro de 3,4%], [erro de 2,4%],
    [35], [9], [ABNT 1010], [ABNT 1020],
  ),
)
