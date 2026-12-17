# Registro de decisões — Projeto Typist

**Criado em:** 12/11/2026
**Atualizado em:** 17/12/2026
**Criado por:** autorização do professor, registrada na conversa de 12/11/2026
**Objetivo:** registrar, de forma verificável, as decisões já tomadas sobre o ambiente Typst do TCC, com a base normativa, a evidência disponível e o status de cada uma.

---

## 1. Como usar este documento

- Este registro **não é fonte normativa**. A hierarquia continua sendo: Manual SENAI-SP 2025 > normas ABNT de `docs/` > `AGENTS.md` e este registro > código e artefatos (`AGENTS.md`, seção 2).
- Cada decisão tem um identificador (`D-nn`), a data, o conteúdo da decisão, a base normativa (documento, seção e página), a evidência que a sustenta e o status.
- **Status possíveis:**
  - **Vigente** — decisão em uso, com evidência suficiente para o que foi verificado.
  - **Vigente com ressalva** — em uso, mas com limitação conhecida registrada.
  - **Pendente de confirmação** — adotada no projeto, mas depende de validação (visual, institucional ou em outra máquina).
  - **Substituída** — não vale mais; a decisão que a substituiu é indicada.
- Alterar ou remover uma decisão exige autorização do professor (`AGENTS.md`, seção 9). Decisão nova entra no fim, com data; decisão antiga não é apagada, é marcada como substituída.
- O que **ainda falta fazer** não fica aqui: está em `docs/PENDENCIAS.md`.
- A existência deste registro não autoriza declarar conformidade. Sem evidência, o status é **Pendente** (`AGENTS.md`, seção 8).

---

## 2. Quadro-resumo

| ID | Data | Assunto | Status |
|---|---|---|---|
| D-01 | 09/11/2026 | Escopo: TCC pelo capítulo 5; artigo fora de escopo | Vigente |
| D-02 | 09/11/2026 | Formatação centralizada no template; conteúdo só com texto | Vigente |
| D-03 | 09/11/2026 | Página, margens, fonte, alinhamento e espaçamento | Vigente com ressalva |
| D-04 | 09/11/2026 | Títulos: numeração progressiva em 5 níveis | Vigente |
| D-05 | 09/11/2026 | Paginação: contagem na folha de rosto, número a partir do texto | Vigente |
| D-06 | 09/11/2026 | Nome do grupo fixo em 3 linhas do `gerar-pdf.bat` | Substituída por D-16 |
| D-07 | 12/11/2026 | Citação longa e notas de rodapé | Vigente |
| D-08 | 12/11/2026 | Sumário espelha o destaque do texto nos 5 níveis | Vigente com ressalva |
| D-09 | 12/11/2026 | Divergência do manual: prevalece a seção 2.4 sobre a figura da p. 45 | Vigente |
| D-10 | 12/11/2026 | Referências pelo CSL ABNT | Vigente |
| D-11 | 12/11/2026 | Fonte Arial embarcada em `ferramentas/fontes/` | Vigente |
| D-12 | 12/11/2026 | Licença dos arquivos de fonte é responsabilidade do professor | Vigente |
| D-13 | 12/11/2026 | NBR 6022 e NBR 12225 incorporadas ao acervo de `docs/` | Vigente |
| D-14 | 12/11/2026 | Criação deste registro e de `docs/PENDENCIAS.md` | Vigente |
| D-15 | 16/11/2026 | Template versionado em `ferramentas/template/`, versão escolhida na compilação e registrada no PDF | Vigente |
| D-16 | 16/11/2026 | Criação de grupo por `administracao/criar-grupo.bat`; nome do grupo vem da pasta | Vigente |
| D-17 | 16/11/2026 | O `tcc.typ` gerado no grupo é versionado no Git | Vigente |
| D-18 | 23/11/2026 | Arquivos dos elementos opcionais na pasta-modelo, com include comentado | Vigente com ressalva |
| D-19 | 23/11/2026 | Lombada não é oferecida pelo template | Vigente |
| D-20 | 23/11/2026 | `typst.exe` e fontes Arial continuam versionados no Git | Vigente |
| D-21 | 23/11/2026 | Registro formal de testes em `docs/TESTES.md` | Vigente |
| D-22 | 23/11/2026 | Não há registro escrito da licença das fontes por enquanto | Vigente |
| D-23 | 23/11/2026 | Comparação visual com as figuras do manual (P-01) concluída para as figuras pré-textuais | Vigente com ressalva |
| D-24 | 23/11/2026 | Publicação do template v002 (correções de P-01 e P-03) | Vigente com ressalva |
| D-25 | 23/11/2026 | Helpers para referências manuais (anais e patente) na v003 | Vigente com ressalva |
| D-26 | 23/11/2026 | Helpers para os elementos opcionais na v004 (P-20) | Vigente com ressalva |
| D-27 | 26/11/2026 | Publicação do template v005 (P-04, P-05 e P-07) | Vigente com ressalva |
| D-28 | 26/11/2026 | Sistema de chamada autor-data no ambiente | Vigente |
| D-29 | 01/12/2026 | Publicação do template v006 (fonte de figuras/tabelas e mensagem do abstract) | Vigente com ressalva |
| D-30 | 01/12/2026 | Publicação do template v007 (listas em ordem, folha de aprovação adaptável, tabela sem justificar, autor único) | Vigente com ressalva |
| D-31 | 01/12/2026 | Errata do modelo sem `#pagebreak()` duplicado | Vigente |
| D-32 | 01/12/2026 | Nova estrutura da pasta-modelo com `include.typ` por pasta | Vigente |
| D-33 | 10/12/2026 | Arquivos de include renomeados para `_include.typ` | Vigente |
| D-34 | 10/12/2026 | Texto de orientação indica o arquivo a editar | Vigente |
| D-35 | 10/12/2026 | Publicação do template v008 (linha de assinatura da folha de aprovação em toda a largura) | Vigente com ressalva |
| D-36 | 10/12/2026 | Epígrafe tratada como citação, com a obra no `.bib` | Vigente |
| D-37 | 10/12/2026 | Numeração hierárquica futura de pastas e arquivos editáveis | Implementada por D-39 |
| D-38 | 11/12/2026 | Publicação do template v009 (figura referenciável por rótulo) | Vigente com ressalva |
| D-39 | 11/12/2026 | Numeração hierárquica aplicada à pasta-modelo e ao guia de teste | Vigente |
| D-40 | 11/12/2026 | `grupos/T001-V009` como grupo de teste de referência; remoção dos grupos antigos | Vigente |
| D-41 | 14/12/2026 | Publicação do template v010: epígrafe exige citação do `referencias.bib` | Vigente com ressalva |
| D-42 | 14/12/2026 | Publicação do template v011: epígrafe com autoria na coluna do texto e texto justificado | Vigente com ressalva |
| D-43 | 16/12/2026 | Referências de dissertação/tese continuam pelo CSL ABNT (opção a da P-21) | Vigente com ressalva |
| D-44 | 16/12/2026 | Publicação do template v012: código inline e em bloco com legenda numerada, fonte, realce colorido, 10 pt e quebra entre páginas | Vigente com ressalva |
| D-45 | 17/12/2026 | Publicação do template v013: errata em negrito, espaçamento das listas, alinhamento de tabela/legenda/fonte, mínimo de 150 palavras, título opcional e alias `bloco-abstract`, helpers `apendice`/`anexo` | Vigente com ressalva |
| D-46 | 17/12/2026 | Travessão U+2013 mantido nas legendas e listas | Vigente |
| D-47 | 17/12/2026 | Índice automático adiado para a v014 | Vigente |
| D-48 | 17/12/2026 | P-35 encerrada sem defeito; teste com três notas na mesma página no guia v003 | Vigente |
| D-49 | 17/12/2026 | Guia de teste manual v003 e CSV próprio (`-v003`) | Vigente |
| D-50 | 17/12/2026 | Pasta-modelo atualizada para os helpers da v013 e para anais/patente ativos | Vigente |

---

## 3. Decisões

### D-01 — Escopo: TCC pelo capítulo 5, artigo fora de escopo

- **Data:** 09/11/2026
- **Decisão:** o ambiente atende ao Trabalho de Conclusão de Curso na forma de monografia/TCC, conforme o capítulo 5 do manual. O capítulo 6 (artigo científico) não é aplicado. Mudar para artigo exige decisão formal registrada antes de alterar o template, porque mudam fonte, espaçamento, estrutura, paginação e sumário.
- **Base normativa:** Manual SENAI-SP 2025, capítulo 5 (pp. 31-49); Apêndice A, comparação monografia × artigo (pp. 60-62); capítulo 6 (pp. 50-55) consultado apenas para comparação.
- **Evidência:** cabeçalho de `modelo/tcc.typ` (linhas 1-2); `AGENTS.md`, seção 1.
- **Status:** Vigente.

### D-02 — Formatação centralizada no template, conteúdo só com texto

- **Data:** 09/11/2026
- **Decisão:** toda regra de formatação (página, margens, fonte, espaçamento, títulos, paginação, sumário, citações, referências, figuras e tabelas) fica em `modelo/tcc.typ`. Os arquivos de conteúdo dos grupos recebem apenas texto e marcação simples de seção, sem `#set`/`#show`.
- **Base normativa:** Manual, seções 2.1 a 2.12 (pp. 3-10).
- **Evidência:** `modelo/tcc.typ` (linhas 1-78, função `configurar`); `modelo/main.typ` (ordem dos `#include`); `AGENTS.md`, seção 4.3.
- **Status:** Vigente.

### D-03 — Página, margens, fonte, alinhamento e espaçamento

- **Data:** 09/11/2026
- **Decisão:** A4 (21 × 29,7 cm); margens superior e esquerda 3 cm, inferior e direita 2 cm; Arial 12 no corpo e 10 nas exceções (citação longa, notas, paginação, legendas e fontes de ilustrações/tabelas); texto justificado; entrelinha de 1,5; recuo de primeira linha 1,25 cm.
- **Base normativa:** Manual, 2.1 (p. 3), 2.2 (pp. 3-4), 2.3 (p. 4).
- **Evidência:** `modelo/tcc.typ` (linhas 18-32); medições no PDF `grupos/Grupo-Teste-Geral/saida/TCC-Grupo-Teste-Geral-v004.pdf`: A4 de 595,28 × 841,89 pt; margem esquerda 2,98 cm e direita 2,00 cm; entrelinha do corpo entre 20,4 e 20,6 pt.
- **Ressalva:** a margem esquerda medida (2,98 cm) é a posição do primeiro traço do glifo, ligeiramente à direita do limite de 3 cm por causa do desenho da fonte; não é violação da margem.
- **Status:** Vigente com ressalva.

### D-04 — Títulos: numeração progressiva em 5 níveis

- **Data:** 09/11/2026
- **Decisão:** numeração progressiva até o quinto nível (`1.1.1.1.1`); seções primárias sempre em nova página; nível 1 em maiúsculas e negrito; nível 2 em negrito; nível 3 em negrito e itálico; nível 4 em itálico; nível 5 sublinhado. Títulos de elemento sem indicativo numérico (RESUMO, ABSTRACT, SUMÁRIO, REFERÊNCIAS) vão centralizados, em maiúsculas e negrito.
- **Base normativa:** Manual, 2.4 (pp. 4-5) e 2.5; NBR 6024:2012, 4.1 j) (hierarquia tipográfica obrigatória, recursos de destaque livres); NBR 14724:2024.
- **Evidência:** `modelo/tcc.typ` (linhas 10-15 e 43-75); conferência no PDF v004 de que o nível 2.4.1 aparece em negrito e itálico no texto e no sumário.
- **Status:** Vigente.

### D-05 — Paginação: contagem na folha de rosto, número a partir do texto

- **Data:** 09/11/2026
- **Decisão:** a capa não é contada. A contagem começa na folha de rosto (`counter(page).update(1)` depois da capa). O número aparece somente a partir do primeiro elemento textual (introdução), no canto superior direito, em fonte 10, a 2 cm da borda superior. O sumário não exibe número.
- **Base normativa:** Manual, 2.8 (p. 7).
- **Evidência:** `modelo/main.typ` (linhas 9-13); `modelo/tcc.typ` (linhas 6-8 e 21-28); `modelo/01-pre-textuais/sumario.typ` (linha 6); no PDF v004 o número está a 1,998 cm do topo e 2,02 cm da direita, o sumário não tem número e a introdução é a página 6.
- **Status:** Vigente.

