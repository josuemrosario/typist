#import "../../tcc.typ": tabela

== Análise de Requisitos

Apresente como os requisitos foram levantados e organizados, relacionando cada requisito ao problema que ele resolve.

=== Levantamento Preliminar de História de Usuário

Registre as histórias de usuário preliminares, no formato "Como [perfil], quero [ação] para [benefício]".

=== Requisitos Funcionais

Liste os requisitos funcionais do sistema. Use uma tabela com identificador, descrição e prioridade:

#tabela(
  table(
    columns: (auto, 1fr, auto),
    [*ID*], [*Requisito funcional*], [*Prioridade*],
    [RF01], [Descrição do requisito], [Alta],
    [RF02], [Descrição do requisito], [Média],
  ),
  [Requisitos funcionais],
  fonte: [Elaborada pelos autores.],
)

=== Requisitos Não Funcionais

Liste os requisitos não funcionais, como desempenho, segurança, usabilidade, disponibilidade e compatibilidade:

#tabela(
  table(
    columns: (auto, 1fr, auto),
    [*ID*], [*Requisito não funcional*], [*Categoria*],
    [RNF01], [Descrição do requisito], [Desempenho],
    [RNF02], [Descrição do requisito], [Segurança],
  ),
  [Requisitos não funcionais],
  fonte: [Elaborada pelos autores.],
)

Edite este texto a partir do arquivo #box[02-textuais\\03-fase-de-analise-e-planejamento\\02-03-03-analise-de-requisitos.typ]
