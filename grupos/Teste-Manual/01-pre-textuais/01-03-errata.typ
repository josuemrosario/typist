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
  [LIMA, Ana Beatriz. Bancada didática de ensaios de tração: protótipo de baixo custo. 2026. Trabalho de Conclusão de Curso (Técnico em Mecânica) – Escola SENAI Cidade Modelo, São Paulo, 2026.],
  table(
    columns: (auto, auto, 1fr, 1fr),
    [Folha], [Linha], [Onde se lê], [Leia-se],
    [20], [7], [500 kgf], [500 N],
    [21], [12], [2,3%], [2,30%],
  ),
)
