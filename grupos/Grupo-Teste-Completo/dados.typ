// Dados de identificação do trabalho.
// O professor e os alunos editam apenas os textos entre aspas.
// Para mais de um autor, separe por vírgula, mantendo as aspas e
// colocando os nomes em ordem alfabética (manual, 5.2.1):
//   autores: ("ANA SILVA", "BRUNO SOUZA"),
//
// Unidades da capital: use o nome institucional indicado pelo manual
// (CENTRO UNIVERSITÁRIO SENAI SÃO PAULO – UniSENAI – SP / Campus).
// Demais unidades: use o nome da escola ou faculdade.

#let dados = (
  instituicao: "SERVIÇO NACIONAL DE APRENDIZAGEM INDUSTRIAL — SENAI-SP",
  unidade: "ESCOLA SENAI CIDADE MODELO",
  curso: "CURSO TÉCNICO EM MECÂNICA",
  autores: (
    "ANA BEATRIZ LIMA",
    "CARLOS EDUARDO SOUZA",
    "MARIANA ALVES PEREIRA",
  ),
  titulo: "BANCADA DIDÁTICA DE ENSAIOS DE TRAÇÃO COM AQUISIÇÃO AUTOMÁTICA DE DADOS",
  subtitulo: "protótipo de baixo custo para o laboratório de mecânica",
  natureza: "Trabalho de Conclusão de Curso apresentado à Escola SENAI Cidade Modelo como requisito para a obtenção do título de Técnico em Mecânica.",
  orientador: "Prof. Dr. João Ferreira da Silva",
  coorientador: "Profa. Ma. Helena Castro Nunes",
  cidade: "SÃO PAULO",
  ano: "2026",
  data-aprovacao: "12/12/2026",
  banca: (
    (nome: "João Ferreira da Silva", titulo: "Prof. Dr.", instituicao: "Escola SENAI Cidade Modelo"),
    (nome: "Helena Castro Nunes", titulo: "Profa. Ma.", instituicao: "Escola SENAI Cidade Modelo"),
    (nome: "Ricardo Almeida Prado", titulo: "Prof. Esp.", instituicao: "Escola SENAI Cidade Modelo"),
  ),
)
