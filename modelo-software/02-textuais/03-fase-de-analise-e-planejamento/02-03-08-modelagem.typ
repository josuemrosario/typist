#import "../../tcc.typ": figura, tabela

== Modelagem

Apresente os modelos que representam o sistema: casos de uso, classes e banco de dados.

=== Diagrama de Casos de Uso

Descreva os atores e os casos de uso do sistema e insira o diagrama:

#figure(
  rect(width: 100%, height: 4cm, stroke: 0.5pt, fill: luma(245))[
    #align(center + horizon)[Substitua este quadro pelo diagrama de casos de uso]
  ],
  caption: [Diagrama de casos de uso],
) <fig-casos-de-uso>

=== Diagrama de Classes

Apresente as classes do sistema, seus atributos, métodos e relacionamentos:

#figure(
  rect(width: 100%, height: 4cm, stroke: 0.5pt, fill: luma(245))[
    #align(center + horizon)[Substitua este quadro pelo diagrama de classes]
  ],
  caption: [Diagrama de classes],
) <fig-classes>

=== Diagrama Entidade Relacionamento

Apresente as entidades, os atributos e os relacionamentos do banco de dados:

#figure(
  rect(width: 100%, height: 4cm, stroke: 0.5pt, fill: luma(245))[
    #align(center + horizon)[Substitua este quadro pelo diagrama entidade relacionamento]
  ],
  caption: [Diagrama entidade relacionamento],
) <fig-der>

=== Modelo Lógico

Apresente o modelo lógico do banco de dados, com as tabelas, as chaves primárias e estrangeiras e os relacionamentos.

=== Dicionário de Dados

Descreva cada campo das tabelas em uma tabela com nome, tipo, tamanho, restrição e descrição:

#tabela(
  table(
    columns: (auto, auto, auto, 1fr, 1fr),
    [*Tabela*], [*Campo*], [*Tipo*], [*Restrição*], [*Descrição*],
    [usuario], [id], [INT], [PK], [Identificador do usuário],
    [usuario], [nome], [VARCHAR(100)], [NOT NULL], [Nome completo],
  ),
  [Dicionário de dados],
  fonte: [Elaborada pelos autores.],
)

Edite este texto a partir do arquivo #box[02-textuais\\03-fase-de-analise-e-planejamento\\02-03-08-modelagem.typ]
