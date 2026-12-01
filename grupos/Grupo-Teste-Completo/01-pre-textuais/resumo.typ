#import "../tcc.typ": bloco-resumo

// RESUMO — elemento obrigatório (manual, 5.2.9; NBR 6028).
// Parágrafo único, de 150 a 500 palavras, com objetivo, método,
// resultados e conclusão, além da categoria do trabalho (aqui,
// desenvolvimento de protótipo). Sem citações, fórmulas ou símbolos,
// com verbo na voz ativa e na terceira pessoa do singular (5.2.9,
// item g). As palavras-chave vêm logo abaixo, em letras minúsculas
// (exceto nomes próprios), separadas por ponto e vírgula e terminadas
// por ponto.
//
// O template conta as palavras e interrompe a compilação, com uma
// mensagem, quando o texto passa de 500 palavras. O mínimo de 150
// não é verificado automaticamente.

#bloco-resumo(
  [RESUMO],
  [
    Este trabalho descreve o desenvolvimento de um protótipo de bancada
    didática para ensaios de tração, destinada ao laboratório de mecânica
    de uma escola de ensino médio técnico. A pesquisa caracteriza-se como
    desenvolvimento de protótipo e adota pesquisa bibliográfica,
    levantamento de requisitos com professores do curso e ensaios
    comparativos com a máquina universal de ensaios da escola. A equipe
    constrói o protótipo com perfis de alumínio, fuso trapezoidal, motor
    de passo, célula de carga de 500 kgf e controlador com conversor
    analógico-digital, que registra força e deslocamento em planilha
    eletrônica. A equipe ensaia cinco corpos de prova de aço ABNT 1020,
    com três repetições cada. Os resultados indicam erro máximo de 2,4%
    na força de escoamento e de 3,1% na força máxima em relação à máquina
    universal, valores compatíveis com o uso didático. A aquisição
    automática reduz o tempo de registro dos dados e permite traçar a
    curva força-deslocamento durante o ensaio. O trabalho conclui que o
    protótipo é viável para o laboratório de mecânica, com custo inferior
    ao de uma máquina universal comercial.
  ],
  [Palavras-chave],
  "ensino técnico; ensaio de tração; aquisição de dados; protótipo",
)
