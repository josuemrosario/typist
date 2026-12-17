#import "../tcc.typ": referencias, anais, patente

#referencias("referencias.bib")

// Referências que o gerador automático (CSL ABNT) não formata no padrão
// do manual (anais de evento e patente) podem ser inseridas manualmente,
// com os helpers do template, na posição alfabética correta:
// #anais(
//   [*CID, Rodrigo*],
//   [Título do trabalho apresentado],
//   [*AUTOR DO ANAIS* et al. Título dos anais],
//   [Cidade],
//   [dia mês. ano],
//   url: [https://...],
//   acesso: [dia mês. ano],
// )
// #patente(
//   [*SOBRENOME, Nome* et al.],
//   [Título da patente],
//   [Depositante],
//   [BR n. XXX],
//   [dia mês. ano],
//   procurador: [Nome do procurador],
//   concessao: [dia mês. ano],
// )
// Edite este texto a partir do arquivo referencias.bib

#anais(
  [*CID, Rodrigo*],
  [Bancadas didáticas no ensino técnico],
  [*ASSOCIAÇÃO BRASILEIRA DE ENSINO DE ENGENHARIA* et al. Anais do Congresso Brasileiro de Ensino de Engenharia],
  [Brasília],
  [10 out. 2023],
)

#patente(
  [*SILVA, João* et al.],
  [Sistema de aquisição de dados para ensaios de tração],
  [Escola SENAI Cidade Modelo],
  [BR n. 10 2026 000123-4],
  [12 jan. 2026],
)