### D-06 — Nome do grupo fixo em 3 linhas do `gerar-pdf.bat`

- **Data:** 09/11/2026
- **Decisão:** o nome do grupo não é derivado do nome da pasta nem automatizado. Ele aparece em 3 linhas marcadas com “EDITAR” no `gerar-pdf.bat` (`title`, `PREFIXO` e a mensagem de `echo`), que o professor altera ao copiar a pasta-modelo. Automatizar a derivação exige nova decisão.
- **Base normativa:** decisão operacional do projeto, não normativa; constava em `AGENTS.md`, seção 5.2.
- **Evidência:** `modelo/gerar-pdf.bat` (linhas marcadas com “EDITAR”); `modelo/LEIA-ME.txt`, seção 2; diferença entre `modelo/gerar-pdf.bat` e `grupos/Grupo-Teste-Geral/gerar-pdf.bat` restrita a essas 3 linhas.
- **Status:** Substituída por D-16 em 16/11/2026. O nome do grupo passou a vir do nome da pasta, e as 3 linhas “EDITAR” foram removidas do BAT.

### D-07 — Citação longa e notas de rodapé

- **Data:** 12/11/2026
- **Decisão:** citação direta com mais de três linhas usa `#citacao-longa[...]`: recuo de 4 cm, fonte 10, espaçamento simples e texto justificado. Notas de rodapé usam `#nota[...]`, em fonte 10 e espaço simples, no lugar do `#footnote` cru.
- **Base normativa:** Manual, 3.1 a 3.5 (pp. 12-20); 2.1 (p. 3), exceção de fonte 10; 2.3 (p. 4), espaço simples nas exceções; NBR 10520:2023.
- **Evidência:** `modelo/tcc.typ` (linhas 39-41, 246-263); commit `b3776fa` (“Corrige citacao longa e notas de rodape no template”); conferência no PDF v004 (citação com recuo de 4 cm em fonte 10; nota em fonte 10 com espaço simples).
- **Status:** Vigente.

### D-08 — Sumário espelha o destaque do texto nos 5 níveis

- **Data:** 12/11/2026
- **Decisão:** o sumário repete a apresentação tipográfica do texto em todos os níveis: 1 em maiúsculas e negrito, 2 em negrito, 3 em negrito e itálico, 4 em itálico, 5 sublinhado. Usa `outline(depth: 5)`, coluna fixa de 4 em para o indicativo, pontilhado até a página e número alinhado à direita. Elementos pré-textuais não entram no sumário.
- **Base normativa:** Manual, 2.4 (p. 5) e 5.2.15 (pp. 44-45); NBR 6027:2012, 5.2 (títulos alinhados pelo indicativo mais extenso), 6.1 (SUMÁRIO centralizado como seção primária), 6.2 (mesma apresentação tipográfica do texto) e 6.3 (pré-textuais fora do sumário).
- **Evidência:** `modelo/tcc.typ` (linhas 205-237); commit `0f29875` (“Alinha destaque do sumario ao texto nos cinco niveis”); conferência no PDF v004.
- **Ressalva:** com cinco níveis, o indicativo mais extenso (`1.1.1.1.1`) ocupa quase toda a coluna de 4 em. Com 10 ou mais seções primárias, o indicativo pode encostar no título.
- **Status:** Vigente com ressalva.

### D-09 — Divergência do manual: prevalece a seção 2.4 sobre a figura da p. 45

- **Data:** 12/11/2026
- **Decisão:** o manual descreve na seção 2.4 (p. 5) que o sumário repete o destaque do texto; a figura de exemplo do sumário (p. 45) mostra os níveis 3, 4 e 5 sem esse espelhamento. O projeto segue a **seção 2.4** e trata a figura como inconsistência interna do próprio manual. Não há, no material disponível, errata ou outra passagem que resolva a contradição.
- **Base normativa:** Manual, 2.4 (p. 5) e 5.2.15 (pp. 44-45); NBR 6027:2012, 6.2.
- **Evidência:** commit `0f29875`; comparação registrada na conversa de 12/11/2026.
- **Status:** Vigente — confirmado pelo professor em 23/11/2026, que decidiu manter o que diz a NBR 6027 (o espelhamento do destaque no sumário). A figura da p. 45 continua registrada como inconsistência interna do manual.

### D-10 — Referências pelo CSL ABNT

- **Data:** 12/11/2026 (consolidação do que já estava no template desde 09/11/2026)
- **Decisão:** as referências são geradas por `#bibliography` com o estilo `associacao-brasileira-de-normas-tecnicas`, a partir de `referencias.bib`. Lista em ordem alfabética, alinhada à esquerda, em espaço simples, sem recuo, com o destaque em negrito definido pelo estilo. O título REFERÊNCIAS é elemento pós-textual sem número.
- **Base normativa:** Manual, seção 4 (pp. 21-30) e 5.4.1 (p. 47); NBR 6023:2025.
- **Evidência:** `modelo/tcc.typ` (linhas 239-244); `modelo/03-pos-textuais/referencias.typ`; PDF v004 com duas referências formatadas.
- **Status:** Vigente.

### D-11 — Fonte Arial embarcada em `ferramentas/fontes/`

- **Data:** 12/11/2026
- **Decisão:** os quatro arquivos de Arial (`arial.ttf`, `arialbd.ttf`, `ariali.ttf`, `arialbi.ttf`) ficam em `ferramentas/fontes/`, pasta compartilhada fora de `modelo/`, e entram no Git. A compilação usa `--font-path ferramentas/fontes --ignore-system-fonts`. O `gerar-pdf.bat` verifica a fonte em dois passos (existência do arquivo e leitura pelo Typst) e aborta com código 1 se ela faltar ou estiver inválida.
- **Base normativa:** Manual, 2.1 (p. 3) — Arial 12. A decisão de embarcar a fonte é operacional: garante o mesmo arquivo de fonte em qualquer computador.
- **Evidência:** commit `ab92fff`; `modelo/gerar-pdf.bat`; PDF v004 com ArialMT, Arial-BoldMT e Arial-BoldItalicMT incorporadas; testes negativos de 12/11/2026 (sem a pasta e com `arial.ttf` inválido: código 1, nenhum PDF criado).
- **Ressalva:** o campo `fsType` dos quatro arquivos é `0x0008`, o que permite embutir subconjunto no PDF. Isso não equivale a autorização para redistribuir o arquivo de fonte (ver D-12).
- **Status:** Vigente.

### D-12 — Licença dos arquivos de fonte é responsabilidade do professor

- **Data:** 12/11/2026
- **Decisão:** o professor assumiu a responsabilidade pelo licenciamento dos arquivos de Arial mantidos em `ferramentas/fontes/`, inclusive se o repositório vier a ser publicado. O projeto registra a responsabilidade e não a valida.
- **Base normativa:** não normativa; questão de licenciamento de fonte proprietária.
- **Evidência:** autorização do professor em 12/11/2026 (“a licença eu resolvo”), registrada em `AGENTS.md`, seção 5.3.
- **Status:** Vigente.

### D-13 — NBR 6022 e NBR 12225 incorporadas ao acervo de `docs/`

- **Data:** 12/11/2026
- **Decisão:** incluir no Git e no acervo de consulta:
  - `docs/ABNT Norma 6022 Informacao e documentacao.pdf` — ABNT NBR 6022:2018, 2ª edição de 16.05.2018, 8 páginas conforme a capa, “Informação e documentação — Artigo em publicação periódica técnica e/ou científica — Apresentação”. Uso restrito a uma eventual mudança de escopo para artigo (D-01); não se aplica ao TCC.
  - `docs/ABNT 12225 - Informação e documentação - Lombada - Apresentacao.pdf` — ABNT NBR 12225:2023, 3ª edição de 28.04.2023, 5 páginas conforme a capa, “Informação e documentação — Lombada — Apresentação”. Serve de base caso o projeto venha a oferecer lombada; o template atual não gera lombada.
- **Base normativa:** metadados das páginas de rosto das próprias normas; `AGENTS.md`, seção 2.
- **Evidência:** arquivos presentes em `docs/`, versionados no commit desta decisão; páginas de rosto conferidas em 12/11/2026. O exemplar da NBR 12225 traz marca d'água de uso exclusivo do Conselho Federal de Biblioteconomia (impressão de 03/06/2025), o que restringe a redistribuição.
- **Status:** Vigente.

### D-14 — Criação deste registro e da lista de pendências

- **Data:** 12/11/2026
- **Decisão:** manter dois documentos em `docs/`: este registro de decisões (`docs/DECISOES.md`) e o resumo do que falta fazer (`docs/PENDENCIAS.md`). Eles substituem a prática anterior, em que as decisões existiam apenas na conversa, e não recriam o “documento mestre” nem o “plano de estudo” removidos em 09/11/2026.
- **Base normativa:** não normativa; organização do projeto (`AGENTS.md`, seções 2 e 9).
- **Evidência:** este arquivo e `docs/PENDENCIAS.md`, no commit desta decisão; `AGENTS.md` atualizado na seção 2.
- **Status:** Vigente.

### D-15 — Template versionado em `ferramentas/template/`, versão escolhida na compilação e registrada no PDF

- **Data:** 16/11/2026
- **Decisão:** o template deixa de ser um único arquivo copiado para cada grupo e passa a existir em versões imutáveis em `ferramentas/template/tcc-vNNN.typ`. Ao compilar, o aluno vê o menu de versões e escolhe qual usar; Enter mantém a versão da compilação anterior e, na primeira compilação, o padrão é a versão de número mais alto. O `gerar-pdf.bat` copia a versão escolhida para `tcc.typ` dentro do grupo, porque o Typst resolve caminhos a partir da pasta do `main.typ` e recusa importar de fora sem `--root`. A versão usada fica registrada em três lugares: `template-usado.txt` (no grupo), `saida/historico.txt` (data, PDF, template e Typst) e nos metadados do PDF, pela palavra-chave `template-vNNN`; ela não é impressa na página.
- **Base normativa:** decisão operacional do projeto, não normativa; registrada em `AGENTS.md`, seções 4.3 e 5.4. Não altera exigência do manual.
- **Evidência:** `ferramentas/template/tcc-v001.typ` (cabeçalho `// v001 | 12/11/2026 | ...` e `set document(keywords: ("template-" + versao-template, "typist"))`); `ferramentas/template/LEIA-ME.txt`; `modelo/gerar-pdf.bat`; teste de 16/11/2026 no `grupo` de teste, em que o PDF saiu com `Keywords(template-v001, typist)`, `template-usado.txt` com `v001` e `historico.txt` com a linha da compilação. Testes de menu em área isolada com duas versões: escolha por número, Enter mantendo a anterior, troca de versão, entrada inválida repetindo a pergunta, código `v002` aceito, limite de 5 tentativas, versão removida avisando, pasta `template` ausente abortando e bloqueio existente abortando.
- **Ressalva:** a equivalência de layout foi conferida no grupo de teste antigo comparando o PDF v004 (template anterior) com o v005 (template v001): 12 páginas, A4 de 595,2756 × 841,8898 pt e as mesmas fontes incorporadas nos dois. A comparação visual com as figuras do manual continua pendente (P-01), e o teste em outra máquina também (P-10).
- **Observação sobre registros anteriores:** as referências a `modelo/tcc.typ` e ao PDF v004 nas decisões D-02, D-03, D-05, D-07, D-08 e D-10 descrevem o layout anterior a esta decisão. O arquivo corresponde hoje a `ferramentas/template/tcc-v001.typ`, e o v004 permanece recuperável no commit `5e746e2`.
- **Status:** Vigente.

### D-16 — Criação de grupo por `administracao/criar-grupo.bat`; nome do grupo vem da pasta

