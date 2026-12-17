#import "../tcc.typ": bloco-resumo

// Escreva o resumo em um único parágrafo, de 150 a 500 palavras
// (manual, 5.2.9). Informe objetivo, método, resultados e conclusão.
// Informe também a categoria do trabalho (projeto, estudo de caso etc.).
//
// O template conta as palavras e interrompe a compilação, com uma
// mensagem, quando o texto passa de 500 palavras. O mínimo de 150
// não é verificado automaticamente.

#bloco-resumo(
  [RESUMO],
  [
        Este trabalho apresenta o desenvolvimento de uma bancada didática de
    ensaios de tração com aquisição automática de dados, construída com
    componentes de baixo custo para o laboratório de mecânica de uma escola
    técnica. O objetivo foi verificar se um protótipo de custo reduzido
    produz resultados compatíveis com os de uma máquina universal de ensaios.
    A metodologia combinou pesquisa bibliográfica, levantamento de requisitos
    com professores e técnicos do laboratório e ensaios comparativos em cinco
    corpos de prova de aço ABNT 1020. A força foi medida por célula de carga
    calibrada com massas padrão, e o deslocamento foi estimado pela rotação do
    fuso trapezoidal. Os resultados indicaram erro máximo de 3,1% na força
    máxima e de 2,4% na força de escoamento, em relação à máquina universal.
    Conclui-se que o protótipo é adequado ao uso didático, com a ressalva de
    que a deformação deve ser medida diretamente em trabalhos futuros. O custo
    total dos componentes foi de R\$ 1.350,00, sem mão de obra.

  ],
  [Palavras-chave],
  "ensino técnico; ensaio de tração; aquisição de dados",
)