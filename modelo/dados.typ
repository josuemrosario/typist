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
  unidade: "ESCOLA SENAI CIDADE MODELO",
  curso: "CURSO TÉCNICO EM MECÂNICA",
  autores: (
             "NOME COMPLETO DO ALUNO 1",
             "NOME COMPLETO DO ALUNO 2"
  ),
  titulo: "TÍTULO DO TRABALHO",
  subtitulo: "Subtítulo do Trabalho",
  natureza: "Trabalho de Conclusão de Curso apresentado à Escola SENAI Nome da Unidade como requisito para a obtenção do título de Técnico em Nome do Curso.",
  orientador: "Prof. Nome do Orientador",
  coorientador: "Prof. Nome do Orientador coorientador",
  cidade: "SÃO PAULO",
  ano: "2026",
  data-aprovacao: "___/___/______",
  banca: (
    (nome: "Nome do examinador 1", titulo: "Titulação", instituicao: "Instituição"),
    (nome: "Nome do examinador 2", titulo: "Titulação", instituicao: "Instituição"),
    (nome: "Nome do examinador 3", titulo: "Titulação", instituicao: "Instituição"),
  ),
)