- **Data:** 16/11/2026
- **Decisão:** o grupo é criado por `administracao/criar-grupo.bat`, que pede o nome, valida (sem espaço, acento, ponto ou hífen inicial; até 40 caracteres; apenas letras, números, hífen e sublinhado; recusa nomes reservados do Windows) e copia `modelo/` para `grupos/<nome>`. O nome digitado é o nome da pasta, o título da janela de compilação e o prefixo dos PDFs (`TCC-<nome>-vNNN.pdf`). As 3 linhas “EDITAR” do `gerar-pdf.bat` foram removidas: o script deriva o nome da própria pasta. Esta decisão substitui D-06.
- **Base normativa:** decisão operacional do projeto, não normativa; `AGENTS.md`, seções 4.2, 4.4 e 5.2.
- **Evidência:** `administracao/criar-grupo.bat`; teste de 16/11/2026 com o nome `Grupo-Teste-01`, que criou a pasta com `main.typ`, `gerar-pdf.bat`, `dados.typ`, `referencias.bib` e as subpastas, sem `tcc.typ`; compilação no grupo gerou `saida/TCC-Grupo-Teste-01-v001.pdf`. Teste com nome inválido e com pasta existente recusado pelo próprio script. O `gerar-pdf.bat` usa `for %%A in ("%GRUPO_DIR:~0,-1%") do set "NOME_GRUPO=%%~nxA"`.
- **Ressalva:** renomear a pasta depois de compilar muda o prefixo das versões seguintes; para trocar o nome, criar outro grupo. Não há teste em rede/UNC (P-11).
- **Status:** Vigente.

### D-17 — O `tcc.typ` gerado no grupo é versionado no Git

- **Data:** 16/11/2026
- **Decisão:** o `tcc.typ` gerado pelo `gerar-pdf.bat` dentro do grupo entra no Git, em vez de ser ignorado por `.gitignore`. A escolha foi do professor em 16/11/2026. Consequência aceita: ao trocar de versão do template, o arquivo aparece como modificado e deve ser commitado junto com `template-usado.txt`, para o repositório refletir a versão usada pelo grupo.
- **Base normativa:** decisão operacional do projeto, não normativa; `AGENTS.md`, seção 5.2.
- **Evidência:** resposta do professor em 16/11/2026 (“Versionar o tcc.typ”); `grupos/Grupo-Teste-01/tcc.typ` com a primeira linha `// GERADO pelo gerar-pdf.bat a partir de tcc-v001.typ - nao edite`.
- **Ressalva:** o arquivo continua sendo sobrescrito a cada compilação; editá-lo não altera o PDF da próxima vez. O Git guarda o histórico das versões geradas, não substitui `ferramentas/template/` como fonte da verdade.
- **Status:** Vigente.

### D-18 — Arquivos dos elementos opcionais na pasta-modelo, com include comentado

- **Data:** 23/11/2026
- **Decisão:** a pasta-modelo passa a trazer um arquivo `.typ` para cada elemento opcional previsto no manual, em vez de deixar o aluno criar o arquivo e escolher a formatação:
  - pré-textuais: `errata.typ`, `dedicatoria.typ`, `agradecimentos.typ`, `epigrafe.typ`, `lista-de-ilustracoes.typ`, `lista-de-tabelas.typ`, `lista-de-abreviaturas-e-siglas.typ`, `lista-de-simbolos.typ`;
  - pós-textuais: `glossario.typ`, `apendice.typ`, `anexo.typ`, `indice.typ`.
  Os arquivos já vêm com o título (ou com a estrutura do elemento) e instruções em comentário, e o `main.typ` traz o `#include` de cada um comentado, na posição correta. Para usar um elemento, o grupo apaga o `//` do início da linha — não é preciso criar arquivo nem mexer em formatação. Cada arquivo opcional começa com `#pagebreak()`, porque todo elemento começa em página nova, de modo que ativar um include é uma alteração de uma linha só. Elementos pré-textuais usam `titulo-sem-numero` e não entram no sumário; os pós-textuais usam `heading` de nível 1 sem numeração, porque o manual manda alinhar também os elementos pós-textuais no sumário.
- **Base normativa:** Manual, 2.5 (p. 6) — títulos sem indicativo numérico centralizados e com a formatação das seções primárias; 2.6 (p. 6) — elementos sem título (dedicatória e epígrafe), com o texto do meio da mancha gráfica à margem direita, na parte inferior; 5.2.4 (p. 38), 5.2.6 a 5.2.8 (pp. 40-41), 5.2.11 a 5.2.14 (pp. 42-44), 5.2.15 (p. 44), 5.4 e lista dos elementos pós-textuais (p. 46), 5.4.2 a 5.4.4 (pp. 47-48); NBR 6034:2004 para o índice.
- **Evidência:** os 12 arquivos em `modelo/01-pre-textuais` e `modelo/03-pos-textuais`; `modelo/main.typ` com os includes comentados; testes T-05 e T-06 de `docs/TESTES.md` (23/11/2026): a pasta-modelo sem os opcionais ativos gera o mesmo PDF de antes (10 páginas, imagens idênticas às do commit `847f1c6`) e, com todos os opcionais ativos, compila sem avisos em 22 páginas, com os títulos centralizados, dedicatória e epígrafe na parte inferior e os elementos pós-textuais listados no sumário.
- **Ressalvas:** (1) a lista de ilustrações e a de tabelas saem sem o travessão entre o número e a legenda (o manual pede "Figura 1 – Título"); (2) o glossário sai com o recuo de primeira linha do corpo do texto, e o manual pede sem recuo; (3) a tabela da errata não tem função própria no template; (4) a posição da dedicatória e da epígrafe está resolvida dentro do arquivo de conteúdo, e não no template. Os quatro pontos dependem de funções novas no template e estão registrados em P-20.
- **Status:** Vigente com ressalva.

### D-19 — Lombada não é oferecida pelo template

- **Data:** 23/11/2026
- **Decisão:** o projeto não oferece lombada. O template não gera arquivo de lombada, e a NBR 12225:2023 continua no acervo de `docs/` apenas como referência. Se a instituição passar a exigir encadernação com lombada, a decisão precisa ser revista antes de qualquer implementação, porque a lombada não faz parte do PDF do trabalho (ela pertence à capa dura) e depende de dados que o template não tem, como a espessura do papel.
- **Base normativa:** Manual, 5.2.2 (p. 35) — lombada condicionada à necessidade de encadernação; NBR 12225:2023.
- **Evidência:** resposta do professor em 23/11/2026 ("P-09 Não oferecer"); `ferramentas/template/tcc-v001.typ` sem qualquer função de lombada.
- **Status:** Vigente.

### D-20 — `typst.exe` e fontes Arial continuam versionados no Git

- **Data:** 23/11/2026
- **Decisão:** o repositório continua com o binário `ferramentas/typst.exe` (52 MB) e com os quatro arquivos de Arial em `ferramentas/fontes/` (3,3 MB). O tamanho do repositório e a licença das fontes são aceitos como consequência, para que o aluno não precise instalar compilador nem fonte. A responsabilidade pela licença continua sendo do professor (D-12).
- **Base normativa:** decisão operacional do projeto, não normativa; `AGENTS.md`, seções 5.1, 5.3 e 11.
- **Evidência:** resposta do professor em 23/11/2026 ("P-13 manter tudo"); os arquivos estão versionados desde os commits de 12/11/2026.
- **Status:** Vigente.

### D-21 — Registro formal de testes em `docs/TESTES.md`

- **Data:** 23/11/2026
- **Decisão:** os testes passam a ser registrados em `docs/TESTES.md`, um bloco por teste, com identificador, data, objetivo, ambiente, comando, resultado esperado e observado, evidência e status. O registro complementa `docs/DECISOES.md` e `docs/PENDENCIAS.md`; não substitui o PDF, o log ou a captura que comprovam o resultado. Teste sem artefato verificável fica com status Pendente.
- **Base normativa:** `AGENTS.md`, seções 6 e 8.
- **Evidência:** `docs/TESTES.md`, criado nesta data com T-01 a T-06.
- **Status:** Vigente.

### D-22 — Não há registro escrito da licença das fontes por enquanto

- **Data:** 23/11/2026
- **Decisão:** o projeto não vai guardar, por enquanto, documento escrito sobre a base de uso dos arquivos de Arial em `ferramentas/fontes/`. A responsabilidade pela licença continua sendo do professor (D-12), e o projeto continua sem validar essa licença. Se o repositório for compartilhado fora da instituição ou publicado, a decisão precisa ser revista antes, porque Arial é fonte proprietária.
- **Base normativa:** não normativa; licenciamento de fonte proprietária.
- **Evidência:** resposta do professor em 23/11/2026 ("P-18 não haverá licença das fontes por escrito por enquanto").
- **Status:** Vigente.

---

### D-23 — Comparação visual com as figuras do manual (P-01) concluída para as figuras pré-textuais

- **Data:** 23/11/2026
- **Decisão:** as figuras 3 (capa), 5 (folha de rosto), 6 (folha de aprovação) e 1 (ilustração) do manual foram comparadas visualmente com o PDF gerado pelo modelo (v001). O template segue o texto normativo em todos os pontos verificados; as divergências estão nas próprias figuras do manual, que contradizem a seção 2.4 e o item 2.11. Quatro divergências documentadas:
  1. Capa (fig. 3): a figura mostra a segunda linha (campus/unidade) em negrito e itálico com maiúsculas mistas; o texto da seção 5.2.1 exige que "todas as informações" sejam em maiúsculas, negrito e centralizadas. Vale a seção 5.2.1 (template mantido).
  2. Folha de rosto (fig. 5): a figura termina as linhas "Orientador:" e "Coorientador:" com ponto final; a seção 5.2.3 não exige o ponto. Vale a seção 5.2.3 (template mantido, sem ponto).
  3. Folha de aprovação (fig. 6): a figura omite o campo "Aprovado em:"; a seção 5.2.5 exige a data de aprovação. Vale a seção 5.2.5 (template mantido, com a data).
  4. Sumário (fig. da p. 45): a figura mostra os níveis secundários em maiúsculas sem negrito e as entradas pós-textuais na coluna dos indicativos; a seção 2.4 exige nível secundário em negrito com iniciais maiúsculas, e a seção 5.2.15 exige os títulos alinhados pela margem do título do indicativo mais extenso, inclusive os pós-textuais. Vale a seção 2.4 / 5.2.15 (template mantido; D-09 reafirmada).
  Além disso, a seção 2.11 exige que legenda, fonte e notas "acompanhem as margens da ilustração"; o template (v001) centralizava a fonte, divergindo. Corrigido na v002.
- **Base normativa:** Manual SENAI-SP 2025, 2.4 (p. 5), 2.11 (pp. 8-9), 5.2.1 (pp. 32-34), 5.2.3 (pp. 36-37), 5.2.5 (pp. 38-39), 5.2.15 (pp. 44-45).
- **Evidência:** renderizações em `%TEMP%\opencode\cmp-modelo\png\` (pag-01 a pag-10) e `%TEMP%\opencode\manual-png\` (pag-39, pag-42, pag-44, pag-46, pag-47, pag-50); comparação visual registrada nesta sessão.
- **Status:** Vigente com ressalva (figuras 2 e 4 do manual não comparadas: figura 2 é diagrama estrutural e figura 4 é exemplo de lombada, fora de escopo por D-19).

---

### D-24 — Publicação do template v002 (correções de P-01 e P-03)

- **Data:** 23/11/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v002.typ`, sem editar a v001, com três correções validadas em `%TEMP%\opencode\cmp-v002\out.pdf`:
  1. Legenda e fonte de ilustrações e tabelas: alinhadas à esquerda, acompanhando as margens da ilustração (manual, 2.11 e 2.12), com o rótulo ("Figura n", "Tabela n", "Quadro n") e a palavra "Fonte:" em negrito.
  2. A fonte da ilustração passa a ser impressa em negrito ("Fonte:") e alinhada à esquerda, dentro do bloco da ilustração (manual, 2.11).
  3. Folha de aprovação: o nome do examinador passa a ser precedido do título (Prof. Dr., Profa. Me.) e a instituição passa a ser impressa em linha própria, em ordem título, nome, instituição (manual, 5.2.5 f).
  A v001 permanece imutável e disponível no menu do `gerar-pdf.bat`.
