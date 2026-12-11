// Dados de identificação do trabalho.
// O professor e os alunos editam apenas os textos entre aspas.
// Para mais de um autor, use uma linha por autor, mantendo as aspas e
// colocando os nomes em ordem alfabética (manual, 5.2.1).
// Com um autor só, basta um nome entre aspas: autores: ("ANA SILVA").
// O template aceita as duas formas.
// Sem subtítulo ou sem coorientador, troque o texto entre aspas por none.
//
// Unidades da capital: use o nome institucional indicado pelo manual
// (CENTRO UNIVERSITÁRIO SENAI SÃO PAULO — UniSENAI — SP / Campus).
// Demais unidades: use o nome da escola ou faculdade.

#let dados = (
  instituicao: "SERVIÇO NACIONAL DE APRENDIZAGEM INDUSTRIAL — SENAI-SP",
  unidade: "ESCOLA SENAI PROF. DR. EURYCLIDES DE JESUS ZERBINI",
  curso: "DESENVOLVIMENTO DE SISTEMAS",
  autores: (
              "ANGELA MARIA DUARTE",
              "JOSÉ DA SILVA",
              "ADRIELLY LIMA PRADO",
              "JOSENILDO CAMARGO CORREA",
  ),
  titulo: "SISTEMA DE CONTROLE DE BIBLIOTECA:",
  subtitulo: "Inteligência em Gerenciamento de Livros",
  natureza: "Trabalho de Conclusão de Curso apresentado à Escola SENAI Nome da Unidade como requisito para a obtenção do título de Técnico em Nome do Curso.",
  orientador: "Profa. Doutora Carla Torres de lima",
  coorientador: "Prof. Doutor Nélio Silva Lima de Prado",
  cidade: "SÃO PAULO",
  ano: "2026",
  data-aprovacao: "11/12/2026",
  banca: (
    (nome: "Joao Torres", titulo: "Prof.", instituicao: "Senai Zerbini"),
    (nome: "Andreia Lima Torres", titulo: "Profa. Doutora", instituicao: "Senai Jundiai"),
    (nome: "Carlos de Lima prado", titulo: "Prof. Doutor", instituicao: "Senai Sede"),
  ),
)