- **Base normativa:** Manual SENAI-SP 2025, 2.11 (pp. 8-9), 2.12 (pp. 9-10), 5.2.5 (pp. 38-39).
- **Evidência:** compilação de `%TEMP%\opencode\cmp-v002\out.pdf` (10 páginas, sem avisos) e renderização de `pag-03.png` (folha de aprovação) e `pag-02.png` (figura).
- **Status:** Vigente com ressalva (validação visual completa da v002 em máquina de aluno pendente, P-10).

---

### D-25 — Helpers para referências manuais (anais e patente) na v003

- **Data:** 23/11/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v003.typ`, sem editar a v002, adicionando três helpers para referências que o CSL ABNT do Typst não formata no padrão do manual: `anais()`, `patente()` e `referencia-manual()`. O sobrenome deve ser colocado em negrito pelo autor da entrada (como no .bib). As entradas manuais aparecem após a lista gerada e o autor é responsável por mantê-las em ordem alfabética. O `modelo/03-pos-textuais/referencias.typ` e o `modelo/LEIA-ME.txt` (seção 5.1) documentam o uso.
- **Base normativa:** Manual SENAI-SP 2025, 4.6 (anais de evento) e 4.7 (patentes).
- **Evidência:** compilação de `%TEMP%\opencode\p06c\out.pdf` (2 páginas, sem avisos) e extração de texto confirmando o formato; validação da v003 em `%TEMP%\opencode\cmp-v003\out.pdf` (10 páginas, sem avisos).
- **Status:** Vigente com ressalva (validação em TCC real pendente).

---

### D-26 — Helpers para os elementos opcionais na v004 (P-20)

- **Data:** 23/11/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v004.typ`, sem editar a v003, adicionando os helpers `lista-de-ilustracoes()`, `lista-de-tabelas()`, `glossario()`, `errata()`, `dedicatoria()` e `epigrafe()`. Os arquivos opcionais de `modelo/` foram reescritos para usá-los, movendo a formatação (travessão nas listas, recuo do glossário, tabela da errata, posicionamento da dedicatória e da epígrafe) do conteúdo para o template (D-02). Validado em `%TEMP%\opencode\cmp-v004b\out.pdf` (23 páginas, sem avisos, com todos os opcionais ativos).
- **Base normativa:** Manual SENAI-SP 2025, 2.6 (títulos sem indicativo), 5.2.4 (errata), 5.2.6 (dedicatória), 5.2.8 (epígrafe), 5.2.11 (lista de ilustrações), 5.2.12 (lista de tabelas), 5.4.2 (glossário).
- **Evidência:** compilação de `%TEMP%\opencode\cmp-v004b\out.pdf` e extração de texto confirmando "Figura 1 – Laboratório de Ensaios" na lista de ilustrações e "Ativo: ..." sem recuo no glossário.
- **Status:** Vigente com ressalva (validação visual em TCC real pendente).

---

### D-27 — Publicação do template v005 (P-04, P-05 e P-07)

- **Data:** 26/11/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v005.typ`, sem editar a v004, com cinco correções validadas:
  1. Sumário: a coluna do indicativo passou de 4em para 5,5em, porque o indicativo `11.1.1.1.1` mede 52,72 pt e encostava no título (NBR 6027; manual, 5.2.15).
  2. Resumo e abstract: o template conta as palavras e interrompe a compilação, com mensagem, acima de 500 palavras (manual, 5.2.9, item h; 5.2.10).
  3. Parágrafos: o recuo de 1,25 cm passou a valer também para o primeiro parágrafo depois de um título (manual, 2.3).
  4. Citações: normalização do espaço duplo que o CSL ABNT inseria antes da página (manual, 3.2 e 3.5.1).
  5. Notas de rodapé: fonte 10, espaço simples e segunda linha alinhada sob a primeira palavra da nota (manual, 2.7).
  A orientação de uso foi para o `modelo/LEIA-ME.txt` (seções 3 e 5.2) e para os comentários de `resumo.typ` e `abstract.typ`.
- **Base normativa:** Manual SENAI-SP 2025, 2.3 (p. 4), 2.7 (pp. 6-7), 3.1 a 3.5 (pp. 12-20), 5.2.9 e 5.2.10 (pp. 41-42), 5.2.15 (pp. 44-45); NBR 6027:2012.
- **Evidência:** compilações de `%TEMP%\opencode\p05\out-v005b.pdf` (17 páginas, sem avisos), `%TEMP%\opencode\p04\` (499 e 500 palavras compilam; 501 falha), `%TEMP%\opencode\p07\out3.pdf`, `%TEMP%\opencode\cmp-v005\out3.pdf` (modelo, 10 páginas) e `%TEMP%\opencode\cmp-v004b\out-v005.pdf` (todos os opcionais ativos, 23 páginas).
- **Status:** Vigente com ressalva (validação em TCC real pendente).

---

### D-28 — Sistema de chamada autor-data no ambiente

- **Data:** 26/11/2026
- **Decisão:** o ambiente adota o sistema autor-data em todo o trabalho e não oferece o sistema numérico. O gerador (CSL ABNT do Typst) formata `(Sobrenome, ano)` e `Sobrenome (ano)`, com `et al.` a partir de quatro autores. O aluno digita o "apud" e a página quando necessário, conforme a orientação do `modelo/LEIA-ME.txt` (seção 5.2).
- **Base normativa:** Manual SENAI-SP 2025, 3.5 (p. 16), 3.5.1 (pp. 16-19) e 3.5.2 (pp. 19-20); NBR 10520:2023. O manual permite autor-data ou numérico, mas exige um único sistema em todo o trabalho e veda o numérico quando há notas de rodapé (3.5.2, alínea c); como o template usa notas, autor-data é a escolha coerente.
- **Evidência:** teste T-15 (`docs/TESTES.md`) com 2, 3 e 4 autores, página, autor no texto, citação longa e nota.
- **Status:** Vigente.

---

### D-29 — Publicação do template v006 (fonte de figuras/tabelas e mensagem do abstract)

- **Data:** 01/12/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v006.typ`, sem editar a v005, com duas correções:
  1. A linha "Fonte:" de figuras, tabelas e quadros voltou a acompanhar a margem da ilustração. A v005 aplicou o recuo de 1,25 cm a todos os parágrafos (`first-line-indent: all: true`) e, com isso, a fonte passou a sair recuada; o manual (2.11, p. 8) exige que tipo, número, título, fonte, legenda e notas acompanhem as margens da ilustração. O recuo do primeiro parágrafo depois de título continua valendo (2.3).
  2. A mensagem de limite de palavras do abstract passou a citar a seção 5.2.10; o resumo continua citando 5.2.9, item h.
- **Base normativa:** Manual SENAI-SP 2025, 2.3 (p. 4), 2.11 (p. 8), 2.12 (p. 9), 5.2.9 e 5.2.10 (pp. 41-42).
- **Evidência:** testes T-16 e T-17 (`docs/TESTES.md`); compilação do modelo e de todos os opcionais com a v006, sem avisos (código 0; 23 páginas com os opcionais); o sumário e a página de citações têm o mesmo hash SHA-256 da v005.
- **Status:** Vigente com ressalva (validação em TCC real pendente).

---

### D-30 — Publicação do template v007 (listas, folha de aprovação, tabelas e autor único)

- **Data:** 01/12/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v007.typ`, sem editar a v006, com quatro correções, todas encontradas ao montar o grupo de teste `grupos/Grupo-Teste-Completo`:
  1. `lista-de-ilustracoes()` e `lista-de-tabelas()` passaram a envolver cada entrada em `block` com `grid(columns: (auto, 1fr, auto))`. Na v006 o `show outline.entry` devolvia conteúdo inline e, quando a legenda ocupava duas linhas, a entrada seguinte era emendada na mesma linha ("... tração .18Figura 2 – ...").
  2. `lista-de-ilustracoes()` passou a usar um único `outline` com `figure.where(kind: image).or(figure.where(kind: "quadro"))`. Com dois `outline` separados, as figuras saíam todas antes dos quadros, fora da ordem do texto.
  3. `folha-de-aprovacao()` trocou os espaçamentos fixos (4,5 cm, 3 cm e o `v(1fr)` final) por dois `v(1fr)`, que absorvem a folga e encolhem quando o conteúdo cresce. Com 3 autores, subtítulo e coorientador — a composição da figura 6 do manual — a última linha da banca passava da margem inferior.
  4. `tabela()` passou a aplicar `show table.cell: set par(justify: false)`. As células herdavam a justificação do texto e os cabeçalhos que quebravam em várias linhas saíam espalhados.
  5. O template passou a aceitar `autores: ("NOME")` (um autor) e `autores: ("NOME", "OUTRO")`. Em Typst, parênteses sem vírgula final formam uma string, não uma lista, e a compilação falhava com `type string has no method map`.
- **Base normativa:** Manual SENAI-SP 2025, 2.12 (p. 9), 5.2.5 (pp. 38-39), 5.2.11 e 5.2.12 (pp. 42-43); NBR 14724:2024 (lista de ilustrações na ordem do texto); NBR 6023 e NBR 10520 não afetadas.
- **Evidência:** teste T-18 (`docs/TESTES.md`); compilação do grupo de teste e de duas variantes da pasta-modelo (1 autor e 2 examinadores; 2 autores e 3 examinadores) com a v007, sem avisos; folha de aprovação com última tinta em y = 1409 e 1414 de um limite de 1451 nas duas variantes; lista de ilustrações na ordem Quadro 1, Figura 1, Quadro 2, Figura 2.
- **Status:** Vigente com ressalva (validação em TCC real pendente).

---

### D-31 — Errata do modelo sem `#pagebreak()` duplicado

- **Data:** 01/12/2026
- **Decisão:** removido o `#pagebreak()` inicial de `modelo/01-pre-textuais/errata.typ`. A folha de rosto já ocupa a página inteira e o próprio `#errata()` quebra a página; com a linha, ativar a errata gerava uma página em branco entre a folha de rosto e a errata. A formatação continua vindo do template.
- **Base normativa:** Manual SENAI-SP 2025, 5.2.4 (p. 37) — a errata entra logo depois da folha de rosto.
- **Evidência:** teste T-18; pasta-modelo compilada com a v007 e a errata ativada gerou 11 páginas, com a errata na página 3, sem página em branco.
- **Status:** Vigente.

---

### D-32 — Nova estrutura da pasta-modelo com `include.typ` por pasta

- **Data:** 01/12/2026
- **Decisão:** a pasta-modelo passou a usar um arquivo `include.typ` em cada pasta, que lista os arquivos daquela pasta. O `main.typ` encadeia apenas os três `include.typ` de `01-pre-textuais`, `02-textuais` e `03-pos-textuais`. Os capítulos textuais foram reorganizados em subpastas: `02-textuais/introducao/` (introducao.typ), `02-textuais/desenvolvimento/` (referencial-teorico.typ, materiais-e-metodos.typ, resultados-e-discussao.typ) e `02-textuais/conclusao/` (consideracoes-finais.typ). Ativar ou desativar um arquivo (capítulo ou elemento opcional) passou a ser feito no `include.typ` da pasta, apagando ou acrescentando `//` no `#include`. Os nomes dos arquivos não usam acento nem espaço; espaço vira hífen.
- **Base normativa:** Manual SENAI-SP 2025, 5.2 e 5.3 (ordem dos elementos); não altera formatação.
- **Evidência:** teste T-19 (`docs/TESTES.md`); pasta-modelo compilada com a v007, sem avisos (12 páginas); grupo de teste migrado compilou com 29 páginas, igual ao original.
- **Status:** Vigente.

---

### D-33 — Arquivos de include renomeados para `_include.typ`

- **Data:** 10/12/2026
- **Decisão:** todos os arquivos que se chamavam `include.typ` passaram a se chamar `_include.typ`, na pasta-modelo, no `Grupo-Teste-Completo` e no backup `test/grupo-teste-completo/`. As referências em `main.typ`, nos próprios includes, no `LEIA-ME.txt` e no guia de teste manual foram atualizadas. A estrutura de pastas e a função de cada arquivo continuam as de D-32; muda apenas o nome.
- **Motivo:** são arquivos que quase não mudam, e o sublinhado inicial os distingue à primeira vista dos arquivos de conteúdo (texto do aluno, `dados.typ`, `referencias.bib`).
- **Efeito no conteúdo:** em texto corrido, `_include.typ` precisa ser escrito `\_include.typ`, porque o `_` abre itálico no Typst. Comentários e caminhos entre aspas não têm esse problema. Ajuste feito em `modelo/02-textuais/desenvolvimento/referencial-teorico.typ`.
- **O que ficou fora, a pedido do professor:** as quebras de página e o `#counter(page).update(1)` continuam em `01-pre-textuais/_include.typ`; o professor vai decidir depois se e como tirá-los de lá.
- **Base normativa:** nenhuma; não altera formatação nem ordem dos elementos.
- **Evidência:** pasta-modelo compilada com a v007 em 10/12/2026 (12 páginas, sem avisos); `grupos/Grupo-Teste-Completo` compilado com a v007 sem avisos; guia `test/TESTE-MANUAL-COMPLETO.md` revalidado com a v007 (25 páginas).
- **Status:** Vigente.

---

### D-34 — Texto de orientação indica o arquivo a editar

- **Data:** 10/12/2026
- **Decisão:** os textos de orientação da pasta-modelo passam a terminar com a linha `Edite este texto a partir do arquivo` seguida do caminho do próprio arquivo, relativo à pasta do grupo e sem a pasta `grupos`, por exemplo `02-textuais\introducao\introducao.typ`. Formato definido pelo professor: sem negrito e, quando o elemento tem texto corrido, no fim do último parágrafo, depois do ponto final — sem criar parágrafo novo.
- **Escrita no Typst:** uma barra invertida isolada no texto é escape e desaparece na compilação (`grupos\Teste-Manual` era impresso como `gruposTeste-Manual`). Por isso o caminho é escrito com barra dupla (`\\`), que imprime uma barra, e fica dentro de `#box[...]`, para o Typst não quebrar a linha no hífen do nome da pasta (`02-` + `-textuais`). Testado visualmente.
- **Abrangência:** os cinco arquivos de `02-textuais` (linha no fim do parágrafo), resumo, abstract, dedicatória, epígrafe e glossário (linha dentro do bloco, mantidos o parágrafo único e o formato do elemento), errata, agradecimentos, listas de abreviaturas e de símbolos, apêndice, anexo e índice (linha em parágrafo próprio, porque esses arquivos só têm título). Capa, folha de rosto e folha de aprovação recebem a indicação como comentário apontando para `dados.typ`; `referencias.typ` aponta para `referencias.bib`; sumário, lista de ilustrações e lista de tabelas só registram em comentário que são gerados automaticamente.
- **Base normativa:** nenhuma; é texto provisório da pasta-modelo, apagado pelo grupo ao escrever o conteúdo. Não altera formatação nem a ordem dos elementos.
- **Evidência:** T-22; `modelo/LEIA-ME.txt` ganhou a explicação da linha no item 3 (Escrever o conteúdo).
- **Status:** Vigente.

---

### D-35 — Publicação da v008: linha de assinatura da folha de aprovação em toda a largura

- **Data:** 10/12/2026
- **Decisão:** publicado `ferramentas/template/tcc-v008.typ`, idêntica à v007 exceto no helper `folha-de-aprovacao`: o bloco de cada examinador passou de `#block(inset: (left: 8cm))` para `#block(width: 100%)`, de modo que a linha de assinatura vai de margem a margem. Nome e instituição do examinador continuam centralizados sob a linha, e o espaçamento entre assinaturas não mudou (`above` e `below` de 0,5 em).
- **Motivo:** pedido do professor em 10/12/2026, depois de comparar o PDF do grupo `Teste-Manual` (v003, template v007) com a figura 6 do manual: a linha de assinatura começava a 8 cm da margem esquerda. A identificação da folha de aprovação (natureza do trabalho, orientador, coorientador e "Aprovado em:") continua com recuo de 8 cm, conforme o texto da seção 5.2.5; só a banca mudou.
- **Divergência do manual:** o texto da p. 38 manda alinhar a banca "do meio da mancha para a direita"; a figura 6 (p. 39) mostra as linhas de margem a margem. A pedido do professor, vale a figura (seção 4, item 8).
- **Base normativa:** Manual SENAI-SP 2025, 5.2.5, figura 6 (p. 39).
- **Evidência:** T-23 (`docs/TESTES.md`); pasta-modelo compilada com a v008 (12 páginas, código 0, sem avisos) e grupo `Teste-Manual` compilado com a v008 (20 páginas, código 0), com `template-v008` nos metadados; páginas de aprovação renderizadas e medidas: as três linhas vão de 3,0 cm a 19,0 cm (margens), contra 11,0 cm a 19,0 cm na v007.
- **Status:** Vigente com ressalva (validação em TCC real pendente).

---

### D-36 — Epígrafe tratada como citação, com a obra no `.bib`

- **Data:** 10/12/2026
- **Decisão:** a epígrafe passa a citar a obra com `#cite`, em vez de receber o nome digitado: `autor: [#cite(<chave>, supplement: [p. NN])]`. O `autor:` é livre, então o template não mudou — a v008 continua válida. A obra precisa ter entrada em `referencias.bib`, que é o mesmo arquivo citado no texto; é o `#cite` que faz a referência completa aparecer na lista, porque o Typst lista apenas as obras citadas. A pasta-modelo passou a usar `#cite(<exemplo2025>, supplement: [p. NN])` como exemplo e o comentário do arquivo explica a ligação com o `.bib`.
- **Motivo:** pedido do professor em 10/12/2026: a epígrafe é uma citação e deve citar a fonte, inclusive na lista de referências. O modelo anterior mostrava só `autor: [SOBRENOME, ano]`, sem página e sem entrada obrigatória no `.bib`.
- **Base normativa:** Manual SENAI-SP 2025, 5.2.8 (p. 41) — citação textual "seguida da indicação da autoria", com a referência completa na lista de referências; o exemplo da p. 41 termina em "(Fragoso, 1996, p. 74)". NBR 10520:2023 para a citação direta com página.
- **Correções que entraram junto:** o `abstract.typ` recebeu a linha de orientação no fim do parágrafo único, como os demais arquivos, e o parâmetro voltou a `secao: "5.2.10"` (a linha tinha caído dentro dele e não era impressa); o `epigrafe.typ` ficou com o `p` dentro do `#box`, no caminho do arquivo.
- **Evidência:** T-24 (`docs/TESTES.md`); epígrafe do guia impressa como "(Moura, 2024, p. 27)" e a entrada correspondente na lista de referências, entre LIMA e SOUZA; entrada não citada não aparece na lista; chave inexistente interrompe a compilação com `error: citation key ... is not present in the bibliography`.
- **Complemento (14/12/2026):** a D-41 tornou a citação obrigatória no template: a v010 recebe `chave:` e `pagina:` e monta o `#cite`; o parâmetro `autor:` digitado à mão deixou de ser aceito.
- **Status:** Vigente.

---

### D-37 — Numeração hierárquica futura de pastas e arquivos editáveis

- **Data:** 10/12/2026
- **Decisão:** a estrutura da pasta-modelo deverá receber numeração hierárquica nos diretórios e nos arquivos que serão alterados pelos usuários, mantendo a ordem em que aparecem no trabalho. As pastas textuais deverão seguir este padrão: `02-textuais/01-introducao/`, `02-textuais/02-desenvolvimento/` e `02-textuais/03-conclusao/`.
- **Arquivos editáveis:** os arquivos deverão receber numeração compatível com sua posição e com a hierarquia da pasta. Exemplos: `01-01-capa.typ` para um arquivo da parte pré-textual e `02-01-01-introducao.typ` para o arquivo de introdução dentro de `02-textuais/01-introducao/`. Subelementos deverão continuar a numeração da hierarquia correspondente.
- **Objetivo:** tornar visível, pelo nome do arquivo e da pasta, a ordem de leitura e facilitar a localização dos arquivos que os alunos devem editar, sem depender apenas da ordem escrita nos `_include.typ`.
- **Implementação:** decisão para o futuro; **não renomear nem mover arquivos nesta tarefa**. Quando implementada, deverá atualizar os `_include.typ`, o `main.typ`, os caminhos de orientação, os scripts ou cópias que dependam dos nomes e a documentação, preservando a rastreabilidade dos grupos e dos PDFs existentes.
- **Base normativa:** decisão organizacional do professor; não altera as regras de formatação nem a estrutura normativa do TCC no Manual SENAI-SP 2025.
- **Status:** Vigente; implementada por D-39 em 11/12/2026.

---

### D-38 — Publicação do template v009 (figura referenciável por rótulo)

- **Data:** 11/12/2026
- **Decisão:** criada a versão `ferramentas/template/tcc-v009.typ`, sem editar a v008, com uma correção: `figura()` passou a devolver o próprio `figure(...)`, com o corpo em `align(center, block(width: largura, {...}))`, em vez de devolver `align(center, block(..., figure(...)))`. Assim o rótulo `<fig-...>` que o aluno escreve depois de `#figura(...)` fica preso ao `figure`, que é o elemento referenciável, e `@fig-...` funciona. O resto do template não mudou: o diff contra a v008 tem a primeira linha e o bloco do helper.
- **Motivo:** P-22. Na v008, `#figura(...) <fig-bancada>` parava a compilação com `error: cannot reference align`, porque a função devolvia `align(...)` e o rótulo se prendia a ele.
- **Base normativa:** Manual SENAI-SP 2025, 2.11 (p. 8) e 5.2.11 (p. 42) — a ilustração deve ser citada no texto antes de aparecer e entrar na lista de ilustrações; a referência cruzada é o recurso que mantém a numeração do texto e da legenda sincronizada quando outra figura entra no meio. Nenhuma regra de formatação mudou.
- **Evidência:** T-25 (`docs/TESTES.md`); teste negativo na v008 com `@fig-bancada` (`error: cannot reference align`); v009 compilando o mesmo trecho com "A Figura 1 mostra..."; página da figura idêntica à da v008 no caso de largura total (mesmo SHA-256 da renderização a 950 px); guia do teste com 25 páginas e `template-v009`, lista de ilustrações na ordem Quadro 1, Figura 1, Figura 2.
- **Ressalva:** com `largura` menor que 100%, a legenda ocupa a largura da mancha, enquanto a fonte acompanha o bloco da ilustração. Medição em figura de 60% (950 px): legenda de x=136 a 858, "Fonte:" a partir de x=281. Para conformidade estrita com 2.11, usar a figura na largura total (padrão); o guia e o `LEIA-ME.txt` ensinam o uso padrão.
- **Status:** Vigente com ressalva (validação em TCC real pendente).

---

### D-39 — Numeração hierárquica aplicada à pasta-modelo e ao guia de teste

- **Data:** 11/12/2026
- **Decisão:** implementada a D-37 em `modelo/` e em `test/TESTE-MANUAL-COMPLETO.md`, renomeando com `git mv` (para preservar o histórico) apenas os arquivos de conteúdo. `_include.typ`, `main.typ`, `dados.typ`, `referencias.bib`, `gerar-pdf.bat` e os `LEIA-ME.txt` das subpastas não receberam número. As pastas textuais passaram a `02-textuais/01-introducao/`, `02-textuais/02-desenvolvimento/` e `02-textuais/03-conclusao/`.
- **Numeração aplicada:** pré-textuais `01-01-capa.typ` a `01-14-sumario.typ`, na ordem do manual (capa, folha de rosto, errata, folha de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas de ilustrações, de tabelas, de abreviaturas e siglas, de símbolos e sumário); textuais `02-01-01-introducao.typ`, `02-02-01-referencial-teorico.typ` a `02-02-03-resultados-e-discussao.typ` e `02-03-01-consideracoes-finais.typ`; pós-textuais `03-01-referencias.typ` a `03-05-indice.typ`.
- **Escopo:** os grupos existentes não foram renomeados; o `grupos/Teste-Manual/` continua com os nomes antigos e o teste manual precisa ser refeito com um grupo criado a partir da pasta-modelo atual. Os outros grupos e o conteúdo preservado em `test/grupo-teste-completo/` também ficaram intactos.
- **Correção acessória:** os comentários de 11 arquivos da pasta-modelo que mandavam ativar o elemento no `main.typ` passaram a apontar o `_include.typ` da pasta, conforme D-32; não houve mudança de formatação nem de conteúdo do TCC.
- **Base normativa:** decisão organizacional do professor; não altera as regras do Manual SENAI-SP 2025 nem a estrutura normativa do TCC.
- **Evidência:** `modelo/` compilado com a `tcc-v009.typ` em 11/12/2026: código 0, sem avisos, 12 páginas e metadado `template-v009`; guia extraído e compilado com a mesma versão: código 0, 25 páginas e `template-v009`; `git status` mostra as renomeações como `R`/`RM`, sem exclusões de conteúdo.
- **Complemento (11/12/2026):** o `grupos/Teste-Manual/`, que ainda usava os nomes antigos, foi removido junto com os demais grupos em D-40. O teste manual pendente deve ser refeito com um grupo criado a partir da pasta-modelo numerada; o `grupos/T001-V009` é o grupo de referência.
- **Status:** Vigente.

---

### D-40 — `grupos/T001-V009` como grupo de teste de referência e remoção dos grupos antigos

- **Data:** 11/12/2026
- **Decisão:** adotar `grupos/T001-V009` como único grupo de teste de referência do projeto, criado a partir da pasta-modelo numerada (D-39) e compilado pelo fluxo oficial. Remover os grupos de teste anteriores `Grupo-Teste-01`, `Grupo-Teste-Completo`, `grupojosue` e `Teste-Manual`. A pasta-modelo passa a usar placeholders genéricos para escola e curso em `modelo/dados.typ` (`NOME DA ESCOLA (MAIUSCULO)` e `NOME DO CURSO (MAIUSCULO)`), e não mais os dados de um grupo específico.
- **Motivo:** o professor reorganizou o ambiente para o semestre e quer um grupo novo, coerente com a estrutura numerada da pasta-modelo, no lugar dos grupos de teste herdados de etapas anteriores. Os grupos antigos misturavam estruturas e nomes de arquivos anteriores a D-32/D-33/D-39 e não serviam mais como referência.
- **Preservação:** `Grupo-Teste-01`, `Grupo-Teste-Completo` e `grupojosue` continuam recuperáveis no commit `c94cacc`; o conteúdo fictício do `Grupo-Teste-Completo` também permanece em `test/grupo-teste-completo/`. O `Teste-Manual` não estava versionado e não é recuperável.
- **Evidência:** `grupos/` contém somente `T001-V009`; o grupo tem a mesma estrutura de `modelo/`, exceto `dados.typ`, com `tcc.typ` gerado da v009, `template-usado.txt` = `v009` e `saida/historico.txt` = `2026-12-11 16:42  TCC-T001-V009-v001.pdf  template v009  typst 0.15.1 (9dfd3a08)`; `saida/TCC-T001-V009-v001.pdf` tem 135.951 bytes, 12 páginas, metadado `template-v009` e SHA-256 `E871F3A9CB232F4B7F48E31B66219A74969221CD29228C018AA4FD8435F9F509`. Teste registrado como T-26 em `docs/TESTES.md`.
- **Base normativa:** decisão organizacional do professor; não altera as regras do Manual SENAI-SP 2025 nem a estrutura normativa do TCC.
- **Status:** Vigente.

---

### D-41 — Publicação do template v010: epígrafe exige citação do `referencias.bib`

- **Data:** 14/12/2026
- **Decisão:** publicar `ferramentas/template/tcc-v010.typ` sem editar a v009. O helper `epigrafe()` deixa de aceitar a autoria digitada à mão e passa a receber `chave:` (entrada do `referencias.bib`) e `pagina:`; o template monta o `#cite` com `supplement: [p. <página>]`, de modo que a obra entra obrigatoriamente na lista de referências. O parâmetro `autor:` continua declarado apenas para abortar a compilação com mensagem clara; `chave:` ou `pagina:` ausentes também abortam. A pasta-modelo, o item 3.5 do guia de teste e o backup `test/grupo-teste-completo/` foram atualizados para a nova chamada.
- **Motivo:** o professor autorizou a implementação da P-23 em 14/12/2026 e determinou que a autoria da epígrafe esteja obrigatoriamente nas referências. A D-36 havia corrigido apenas o exemplo da pasta-modelo; o parâmetro livre permitia compilar a epígrafe com a obra fora da lista, sem aviso.
- **Base normativa:** Manual SENAI-SP 2025, 2.6 (p. 6) e 5.2.8 (p. 41) — a epígrafe é citação textual seguida da indicação da autoria, com a referência completa na lista de referências; NBR 10520:2023 e NBR 6023:2025.
- **Compatibilidade:** grupos que continuam na v009 ou anterior não são afetados enquanto não trocarem de versão. Ao escolher a v010, uma epígrafe ativa com `autor:` precisa ser convertida para `chave:` e `pagina:`; a mensagem da compilação indica o formato.
- **Evidência:** T-27 (`docs/TESTES.md`): pasta-modelo com 12 páginas sem a epígrafe e 13 com ela, imprimindo "(Sobrenome, 2025, p. NN)" e a entrada correspondente em REFERÊNCIAS; backup completo com 29 páginas, "(Moreira, 2018, p. 23)" e a entrada MOREIRA; casos negativos (`autor:`, sem `chave:`, sem `pagina:` e chave inexistente) param com a mensagem esperada; metadado `template-v010` nos PDFs.
- **Status:** Vigente com ressalva (validação em documentos sintéticos; falta TCC real e máquina de aluno).

---

### D-42 — Publicação do template v011: epígrafe com autoria na coluna do texto e texto justificado

- **Data:** 14/12/2026
- **Decisão:** publicar `ferramentas/template/tcc-v011.typ` sem editar a v010. O helper `epigrafe()` mantém a posição do bloco (do meio da mancha gráfica até a margem direita, no pé da página, `inset: (left: 8cm)`) e altera só o interior: o texto passa a ser justificado (sai o `justify: false`) e a indicação da autoria deixa de ser empurrada para a direita por `#h(1fr)`; ela continua a citação na mesma frase (`#corpo #cite(...)`), quebrando entre palavras como texto corrido, e a citação fecha com ponto final. O `~` em `p.~#pagina` mantém "p." e o número juntos. O professor escolheu, em 14/12/2026, a continuação em vez da linha nova forçada.
- **Motivo:** esclarecimento do professor em 14/12/2026: a figura de 5.2.8 (p. 41) é um recorte, não uma página inteira, e as posições absolutas dentro dela não servem para medir a mancha. Não há divergência entre 2.6 e 5.2.8: vale a regra de 2.6 — epígrafe do meio da mancha à margem direita, na parte inferior. No recorte, a autoria aparece logo abaixo da citação, na mesma coluna esquerda do bloco, e as linhas da citação fecham todas no mesmo x (justificado). Na v010, a autoria era empurrada para a margem direita.
- **Base normativa:** Manual SENAI-SP 2025, 2.6 (p. 6) — posição da epígrafe — e 5.2.8 (p. 41) — citação textual seguida da indicação da autoria, com exemplo terminando em "(Fragoso, 1996, p. 74)."; 2.2/2.3 (texto justificado).
- **Correção de registro:** a P-24 havia sido aberta em 11/12/2026 como divergência entre 2.6 e 5.2.8, com base na leitura de que a figura mostrava a epígrafe começando à esquerda da mancha. Essa premissa foi afastada pelo professor; a P-24 foi reescrita e concluída com ressalva.
- **Compatibilidade:** a assinatura do helper não mudou em relação à v010 (`chave:`, `pagina:`, `autor:` recusado); só mudou o desenho do bloco. Grupos na v009 ou anterior precisam converter `autor:` para `chave:`/`pagina:` ao trocar de versão (D-41).
- **Evidência:** T-28 (`docs/TESTES.md`): pasta-modelo sem epígrafe com 12 páginas (134.546 bytes) e com epígrafe com 13 (136.723 bytes); autoria de x=625 a 908, na coluna esquerda do bloco (citação de x=624 a 1068, justificada); backup completo com 29 páginas (277.445 bytes) e "(Moreira, 2018, p. 23)."; sonda de epígrafe curta em 13 páginas; casos negativos (`autor:`, sem `chave:`, sem `pagina:`) param com a mensagem esperada.
- **Status:** Vigente com ressalva (validação em documentos sintéticos; falta TCC real e máquina de aluno; em epígrafe curta a citação pode quebrar entre o ano e a página).

---

### D-43 — Referências de dissertação/tese continuam pelo CSL ABNT (opção a da P-21)

- **Data:** 16/12/2026
- **Decisão:** manter o estilo CSL `associacao-brasileira-de-normas-tecnicas` em `#referencias()` para **todos** os tipos de referência, inclusive dissertação e tese — opção (a) da P-21. Não será criado CSL próprio do projeto (opção b) nem orientado o uso de `referencia-manual()` para dissertação/tese (opção c). Nenhuma versão nova do template é publicada: a `tcc-v011.typ` permanece a vigente, e o `.bib` continua sendo a única fonte das referências e das citações. O contorno já registrado em P-21 (preencher `type` e `publisher` na entrada do `.bib`) continua recomendado, porque resolve parte do texto da referência, mas não altera o estilo.
- **Motivo:** o professor decidiu em 16/12/2026 preservar o estilo ABNT em vez de usar o helper manual, após saber que a opção (c) não elimina o problema por si só: se a obra for citada por `@chave`, o CSL a lista automaticamente e a referência manual gera duplicata; para não duplicar, a citação daquela obra também teria de ser digitada à mão, perdendo o vínculo automático entre citação e referência. Com a opção (a), citação e referência de cada obra saem de uma única fonte (a entrada do `.bib`), sem duplicata, em ordem alfabética e com verificação de chave pelo Typst.
- **Base normativa:** Manual SENAI-SP 2025, seção 4 (pp. 21-30), em especial o exemplo 4.4 (p. 23) para trabalhos acadêmicos (dissertação/tese), e 5.4.1 (p. 47); NBR 6023:2025. Este registro mantém a divergência do CSL em relação ao exemplo 4.4 como **ressalva conhecida e aceita** pela decisão, sem declarar conformidade.
- **Divergências que permanecem na saída do CSL para tese/dissertação (aceitas):** falta o ano imediatamente após o título; o travessão entre o tipo e o local sai sem os espaços (`)—Porto Alegre` em vez de `) – Faculdade...`); a ordem local/instituição fica invertida em relação ao exemplo do manual. Evidência na entrada COELHO do teste T-29 (página 11 de `%TEMP%\opencode\p21-dup\png\pag-12.png`), comparada ao exemplo 4.4 (p. 23) do manual.
- **Efeito nos helpers manuais:** `anais()`, `patente()` e `referencia-manual()` continuam existindo (D-25) para os casos em que o gerador não formata o tipo; a decisão apenas não os usa para dissertação/tese. Para obra que use um desses helpers, a citação no texto continua sendo digitada manualmente e a entrada não deve ser citada por `@chave`, sob pena de duplicata.
- **Evidência:** T-29 (`docs/TESTES.md`): sonda com tese citada por `@coelho2009` e também impressa com `referencia-manual()` gerou duas entradas na lista (a do CSL e a manual) em 12 páginas; sonda com a citação digitada à mão e sem `@chave`, mantendo só `referencia-manual()`, gerou uma única entrada, mas sem vínculo automático. T-09 (`docs/TESTES.md`) registra a divergência de tese no CSL. Evidência em `%TEMP%\opencode\p21-dup\` e `p21-dup-var\`, área temporária, fora do repositório.
- **Status:** Vigente com ressalva (divergência de formatação de tese/dissertação em relação ao exemplo 4.4 do manual, aceita pelo professor; citações e demais tipos sem alteração).

---

### D-44 — Publicação do template v012: código inline e em bloco com legenda numerada, fonte, realce colorido, 10 pt e quebra entre páginas

- **Data:** 16/12/2026
- **Decisão:** publicar `ferramentas/template/tcc-v012.typ`, sem editar a v011, para atender ao pedido do professor de 16/12/2026 sobre código formatado no meio do texto. O template passa a oferecer:
  - **código inline** entre crases (`` `...` ``), na mesma linha do parágrafo, em fonte monoespaçada embutida do Typst (`DejaVu Sans Mono`) e 10 pt;
  - **bloco de código** pelo helper `#codigo(corpo, legenda: none, fonte: none, rotulo: none)`, com legenda numerada acima (`Código 1 – ...`) e fonte abaixo (`Fonte: ...`), ambas obrigatórias (a ausência de qualquer uma aborta a compilação com mensagem clara); o bloco é montado em `block(breakable: true)` com largura da mancha, alinhado à esquerda, sem recuo, em espaço simples e com permissão para continuar na página seguinte, sem repetir a legenda e com a fonte ao final; o `rotulo:` opcional recebe uma string (por exemplo `"cod-sensor"`) e permite citar o código no texto com `@cod-sensor`, imprimindo "Código N";
  - **realce de sintaxe colorido** do próprio Typst (linguagem informada depois das três crases, como `python`, `cpp` ou `javascript`);
  - **numeração independente** de códigos por `figure(kind: "codigo", supplement: [Código], numbering: "1", outlined: false)`, usada apenas para legenda, contagem e referência; a regra `show figure.where(kind: "codigo")` renderiza só a legenda, e o corpo fica fora do `figure` porque o `figure` nativo não quebra entre páginas e centraliza o corpo. O código não entra na lista de ilustrações (`outlined: false`).
  - O helper e as regras de formatação ficam no template, conforme D-02; o arquivo de conteúdo só recebe o texto e a chamada `#codigo(...)`. O uso foi documentado em `modelo/LEIA-ME.txt` (seção 4).
- **Motivo:** o professor definiu em 16/12/2026 os requisitos: (1) suportar inline e bloco; (2) legenda numerada e fonte obrigatórias; (3) realce colorido; (4) manter fonte monoespaçada embutida do Typst (sem arquivo novo); (5) tamanho 10 pt; (6) permitir que o bloco parta entre duas páginas.
- **Base normativa:** o Manual SENAI-SP 2025 não tem seção específica para código. Os parâmetros foram adotados por analogia com o manual: 10 pt nas exceções do texto (2.1, p. 3); legenda acima e fonte abaixo em 10 pt no padrão de ilustrações (2.11, pp. 8-9); numeração independente e referência no texto no padrão de ilustrações (2.11) e NBR 14724:2024; o código em si não é ilustração e não entra na lista de ilustrações. A decisão de usar monoespaçada embutida (DejaVu Sans Mono) em vez de Arial e de usar realce colorido é decisão do professor, registrada aqui como exceção deliberada, não como conformidade comprovada com o manual.
- **Evidência:** T-30 (`docs/TESTES.md`): compilação da v012 em `%TEMP%\opencode\codigo-v012\` (exit 0, 13 páginas, 161.064 bytes, fontes Arial e DejaVuSansMono embutidas, metadado `template-v012`, blocos com legenda e fonte, bloco longo quebrado entre as páginas 7 e 8, referências `@cod-...` e realce colorido); testes negativos em `codigo-neg-legenda\` e `codigo-neg-fonte\` (exit 1 com panic); regressão da pasta-modelo sem código em `codigo-modelo-reg\` e `codigo-modelo-v011\` (ambas 12 páginas, 134.546 bytes); teste de listagem curta em `%TEMP%\opencode\codigo-borda\` (exit 0, 13 páginas, 136.698 bytes; legenda e código movidos juntos para a página seguinte, sem legenda órfã). Áreas temporárias, fora do repositório; sem SHA-256 fixo porque o PDF do Typst não é reproduzível byte a byte.
- **Limitações e ressalvas:** o manual não tem seção de código, então a formatação adotada é decisão do projeto sujeita a confirmação institucional; a validação em TCC real e em máquina de aluno (P-10) continua pendente; o helper exige acrescentar `codigo` à linha `#import` do arquivo de conteúdo; o rótulo usa o parâmetro `rotulo: "..."` (sem `<...>` depois da chamada, porque o helper retorna um `block` quebrável e não um `figure` referenciável); o código inline entre crases não informa linguagem e, por isso, sai sem realce de sintaxe; a legenda não é repetida nas páginas de continuação.
- **Status:** Vigente com ressalva (manual sem seção específica para código; validação em TCC real e máquina de aluno pendentes; parâmetros definidos pelo professor em 16/12/2026).

---

### D-45 — Publicação do template v013: errata em negrito, listas, alinhamento de tabela, mínimo de palavras, helpers de resumo/abstract e de apêndice/anexo

- **Data:** 17/12/2026.
- **Decisão:** publicar `ferramentas/template/tcc-v013.typ`, sem editar a v012, para incorporar as anotações do professor no teste manual v002 e a revisão de 17/12/2026:
  - `errata()`: a primeira linha da tabela (cabeçalho) sai em negrito, com `show table.cell.where(y: 0): set text(weight: "bold")` restrito ao escopo do helper (P-26);
  - `lista-de-ilustracoes()` e `lista-de-tabelas()`: `v(1.5em)` após o título, igualando o espaço das outras listas (P-27);
  - `tabela()`: o corpo sai em `align(left, corpo)` e o `Fonte:` em `align(left, ...)` dentro de bloco de largura 100%, de modo que legenda (já alinhada à esquerda pela regra global de `figure.caption`), tabela e fonte comecem na mesma margem esquerda (P-28);
  - `bloco-resumo()`: passa a verificar também `minimo` (150) e interrompe com `panic` quando o texto tem menos que o mínimo, citando a seção do manual; `resumo()` e `abstract()` recebem `titulo:` opcional com padrão `[RESUMO]` e `[ABSTRACT]`; o alias `bloco-abstract()` usa título ABSTRACT e a seção 5.2.10 (P-29 e P-30);
  - `apendice(titulo)` e `anexo(titulo)`: helpers que executam `pagebreak()` e `heading(level: 1, numbering: none, titulo)` (P-32).
- **Motivo:** anotações do professor no teste manual v002 (17/12/2026) e decisão dele na revisão de 17/12/2026 (P-26 a P-32).
- **Base normativa:** Manual SENAI-SP 2025 — 5.2.9, item h (pp. 41-42) e 5.2.10 (p. 42) para os limites de 150 a 500 palavras do resumo e do abstract; 2.11 (p. 8) e 2.12 (pp. 9-10) para legenda e fonte de ilustrações e tabelas; 5.2.4 (p. 38) para a errata; 5.2.11 e 5.2.12 (pp. 42-43) para as listas; 5.4.3 (p. 47) e 5.4.4 (p. 48) para apêndice e anexo. O negrito do cabeçalho da errata e o espaçamento das listas vêm das anotações do professor e dos exemplos do manual, não de um texto normativo literal.
- **Evidência:** T-32 (`docs/TESTES.md`): guia v003 compilado com a v013 em `%TEMP%\opencode\guia-v003\out.pdf` (exit 0, log vazio, 27 páginas, 278.209 bytes, metadado `template-v013`, fontes Arial, DejaVuSansMono e NewCMMath-Book); 22 arquivos extraídos do guia, 7 testes negativos com exit 1 e sem PDF; errata na p. 3 com cabeçalho em negrito, listas nas pp. 10-11, notas na p. 17; modelo compilado em `%TEMP%\opencode\teste-v013\modelo-v013.pdf` (12 páginas, 138.053 bytes, `template-v013`). Áreas temporárias, fora do repositório; sem SHA-256 fixo porque o PDF do Typst não é reproduzível byte a byte.
- **Limitações e ressalvas:** validação em documento sintético; TCC real e máquina de aluno continuam pendentes (P-10). O índice automático (P-33) e a decisão do travessão (D-46) ficaram fora da v013. As três notas de rodapé são apenas teste de regressão (D-48).
- **Status:** Vigente com ressalva.

### D-46 — Travessão U+2013 mantido nas legendas e listas

- **Data:** 17/12/2026.
- **Decisão:** manter o travessão U+2013 (`–`, en dash) como separador das legendas e das entradas das listas de ilustrações e de tabelas — já usado em `figure.caption(separator: [ – ])` e em `lista-de-ilustracoes()`/`lista-de-tabelas()`. Nenhuma alteração de código foi feita na v013. Os títulos de apêndice e anexo escritos nos arquivos da pasta-modelo usam U+2014 (`—`, em dash) e foram mantidos como estavam. Anotação do professor: "O traço que é usado nas listas é esse mesmo? Não deveria ser um traço comum?".
- **Motivo:** decisão do professor em 17/12/2026, após a pergunta registrada nas anotações do teste manual v002.
- **Base normativa:** escolha tipográfica do projeto; o manual não prescreve o código do travessão (a conferência do exemplos do manual permanece no teste manual).
- **Evidência:** T-32 (`docs/TESTES.md`) observou o U+2013 nas entradas das listas (pp. 10-11 do PDF do guia v003); código nos helpers da v013.
- **Status:** Vigente.

### D-47 — Índice automático adiado para a v014

- **Data:** 17/12/2026.
- **Decisão:** não implementar o índice automático na v013; o professor decidiu tratá-lo na v014 (P-33). A ideia registrada nas anotações é marcar o texto com comandos como `#indiceInicial('codigoarduino')`, `#indiceFinal('codigoarduino')`, `#indice('massatestes')` e `#entradaIndice('codigoarduino', 'Código de Arduino gerado para o sistema')`, gerando entradas com título e intervalo/lista de páginas. Até a v014, o índice continua sendo a tabela digitada à mão em `modelo/03-pos-textuais/03-05-indice.typ`.
- **Motivo:** decisão do professor em 17/12/2026, registrada nas anotações do teste manual v002 (linhas 65-84).
- **Base normativa:** Manual SENAI-SP 2025, 2.5 (p. 6) e figura 2 (p. 32), que preveem o índice como elemento pós-textual opcional; NBR 6034:2004 para índice.
- **Evidência:** anotações em `grupos/Teste-Manual/anotacoes sobre o teste.txt` (linhas 65-84); item 5.6 do guia v003 registra que o índice ainda é manual e aponta a v014.
- **Status:** Vigente (P-33 pendente).

### D-48 — P-35 encerrada sem defeito; teste com três notas na mesma página

- **Data:** 17/12/2026.
- **Decisão:** não alterar o template por causa da anotação sobre notas de rodapé múltiplas na mesma página. O professor considerou em 17/12/2026 que provavelmente se enganou e que o comportamento não é defeito. O item 4.3 do guia v003 passou a ter três notas de tamanhos diferentes no mesmo parágrafo (curta, média e longa), para servir de teste de regressão (P-35).
- **Motivo:** anotação do professor no teste manual v002 ("Quando se adiciona uma única nota ela sai correta mas ao adicionar mais de uma nota na mesma pagina elas não saem corretas. O filete deveria subir e a nota adicionada na mesma página.") e esclarecimento posterior em 17/12/2026.
- **Base normativa:** Manual SENAI-SP 2025, 2.7 (pp. 6-7) — notas de rodapé em fonte 10, espaço simples, filete e numeração sequencial.
- **Evidência:** T-32 (`docs/TESTES.md`): no PDF do guia v003, as notas 3, 4 e 5 saem na mesma página (p. 17), em fonte 10, com filete e alinhamento pela segunda linha; a nota longa quebra em três linhas; `%TEMP%\opencode\guia-v003\png\pag-17.png` e `zoom-p17-notas.png`.
- **Status:** Vigente (P-35 concluída sem alteração de código).

### D-49 — Guia de teste manual v003 e CSV próprio

- **Data:** 17/12/2026.
- **Decisão:** publicar `test/TESTE-MANUAL-COMPLETO-v003.md` e `test/RESULTADO-TESTE-MANUAL-COMPLETO-v003.csv`, preservando `TESTE-MANUAL-COMPLETO-v002.md` e o `RESULTADO-TESTE-MANUAL-COMPLETO-v002.csv` preenchido pelo professor. A v003:
  - preenche o `referencias.bib` no item 2.1, antes de qualquer citação (seis entradas), e transforma o 5.1 em conferência sem segundo bloco;
  - marca os blocos negativos com `// TESTE NEGATIVO` (4 de epígrafe, 2 de resumo, 1 de abstract), com os textos dos testes de 100/550 palavras do resumo e 130 do abstract;
  - amplia o 4.3 (todos os níveis, `@souza2019`, `@inmetro2022`, `@lima2021[p. 34]`, `apud`, INMETRO por extenso, três notas), copia as imagens no 4.7 com `Copy-Item` e confere as figuras na lista de ilustrações, reescreve o 5.3 e usa `#apendice`/`#anexo` no 5.4/5.5;
  - atualiza o Passo 6 para a v013, o Passo 7 para três colunas e os itens de todas as tabelas para frases descritivas; o CSV tem 143 itens (144 linhas com o cabeçalho), colunas `Passo;Item;Conferir;Resultado;Observação`, UTF-8 com BOM, com `Resultado` e `Observação` vazios.
- **Motivo:** anotações do professor no teste manual v002 (referências antes das citações, testes negativos, itens descritivos, 5.3 mais claro) e necessidade de acompanhar a v013.
- **Base normativa:** o guia segue o Manual SENAI-SP 2025; cada item cita a seção/página quando aplicável.
- **Evidência:** T-32 (`docs/TESTES.md`): 22 arquivos escritos na extração (22 destinos únicos), 7 blocos negativos e 4 blocos ignorados de propósito, 0 órfãos; CSV com 143 itens conferidos contra o guia (0 divergências, 0 linhas fora de 5 colunas); 27 páginas, 278.209 bytes, `template-v013`.
- **Status:** Vigente.

### D-50 — Pasta-modelo atualizada para os helpers da v013 e para anais/patente ativos

- **Data:** 17/12/2026.
- **Decisão:** atualizar a pasta-modelo `modelo/` para usar os recursos da v013:
  - `01-pre-textuais/01-08-resumo.typ` e `01-09-abstract.typ` passam a usar `#resumo(...)` e `#abstract(...)` com textos de exemplo expandidos (165 e 156 palavras; com a linha de orientação D-34, o Typst conta 174 e 165) e comentários sobre os limites de 150 a 500 palavras;
  - `03-pos-textuais/03-01-referencias.typ` passa a importar `referencias, anais, patente` e traz chamadas ativas a `#anais` (CID) e `#patente` (SILVA), depois de `#referencias("referencias.bib")`, para os dois tipos aparecerem no PDF;
  - `03-pos-textuais/03-03-apendice.typ` e `03-04-anexo.typ` passam a usar `#apendice(...)` e `#anexo(...)`;
  - `modelo/LEIA-ME.txt` documenta os helpers, os limites e o import.
- **Motivo:** alinhar a pasta-modelo à v013 (P-26 a P-32) e atender à anotação "Anais e patentes não apareceram no documento", sem deixar os grupos novos expostos a chamadas manuais com `#pagebreak()`/`#heading`.
- **Base normativa:** Manual SENAI-SP 2025, 4.6 (p. 25) e 4.7 (p. 26) para anais e patente; 5.2.9 (pp. 41-42) e 5.2.10 (p. 42) para resumo e abstract; 5.4.3 (p. 47) e 5.4.4 (p. 48) para apêndice e anexo.
- **Evidência:** `modelo/` compilado com a v013 em `%TEMP%\opencode\teste-v013\modelo-v013.pdf` (12 páginas, 138.053 bytes, `template-v013`); a extração do guia v003 (T-32) grava as versões dos arquivos de modelo e compila sem avisos; as entradas CID e SILVA saem na p. 23 do PDF do guia.
- **Limitações e ressalvas:** a ordem alfabética das entradas manuais (`#anais`/`#patente`) continua pendente de validação em TCC real (P-06); os grupos já criados continuam na versão que escolheram (não são migrados automaticamente).
- **Status:** Vigente.

---

## 4. Divergências e interpretações registradas

| # | Origem | Divergência | Interpretação adotada | Status |
|---|---|---|---|---|
| 1 | Manual, 2.4 (p. 5) × figura da p. 45 | A seção manda o sumário repetir o destaque do texto; a figura mostra níveis 3 a 5 sem espelhamento | Vale a seção 2.4 (D-09) | Vigente |
| 2 | Manual, 2.8 (p. 7) × prática comum em Word | Contagem começa na folha de rosto, não na capa | Vale o manual (D-05) | Vigente |
| 3 | NBR 6024:2012, 4.1 j) | A norma exige hierarquia tipográfica, mas deixa livres os recursos de destaque | Adotados maiúsculas, negrito, itálico e sublinhado (D-04) | Vigente |
| 4 | NBR 6027:2012, 5.2 | Títulos do sumário alinhados pelo indicativo mais extenso | Coluna fixa de 4 em; ressalva com 10+ seções primárias (D-08) | Vigente com ressalva |
| 5 | Manual, 2.11 (pp. 8-9) × template v001 | A fonte e a legenda de ilustrações/tabelas devem acompanhar as margens da ilustração; a v001 centralizava a fonte | Corrigido na v002 (D-24) | Vigente |
| 6 | Manual, 5.2.5 (pp. 38-39) × figura 6 | A figura omite a data de aprovação, que o texto exige | Vale o texto; template mantém "Aprovado em:" | Vigente |
| 7 | Manual, 2.4 (p. 5) × figura da p. 45 | Reafirmação de D-09 para as figuras pré-textuais: prevalece a seção 2.4 sobre a figura | Vale a seção 2.4 (D-09, D-23) | Vigente |
| 8 | Manual, 5.2.5, texto (p. 38) × figura 6 (p. 39) | O texto manda alinhar a banca "do meio da mancha para a direita"; a figura 6 mostra as linhas de assinatura de margem a margem | Vale a figura 6, a pedido do professor (D-35); a identificação mantém o recuo de 8 cm | Vigente |

---

## 5. Lacunas que este registro não resolve

Não são decisões: são assuntos abertos, detalhados em `docs/PENDENCIAS.md`.

- Acervo de `docs/` completo: manual SENAI-SP 2025 e as onze normas (ABNT + IBGE de apresentação tabular). A formatação de tabelas (2.12) deve ser conferida contra a norma IBGE recém-incluída.
- O índice automático a partir do texto está adiado para a v014 (P-33, D-47); até lá o índice é digitado à mão. A validação em TCC real e em máquina de aluno continua pendente (P-10), assim como a ordem alfabética das entradas manuais de anais/patente (P-06).
- O template não foi comparado visualmente com todas as figuras do manual (figuras 2 e 4 ainda pendentes; figuras 1, 3, 5 e 6 comparadas em D-23).
- O ambiente só foi testado nesta máquina.

---

## 6. Histórico deste documento

| Data | Alteração | Responsável |
|---|---|---|
| 12/11/2026 | Criação, com D-01 a D-14 | Sessão de trabalho autorizada pelo professor |
| 16/11/2026 | D-06 marcada como substituída; inclusão de D-15 a D-17 (template versionado, criação de grupo por BAT, `tcc.typ` versionado) | Sessão de trabalho autorizada pelo professor |
| 23/11/2026 | D-09 confirmada como Vigente; inclusão de D-18 a D-21 (elementos opcionais na pasta-modelo, lombada não oferecida, binário e fontes no Git, registro de testes) | Sessão de trabalho autorizada pelo professor |
| 23/11/2026 | Inclusão de D-22 (sem registro escrito da licença das fontes por enquanto) | Sessão de trabalho autorizada pelo professor |
| 23/11/2026 | Inclusão de D-23 (P-01 concluído para figuras pré-textuais) e D-24 (publicação da v002); atualização de PENDENCIAS.md e TESTES.md | Sessão de trabalho autorizada pelo professor |
| 23/11/2026 | Inclusão de D-25 (helpers de referência manual na v003) e D-26 (helpers dos elementos opcionais na v004) | Sessão de trabalho autorizada pelo professor |
| 26/11/2026 | Inclusão de D-27 (publicação da v005: sumário, contagem de palavras, recuo, citação e nota) e D-28 (sistema autor-data); atualização de PENDENCIAS.md e TESTES.md | Sessão de trabalho autorizada pelo professor |
| 01/12/2026 | Inclusão de D-29 (publicação da v006: fonte de figuras/tabelas na margem e mensagem do abstract); atualização de PENDENCIAS.md e TESTES.md | Sessão de trabalho autorizada pelo professor |
| 01/12/2026 | Inclusão de D-30 (publicação da v007: listas em ordem, folha de aprovação adaptável, tabela sem justificar, autor único) e D-31 (errata do modelo sem página em branco); atualização de PENDENCIAS.md e TESTES.md | Sessão de trabalho autorizada pelo professor |
| 01/12/2026 | Inclusão de D-32 (nova estrutura da pasta-modelo com include.typ por pasta); atualização de AGENTS.md, modelo/LEIA-ME.txt e TESTES.md | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Recriação do grupo `Grupo-Teste-Completo` pelo criar-grupo.bat, com o conteúdo de `test/grupo-teste-completo/`, compilado na v007 (T-20); atualização de AGENTS.md e TESTES.md, sem decisão nova | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de D-33 (arquivos de include renomeados para `_include.typ`); atualização de AGENTS.md, modelo/LEIA-ME.txt, guia de teste manual e backup do grupo | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de D-34 (texto de orientação com o caminho do próprio arquivo) e T-22; atualização de AGENTS.md e modelo/LEIA-ME.txt | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de D-35 (publicação da v008 com a linha de assinatura em toda a largura) e T-23; divergência entre o texto da p. 38 e a figura 6 registrada na seção 4; completadas no quadro-resumo as linhas D-30 a D-35, que faltavam | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de D-36 (epígrafe como citação, com a obra no `.bib`) e T-24; correção do `abstract.typ` e do `epigrafe.typ` da pasta-modelo | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de D-37 (numeração hierárquica futura de pastas e arquivos editáveis); implementação deliberadamente não realizada | Sessão de trabalho autorizada pelo professor |
| 11/12/2026 | Inclusão de D-38 (publicação da v009 com a figura referenciável por rótulo, P-22) e T-25; atualização do guia de teste manual e do `LEIA-ME.txt` da pasta-modelo | Sessão de trabalho autorizada pelo professor |
| 11/12/2026 | Inclusão de D-39 (numeração hierárquica aplicada à pasta-modelo e ao guia, implementando D-37); correção dos comentários que apontavam o `main.typ` para ativação de elementos | Sessão de trabalho autorizada pelo professor |
| 11/12/2026 | Inclusão de D-40 (`grupos/T001-V009` como grupo de referência, remoção dos grupos antigos e placeholders em `modelo/dados.typ`); complemento em D-39 sobre a remoção do `Teste-Manual`; atualização de AGENTS.md, PENDENCIAS.md e TESTES.md | Sessão de trabalho autorizada pelo professor |
| 14/12/2026 | Inclusão de D-41 (publicação da v010: epígrafe exige `chave:`/`pagina:` e monta o `#cite`; `autor:` recusado) e T-27; complemento em D-36; atualização de `modelo/`, guia de teste, backup e registros | Sessão de trabalho autorizada pelo professor |
| 14/12/2026 | Inclusão de D-42 (publicação da v011: epígrafe com a autoria continuando a citação na coluna do texto e texto justificado; esclarecimento do professor sobre o recorte da figura de 5.2.8) e T-28; P-24 reescrita e concluída com ressalva | Sessão de trabalho autorizada pelo professor |
| 16/12/2026 | Inclusão de D-43 (referências de dissertação/tese continuam pelo CSL ABNT, opção a da P-21) e T-29; P-21 concluída com ressalva | Sessão de trabalho autorizada pelo professor |
| 16/12/2026 | Inclusão de D-44 (publicação da v012: código inline e em bloco com legenda, fonte, realce colorido, 10 pt e quebra entre páginas) e T-30; P-25 acrescentada e concluída com ressalva; atualização de AGENTS.md, `modelo/LEIA-ME.txt` e registros | Sessão de trabalho autorizada pelo professor |
| 17/12/2026 | Inclusão de D-45 (publicação da v013: errata em negrito, espaçamento das listas, alinhamento de legenda/fonte/tabela, mínimo de 150 palavras, título opcional e `bloco-abstract`, helpers `apendice`/`anexo`), D-46 (travessão U+2013 mantido), D-47 (índice automático adiado para a v014), D-48 (P-35 encerrada sem defeito), D-49 (guia e CSV v003) e D-50 (pasta-modelo atualizada); inclusão de P-26 a P-36 e T-31/T-32; atualização de PENDENCIAS.md, TESTES.md e AGENTS.md | Sessão de trabalho autorizada pelo professor |
