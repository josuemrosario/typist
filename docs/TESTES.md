# Registro de testes — Projeto Typist

**Criado em:** 23/11/2026
**Objetivo:** registrar, de forma verificável, os testes já executados no ambiente do TCC, com o que foi testado, como, o resultado esperado e o observado.
**Base:** `AGENTS.md`, seções 6 e 8; decisão D-21 de `docs/DECISOES.md`.

---

## 1. Como ler

- Cada teste tem identificador (`T-nn`), data, objetivo, ambiente, entradas, comando, resultado esperado, resultado observado, evidência, limitações e status.
- **Status possíveis:** Aprovado, Aprovado com ressalva, Reprovado, Pendente.
- Este arquivo **não substitui a evidência**: o PDF, a captura, o hash ou o log é que comprovam o resultado. Quando a evidência não está no repositório, isso é dito no próprio teste.
- Teste sem artefato verificável fica **Pendente**, mesmo que a execução pareça ter dado certo (`AGENTS.md`, seção 8).
- Este registro não declara conformidade do template com o manual. A comparação visual com as figuras do manual avançou para as figuras pré-textuais (P-01, T-08); as figuras 2 e 4 permanecem pendentes.

## 2. Ambiente de referência

| Item | Valor |
|---|---|
| Sistema operacional | Windows 11 (Microsoft Windows NT 10.0.22621.0) |
| Compilador | `ferramentas\typst.exe` — typst 0.15.1 (9dfd3a08) |
| Fontes | `ferramentas/fontes/` (arial.ttf, arialbd.ttf, ariali.ttf, arialbi.ttf), usadas com `--font-path` e `--ignore-system-fonts` |
| Template de referência | `ferramentas/template/tcc-v001.typ` |
| Último commit antes dos testes de 23/11/2026 | `847f1c6` |

## 3. Índice dos testes

| ID | Data | Assunto | Status |
|---|---|---|---|
| T-01 | 16/11/2026 | Menu de versões do `gerar-pdf.bat` | Aprovado com ressalva |
| T-02 | 16/11/2026 | Criação de grupo por `administracao/criar-grupo.bat` | Aprovado |
| T-03 | 16/11/2026 | Diagnóstico `administracao/verificar-ambiente.bat` | Aprovado |
| T-04 | 16/11/2026 | Equivalência de layout: PDF v004 (template anterior) × v005 (template v001) | Aprovado com ressalva |
| T-05 | 23/11/2026 | Pasta-modelo com os includes opcionais comentados não altera o PDF | Aprovado |
| T-06 | 23/11/2026 | Pasta-modelo com todos os elementos opcionais ativos | Aprovado com ressalva |
| T-07 | 23/11/2026 | Dois grupos independentes, sem vazamento de conteúdo (P-16) | Aprovado com ressalva |
| T-08 | 23/11/2026 | Comparação visual com as figuras do manual (P-01) | Aprovado com ressalva |
| T-09 | 23/11/2026 | Referências: tipos usados pelos alunos (P-06) | Aprovado com ressalva |
| T-10 | 23/11/2026 | Folha de aprovação e publicação da v002 (P-03, P-19) | Aprovado com ressalva |
| T-11 | 23/11/2026 | Helpers de referência manual (anais e patente) na v003 (P-06) | Aprovado com ressalva |
| T-12 | 23/11/2026 | Helpers dos elementos opcionais na v004 (P-20) | Aprovado com ressalva |
| T-13 | 26/11/2026 | Sumário com 11 seções primárias e indicativo de nível 5 (P-05) | Aprovado com ressalva |
| T-14 | 26/11/2026 | Contagem de palavras do resumo e do abstract (P-04) | Aprovado |
| T-15 | 26/11/2026 | Citações e notas conforme o manual (P-07) | Aprovado com ressalva |
| T-16 | 01/12/2026 | Listas de ilustrações e de tabelas com figura, tabela e quadro (T-06) | Aprovado com ressalva |
| T-17 | 01/12/2026 | Fonte de figuras/tabelas na margem e mensagem do abstract (P-01, P-04) | Aprovado |
| T-18 | 01/12/2026 | Grupo de teste completo com todos os elementos e publicação da v007 (P-20) | Aprovado com ressalva |
| T-19 | 01/12/2026 | Nova estrutura da pasta-modelo com `include.typ` por pasta (D-32) | Aprovado com ressalva |
| T-20 | 01/12/2026 | Grupo de teste completo recriado pelo `criar-grupo.bat` e compilado pelo `gerar-pdf.bat` | Aprovado com ressalva |
| T-21 | 10/12/2026 | Arquivos de include renomeados para `_include.typ` (D-33) | Aprovado com ressalva |
| T-22 | 10/12/2026 | Texto de orientação com o caminho do próprio arquivo (D-34) | Aprovado com ressalva |
| T-23 | 10/12/2026 | Linha de assinatura da folha de aprovação em toda a largura (D-35) | Aprovado com ressalva |
| T-24 | 10/12/2026 | Epígrafe com autoria, ano e página, e a obra na lista de referências (D-36) | Aprovado |
| T-25 | 11/12/2026 | Figura referenciável por rótulo (v009, P-22) | Aprovado com ressalva |
| T-26 | 11/12/2026 | Grupo de referência `T001-V009` criado a partir da pasta-modelo numerada e compilado na v009 (D-40) | Aprovado com ressalva |
| T-27 | 14/12/2026 | Epígrafe exige citação do `referencias.bib` na v010 (P-23, D-41) | Aprovado com ressalva |
| T-28 | 14/12/2026 | Epígrafe com autoria na coluna do texto e texto justificado na v011 (P-24, D-42) | Aprovado com ressalva |
| T-29 | 16/12/2026 | Referência manual de tese junto com o CSL ABNT: duplicata ao citar por `@chave` (P-21, D-43) | Aprovado com ressalva |
| T-30 | 16/12/2026 | Código inline e em bloco com legenda, fonte, realce colorido, 10 pt e quebra entre páginas na v012 (P-25, D-44) | Aprovado com ressalva |
| T-31 | 17/12/2026 | Análise do teste manual v002 e das anotações do professor (P-26 a P-36, D-45 a D-50) | Aprovado com ressalva |
| T-32 | 17/12/2026 | Validação técnica da v013, da pasta-modelo e do guia v003 (incluindo 7 testes negativos) | Aprovado com ressalva |

---

## 4. Testes

### T-01 — Menu de versões do `gerar-pdf.bat`

- **Data:** 16/11/2026.
- **Objetivo:** conferir que o aluno consegue escolher a versão do template na compilação e que o script trata entradas inválidas sem compilar errado.
- **Ambiente:** Windows 11; typst 0.15.1; área isolada com duas versões do template (`tcc-v001.typ` e uma `tcc-v002.typ` de teste que só mudava o cabeçalho).
- **Entradas:** chamadas ao `gerar-pdf.bat` com número da lista, código `v002`, Enter e entradas inválidas.
- **Resultado esperado:** escolha aplicada; Enter mantém a versão anterior; padrão na versão de número mais alto na primeira compilação; entrada inválida repete a pergunta até 5 vezes e aborta com código 1; pasta `template` ausente e bloqueio existente abortam.
- **Resultado observado:** os 12 cenários previstos se comportaram como esperado, incluindo o aborto com código 1 depois de cinco tentativas e o aviso quando a versão escolhida foi removida.
- **Evidência:** descrição dos cenários em D-15 (`docs/DECISOES.md`). O log da execução não foi anexado ao repositório.
- **Limitações:** teste em área isolada, com uma versão de teste; o ciclo com uma correção real de formatação continua pendente (P-19).
- **Status:** Aprovado com ressalva.

### T-02 — Criação de grupo por `administracao/criar-grupo.bat`

- **Data:** 16/11/2026.
- **Objetivo:** conferir que o professor cria a pasta do grupo a partir da pasta-modelo, com nome validado, sem `tcc.typ` e sem conteúdo de outro grupo.
- **Ambiente:** Windows 11; typst 0.15.1; `modelo/` do commit `847f1c6`.
- **Entradas:** nome `Grupo-Teste-01`; depois um nome inválido e um nome já existente.
- **Resultado esperado:** a pasta `grupos/Grupo-Teste-01` é criada com `main.typ`, `gerar-pdf.bat`, `dados.typ`, `referencias.bib` e as subpastas, sem `tcc.typ`; nome inválido e pasta existente são recusados.
- **Resultado observado:** a pasta foi criada como esperado; a compilação no grupo gerou `saida/TCC-Grupo-Teste-01-v001.pdf`, com `template-usado.txt` e `saida/historico.txt`; os casos inválidos foram recusados pelo próprio script.
- **Evidência:** D-16 (`docs/DECISOES.md`); `grupos/Grupo-Teste-01/` no repositório (removido em 11/12/2026 por D-40; recuperável no commit `c94cacc`).
- **Limitações:** executado pela equipe técnica, que conhece o mecanismo; o professor ainda não repetiu o fluxo seguindo só o `LEIA-ME` (P-15). O grupo criado foi removido em 11/12/2026 (D-40), substituído por `T001-V009` (T-26).
- **Status:** Aprovado.

### T-03 — Diagnóstico `administracao/verificar-ambiente.bat`

- **Data:** 16/11/2026.
- **Objetivo:** conferir que o diagnóstico encontra os itens do ambiente atual e acusa falta de arquivos essenciais.
- **Ambiente:** Windows 11; typst 0.15.1.
- **Comando:** `administracao\verificar-ambiente.bat`.
- **Resultado esperado:** código 0 com `[OK]` em todos os itens no ambiente completo; código 1 com `[FALHA]` quando falta arquivo essencial.
- **Resultado observado:** no ambiente atual, todos os itens com `[OK]` e código 0; no teste negativo, com um grupo vazio, código 1 com `[FALHA] main.typ ausente` e `[FALHA] gerar-pdf.bat ausente`.
- **Evidência:** P-12 (`docs/PENDENCIAS.md`). A saída dos dois testes não foi anexada ao repositório.
- **Limitações:** o teste negativo usou um grupo vazio criado para isso; não cobre rede/UNC (P-11).
- **Status:** Aprovado.

### T-04 — Equivalência de layout: PDF v004 (template anterior) × v005 (template v001)

- **Data:** 16/11/2026.
- **Objetivo:** conferir que a troca do template único pelo template versionado não alterou o layout do trabalho de teste.
- **Ambiente:** Windows 11; typst 0.15.1; PDFs do grupo de teste anterior (recuperáveis no commit `5e746e2`).
- **Entradas:** `TCC-Grupo-Teste-Geral-v004.pdf` (template anterior) e `v005` (template v001), com o mesmo conteúdo.
- **Resultado esperado:** mesmo número de páginas, mesmo tamanho de página e mesmas fontes incorporadas.
- **Resultado observado:** 12 páginas nos dois; A4 de 595,2756 × 841,8898 pt; mesmas fontes incorporadas.
- **Evidência:** D-15 (`docs/DECISOES.md`). Os PDFs continuam recuperáveis no commit `5e746e2`.
- **Limitações:** comparação de propriedades, não visual; a comparação com as figuras do manual continua pendente (P-01).
- **Status:** Aprovado com ressalva.

### T-05 — Pasta-modelo com os includes opcionais comentados não altera o PDF

- **Data:** 23/11/2026.
- **Objetivo:** garantir que a inclusão dos arquivos opcionais em `modelo/` (D-18), com os `#include` comentados, não muda o PDF de quem não usa nenhum elemento opcional.
- **Ambiente:** Windows 11; typst 0.15.1; `ferramentas/template/tcc-v001.typ` copiado para `tcc.typ` dentro da cópia.
- **Entradas:** duas cópias de `modelo/` em área temporária, uma com o `main.typ` do commit `847f1c6` e outra com o `main.typ` novo; o restante idêntico.
- **Comando (por cópia):**

  ```
  ferramentas\typst.exe compile <copia>\main.typ <copia>\pg-{0p}.png --root <copia> --font-path ferramentas\fontes --ignore-system-fonts --input "versao-template=v001" --ppi 70
  ```

- **Resultado esperado:** mesmo número de páginas e páginas renderizadas idênticas.
- **Resultado observado:** 10 páginas nas duas cópias, sem avisos; as 10 imagens PNG com SHA-256 iguais (`Compare-Object` sem diferenças).
- **Evidência:** execução de 23/11/2026 nesta máquina; as imagens ficam em `%TEMP%\opencode\p02-padrao` (cópia nova) e `%TEMP%\opencode\p02-head` (cópia com o `main.typ` do commit `847f1c6`). O comando acima regenera as duas.
- **Limitações:** as imagens são temporárias e não estão no repositório; o teste compara renderização, não propriedades do PDF.
- **Status:** Aprovado.

### T-06 — Pasta-modelo com todos os elementos opcionais ativos

- **Data:** 23/11/2026.
- **Objetivo:** conferir que os 12 arquivos opcionais compilam juntos, na ordem do manual, com os títulos formatados e o sumário coerente.
- **Ambiente:** Windows 11; typst 0.15.1; `tcc-v001.typ` copiado para `tcc.typ` na cópia temporária.
- **Entradas:** cópia de `modelo/` com todos os `#include` opcionais descomentados (errata; dedicatória, agradecimentos, epígrafe; listas de ilustrações, tabelas, abreviaturas e siglas, símbolos; glossário, apêndice, anexo, índice).
- **Comando:**

  ```
  ferramentas\typst.exe compile <copia>\main.typ <copia>\pg-{0p}.png --root <copia> --font-path ferramentas\fontes --ignore-system-fonts --input "versao-template=v001" --ppi 70
  ```

- **Resultado esperado:** compilação sem avisos; um elemento por página, na ordem do manual; elementos pré-textuais sem número de página e fora do sumário; elementos pós-textuais numerados e listados no sumário.
- **Resultado observado:** compilação sem avisos, código 0, 22 páginas. Conferência visual das páginas renderizadas:
  - ERRATA: título centralizado, sem número de página (pré-textual);
  - DEDICATÓRIA e EPÍGRAFE: sem título, texto na parte inferior, começando no meio da mancha gráfica e indo até a margem direita;
  - LISTA DE ILUSTRAÇÕES e demais listas: título centralizado em maiúsculas e negrito, sem número de página;
  - SUMÁRIO: lista REFERÊNCIAS, GLOSSÁRIO, APÊNDICE A — TÍTULO DO APÊNDICE, ANEXO A — TÍTULO DO ANEXO e ÍNDICE, com os números de página 17 a 21;
  - APÊNDICE e ÍNDICE: título centralizado, com número de página no canto superior direito (pós-textual).
- **Evidência:** execução de 23/11/2026; imagens em `%TEMP%\opencode\p02` (pg-01 a pg-22). SHA-256 de duas páginas conferidas: `pg-05.png` (dedicatória) `65BEEE492703048AD42A1FE1C889191EED491B84DEE0D65381479426BC73151F` e `pg-14.png` (sumário) `021090B7E29E244C50CAE63BE179950A98B9ACEC48B797463435E011E2663190`. O comando acima regenera as imagens.
- **Limitações:** (1) as imagens são temporárias e não estão no repositório; (2) não havia figuras, tabelas nem quadros no documento de teste, então as listas de ilustrações e de tabelas saíram só com o título — o preenchimento automático dessas listas não foi testado; (3) as ressalvas de formatação registradas em D-18 (travessão nas listas, recuo do glossário, tabela da errata) continuam valendo.
- **Status:** Aprovado com ressalva.

---

### T-07 — Dois grupos independentes, sem vazamento de conteúdo (P-16)

- **Data:** 23/11/2026.
- **Objetivo:** verificar que grupos criados a partir da pasta-modelo não compartilham conteúdo, versão do template ou PDF, e que o compilador não vaza dados entre grupos.
- **Ambiente:** Windows 11; typst 0.15.1; cópia isolada do projeto em `%TEMP%\opencode\p16` (sem `.git`).
- **Entradas:** dois grupos criados por `administracao/criar-grupo.bat` (`Grupo-Alfa` e `Grupo-Beta`), com `dados.typ` distintos e marcadores exclusivos no `02-textuais/introducao.typ` (`ALFA-9F3K` e `BETA-7Q2M`).
- **Comando:**
  ```
  echo Grupo-Alfa | administracao\criar-grupo.bat
  echo Grupo-Beta  | administracao\criar-grupo.bat
  echo. | grupos\Grupo-Alfa\gerar-pdf.bat
  echo. | grupos\Grupo-Beta\gerar-pdf.bat
  ```
- **Resultado esperado:** dois PDFs distintos, sem texto de um grupo no outro; `template-usado.txt` e `saida/historico.txt` corretos por grupo.
- **Resultado observado:** compilação sem avisos, código 0, nos dois grupos. Extração de texto dos PDFs (via `pdftext-any.py`) confirmou ausência total de vazamento: nenhum dos 11 marcadores do Grupo Alfa aparece no PDF do Grupo Beta e vice-versa. PDFs com hashes distintos (`55F70CA9858354421218652B5E185E2324DF7391C9C14F2C947D91369817344A` e `58AA74DC32F4F41D417B31251ACB62F5D42180A35B98E1329842C260A7D48EB4`).
- **Evidência:** `%TEMP%\opencode\p16\alfa.txt` e `%TEMP%\opencode\p16\beta.txt` (textos extraídos); `saida/TCC-Grupo-Alfa-v001.pdf` e `saida/TCC-Grupo-Beta-v001.pdf` na área isolada.
- **Limitações:** teste executado pela equipe técnica, em área isolada, com v001 apenas; não cobre troca de versão entre grupos (P-19).
- **Status:** Aprovado com ressalva.

---

### T-08 — Comparação visual com as figuras do manual (P-01)

- **Data:** 23/11/2026.
- **Objetivo:** comparar o PDF gerado pelo modelo com as figuras 1, 3, 5 e 6 do manual, registrando divergências.
- **Ambiente:** Windows 11; typst 0.15.1; renderização do manual via `%TEMP%\opencode\render-manual.ps1` (API `Windows.Data.Pdf`).
- **Entradas:** PDF do modelo (`%TEMP%\opencode\cmp-modelo\out.pdf`, 10 páginas) e páginas 39, 42, 44, 46, 47 e 50 do manual.
- **Resultado esperado:** identificar divergências entre o template e as figuras, fundamentando cada uma no texto normativo.
- **Resultado observado:** quatro divergências, todas nas figuras do manual (não no template): (1) capa, segunda linha em itálico na figura × maiúsculas/negrito exigidas pela seção 5.2.1; (2) folha de rosto com ponto final em Orientador/Coorientador na figura × seção 5.2.3 sem exigência; (3) folha de aprovação sem "Aprovado em:" na figura × seção 5.2.5 com data de aprovação; (4) sumário com níveis secundários em maiúsculas sem negrito e entradas pós-textuais na coluna dos indicativos × seções 2.4 e 5.2.15. Uma divergência real do template (fonte centralizada em vez de acompanhar as margens da ilustração, seção 2.11) foi corrigida na v002 (D-24).
- **Evidência:** `%TEMP%\opencode\manual-png\pag-39.png`, `pag-42.png`, `pag-44.png`, `pag-46.png`, `pag-47.png`, `pag-50.png` e `%TEMP%\opencode\cmp-modelo\png\pag-01..pag-10.png`.
- **Limitações:** figuras 2 (diagrama estrutural) e 4 (lombada) não comparadas; a figura 4 está fora de escopo por D-19.
- **Status:** Aprovado com ressalva.

---

### T-09 — Referências: tipos usados pelos alunos (P-06)

- **Data:** 23/11/2026.
- **Objetivo:** testar os tipos de referência mais usados e comparar com os exemplos da seção 4 do manual.
- **Ambiente:** Windows 11; typst 0.15.1; CSL `associacao-brasileira-de-normas-tecnicas`.
- **Entradas:** três arquivos `.bib` em `%TEMP%\opencode\p06\` (refs.bib, refs2.bib, refs3.bib) com livro, capítulo, artigo, tese, anais, patente, site e legislação; PDFs compilados (`out.pdf`, `out2.pdf`, `out3.pdf`).
- **Resultado esperado:** cada tipo sai conforme o exemplo correspondente do manual.
- **Resultado observado:** livro conforme (4.1); artigo conforme, exceto local e "ano" (4.3); capítulo conforme, com ressalva de capitalização de "(org.)" (4.2); tese só com `publisher` (4.4); site só com `url`/`urldate`, com URL entre < > (4.5); anais sem o título do anais (4.6); patente sem número e com pontuação sobrando (4.7); legislação plausível (4.9).
- **Evidência:** `%TEMP%\opencode\p06\png\pag-02.png` (três compilações).
- **Limitações:** receitas documentadas em `modelo/LEIA-ME.txt`; anais e patente não suportados pelo CSL (limitação registrada).
- **Status:** Aprovado com ressalva.

---

### T-10 — Folha de aprovação e publicação da v002 (P-03, P-19)

- **Data:** 23/11/2026.
- **Objetivo:** validar a v002 do template (correções de P-01 e P-03) e a folha de aprovação.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\cmp-v002\` com `tcc-v002.typ` copiado como `tcc.typ`.
- **Entradas:** `modelo/` completo compilado com a v002; `dados.typ` padrão.
- **Comando:**
  ```
  ferramentas\typst.exe compile <copia>\main.typ <copia>\out.pdf --root <copia> --font-path ferramentas\fontes --ignore-system-fonts --input "versao-template=v002"
  ```
- **Resultado esperado:** compilação sem avisos; folha de aprovação com título antes do nome e instituição em linha própria; legendas e fontes de ilustrações/tabelas alinhadas e com rótulo em negrito.
- **Resultado observado:** compilação sem avisos, código 0, 10 páginas. Renderização de `pag-03.png` confirmou a ordem título, nome, instituição. A v002 foi publicada em `ferramentas/template/tcc-v002.typ` sem alterar a v001.
- **Evidência:** `%TEMP%\opencode\cmp-v002\out.pdf` e `%TEMP%\opencode\cmp-v002\png\`.
- **Limitações:** validação visual completa em máquina de aluno pendente (P-10).
- **Status:** Aprovado com ressalva.

---

### T-11 — Helpers de referência manual (anais e patente) na v003 (P-06)

- **Data:** 23/11/2026.
- **Objetivo:** validar os helpers `anais()`, `patente()` e `referencia-manual()` adicionados na v003.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\p06c\` com `tcc-v003.typ` copiado como `tcc.typ`.
- **Entradas:** documento de teste com uma entrada de anais e uma de patente formatadas com os helpers.
- **Resultado esperado:** compilação sem avisos; referências formatadas conforme os exemplos do manual (4.6 e 4.7).
- **Resultado observado:** compilação sem avisos, código 0, 2 páginas. Extração de texto confirmou o formato esperado (autor, título, "In:", container, local, data, "Disponível em:", "Acesso em:" para anais; "Depositante:", "Procurador:", "BR n.", "Depósito:", "Concessão:" para patente). Validação da v003 em `%TEMP%\opencode\cmp-v003\out.pdf` (10 páginas, sem avisos).
- **Evidência:** `%TEMP%\opencode\p06c\out.pdf` e `%TEMP%\opencode\p06c\texto.txt`.
- **Limitações:** as entradas manuais aparecem após a lista gerada; o autor é responsável pela ordem alfabética. Validação em TCC real pendente.
- **Status:** Aprovado com ressalva.

---

### T-12 — Helpers dos elementos opcionais na v004 (P-20)

- **Data:** 23/11/2026.
- **Objetivo:** validar os helpers `lista-de-ilustracoes()`, `lista-de-tabelas()`, `glossario()`, `errata()`, `dedicatoria()` e `epigrafe()` adicionados na v004.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\cmp-v004b\` com `tcc-v004.typ` copiado como `tcc.typ` e todos os `#include` opcionais descomentados.
- **Entradas:** modelo completo com errata, dedicatória, epígrafe, listas de ilustrações e tabelas, glossário, apêndice e anexo.
- **Resultado esperado:** compilação sem avisos; lista de ilustrações com travessão ("Figura 1 – Título"); glossário sem recuo de primeira linha; dedicatória e epígrafe na parte inferior da página.
- **Resultado observado:** compilação sem avisos, código 0, 23 páginas. Extração de texto confirmou "Figura 1 – Laboratório de Ensaios" na lista de ilustrações e "Ativo: unidade básica de manutenção" sem recuo no glossário. Validação da v004 em `%TEMP%\opencode\cmp-v004\out.pdf` (10 páginas, sem avisos).
- **Evidência:** `%TEMP%\opencode\cmp-v004b\out.pdf` e `%TEMP%\opencode\cmp-v004b\texto.txt`.
- **Limitações:** validação visual em TCC real pendente; abreviaturas, símbolos, apêndice, anexo e índice usam `titulo-sem-numero`/`heading`, que já funcionam.
- **Status:** Aprovado com ressalva.

---

### T-13 — Sumário com 11 seções primárias e indicativo de nível 5 (P-05)

- **Data:** 26/11/2026.
- **Objetivo:** verificar se o indicativo de uma seção de nível 5 (`11.1.1.1.1`) colide com o título no sumário.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\p05\`, com `tcc-v004.typ` e depois `tcc-v005.typ` copiados como `tcc.typ`.
- **Entradas:** documento com 11 seções primárias de títulos longos e uma seção com aninhamento até o nível 5.
- **Resultado esperado:** indicativo separado do título, sem sobreposição, em todas as linhas.
- **Resultado observado:** na v004, o indicativo `11.1.1.1.1` (52,72 pt medidos no Typst) encostava no título porque a coluna tinha 4em (48 pt). Na v005, com coluna de 5,5em, o mesmo documento compilou sem avisos (código 0, 17 páginas) e sem colisão. Conferência visual em `pag-06.png` das duas versões.
- **Evidência:** `%TEMP%\opencode\p05\out.pdf` (v004) e `out-v005b.pdf` (v005); `png\pag-06.png` e `png-v005\pag-06.png`.
- **Limitações:** teste em documento sintético; falta conferir em TCC real com muitos capítulos.
- **Status:** Aprovado com ressalva.

---

### T-14 — Contagem de palavras do resumo e do abstract (P-04)

- **Data:** 26/11/2026.
- **Objetivo:** verificar se o template interrompe a compilação quando o resumo passa de 500 palavras e se aceita o limite.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\p04\`, com `tcc-v005.typ` como `tcc.typ`.
- **Entradas:** três documentos com `bloco-resumo` de 499, 500 e 501 palavras.
- **Resultado esperado:** 499 e 500 compilam; 501 falha com mensagem indicando o total e o limite.
- **Resultado observado:** 499 e 500 compilaram com código 0; 501 falhou com a mensagem "O texto tem 501 palavras e o manual (5.2.9, item h) limita o resumo a 500. Reduza o texto." Formato do resumo conferido no PDF: parágrafo único, sem recuo, fonte 12, espaçamento 1,5 e "Palavras-chave:" em negrito.
- **Evidência:** `%TEMP%\opencode\p04\v2-n499.pdf`, `v2-n500.pdf` e a saída de erro de `n501.typ`.
- **Limitações:** o mínimo de 150 palavras não é verificado; o resumo do modelo tem menos de 150 palavras e serve só de exemplo.
- **Status:** Aprovado.

---

### T-15 — Citações e notas conforme o manual (P-07)

- **Data:** 26/11/2026.
- **Objetivo:** conferir autor-data, autores, página, citação longa, citação de citação, nota de rodapé e recuo de parágrafo.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\p07\`, com `tcc-v005.typ` como `tcc.typ`.
- **Entradas:** documento com citação indireta, direta curta e longa, entradas de 2, 3 e 4 autores, citação de citação e nota de três linhas.
- **Resultado esperado:** `(Sobrenome, ano)`, `Sobrenome (ano)` com `#cite(form: "prose")`, ponto e vírgula entre 2 e 3 autores, `et al.` a partir de 4, página com "p.", citação longa com 4 cm/fonte 10/sem aspas, nota com fonte 10 e segunda linha alinhada, primeiro parágrafo após título com recuo.
- **Resultado observado:** todos os formatos conferidos. As divergências encontradas na v004 (recuo do primeiro parágrafo após título, espaço duplo antes da página e alinhamento da segunda linha da nota) foram corrigidas na v005 e reconferidas nas imagens.
- **Evidência:** `%TEMP%\opencode\p07\out3.pdf`, `png3\pag-01.png` e `png-nota5\pag-01.png`.
- **Limitações:** o "apud" é digitado pelo aluno, sem formatação automática; validação em TCC real pendente.
- **Status:** Aprovado com ressalva.

---

### T-16 — Listas de ilustrações e de tabelas com figura, tabela e quadro (T-06)

- **Data:** 01/12/2026.
- **Objetivo:** verificar o preenchimento automático da lista de ilustrações e da lista de tabelas quando o documento tem figura, tabela e quadro (limitação registrada em T-06).
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\t16\`, com `tcc-v004.typ`, `tcc-v005.typ` e `tcc-v006.typ` copiados como `tcc.typ`.
- **Entradas:** documento com capa, folha de rosto, lista de ilustrações, lista de tabelas, sumário, introdução com figura (SVG), desenvolvimento com uma tabela e um quadro, e conclusão.
- **Resultado esperado:** lista de ilustrações com "Figura 1 – ..." e "Quadro 1 – ...", travessão e página; lista de tabelas só com "Tabela 1 – ..."; listas pré-textuais sem número de página; sumário coerente.
- **Resultado observado:** listas preenchidas como esperado, com travessão e pontilhado; figura e quadro na lista de ilustrações (páginas 5 e 6), tabela na lista de tabelas (página 6); listas sem número de página; sumário com 1/5, 2/6 e 3/7. O teste revelou que a linha "Fonte:" estava recuada em 1,25 cm na v005; a v006 corrigiu (T-17).
- **Evidência:** `%TEMP%\opencode\t16\out-v006.pdf`, `png-v006\pag-03.png`, `pag-04.png`, `pag-06.png` e `pag-07.png`; `out-v004.pdf` e `png-v004\` para comparação.
- **Limitações:** documento sintético, com imagem SVG de teste; falta conferir em TCC real.
- **Status:** Aprovado com ressalva.

---

### T-17 — Fonte de figuras/tabelas na margem e mensagem do abstract (P-01, P-04)

- **Data:** 01/12/2026.
- **Objetivo:** confirmar que a fonte de figuras, tabelas e quadros acompanha a margem da ilustração (manual, 2.11) e que a mensagem de limite de palavras cita a seção correta no resumo e no abstract.
- **Ambiente:** Windows 11; typst 0.15.1; `%TEMP%\opencode\t16\` (figura, tabela e quadro) e `%TEMP%\opencode\p04\` (resumo e abstract), com as versões v004, v005 e v006.
- **Entradas:** o documento do T-16 e dois documentos com `bloco-resumo` de 500 e 501 palavras, um com a seção padrão e outro com `secao: "5.2.10"`.
- **Resultado esperado:** fonte alinhada à margem da ilustração nas três versões; na v005, recuo de 1,25 cm (regressão); 500 palavras compila; 501 do resumo cita 5.2.9 e 501 do abstract cita 5.2.10.
- **Resultado observado:** na v004 a fonte estava na margem; na v005 saiu recuada em cerca de 1,25 cm; na v006 voltou à margem, e o recuo do primeiro parágrafo depois de título continuou aplicado. O abstract de 500 palavras compilou (código 0); o de 501 falhou com "(5.2.10)"; o resumo de 501 falhou com "(5.2.9, item h)". Modelo e opcionais compilaram com a v006 (código 0; 23 páginas com os opcionais). Sumário e página de citações com o mesmo hash SHA-256 da v005.
- **Evidência:** `png-v004\pag-06.png`, `png\pag-06.png` (v005) e `png-v006\pag-06.png`; `abs500.pdf` e a saída de erro de `abs501.typ`; hashes `884BC98D6982D0F9124E3763B2A528103728B64DB4690A62AC270D78891BFA24` (sumário) e `FB4B1A0EE3365EEAB888EC4E79E4B45119F4026F43DA9A1BE8A2BB63F8859EE7` (citações), iguais nas v005 e v006.
- **Limitações:** validação em TCC real pendente.
- **Status:** Aprovado.

---

### T-18 — Grupo de teste completo com todos os elementos e publicação da v007 (P-20)

- **Data:** 01/12/2026.
- **Objetivo:** montar um TCC de teste com todos os elementos do manual (5.2, 5.3 e 5.4), compilá-lo e verificar se o template resiste à composição completa; corrigir os defeitos encontrados em uma versão nova.
- **Ambiente:** Windows 11; typst 0.15.1; grupo `grupos/Grupo-Teste-Completo` (criado por `administracao/criar-grupo.bat`), compilado em `%TEMP%\opencode\gtc7\` com `tcc-v007.typ` copiado como `tcc.typ`; pasta-modelo em `%TEMP%\opencode\modelo7\` (2 autores, 3 examinadores) e `%TEMP%\opencode\modelo7b\` (1 autor, 2 examinadores).
- **Entradas:** pré-textuais (capa, folha de rosto, errata, folha de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas de ilustrações, de tabelas, de abreviaturas e de símbolos, sumário), textuais (introdução, desenvolvimento com seções até o nível 5, duas equações, citação longa, citação de citação, duas figuras, uma tabela e dois quadros, conclusão) e pós-textuais (referências, glossário, apêndice, anexo, índice). Todo o conteúdo é fictício.
- **Resultado esperado:** compilar sem avisos; cada elemento na ordem do manual; folha de aprovação dentro da margem inferior; listas de ilustrações e de tabelas com uma entrada por linha e página na margem; tabelas sem células justificadas; errata do modelo sem página em branco.
- **Resultado observado (v006, antes da correção):** compilou com 29 páginas. Defeitos: lista de ilustrações emendava a entrada seguinte quando a legenda ocupava duas linhas; as figuras saíam antes dos quadros, fora da ordem do texto; folha de aprovação com 3 autores, subtítulo e coorientador terminava em y = 1555 de 1556, cerca de 2 cm além da margem inferior (limite y = 1451); cabeçalhos de tabela justificados; `autores: ("NOME")` falhava com `type string has no method map`.
- **Resultado observado (v007):** compilou com 29 páginas, sem avisos. Lista de ilustrações na ordem Quadro 1 (18), Figura 1 (19), Quadro 2 (19), Figura 2 (22), uma entrada por linha; folha de aprovação terminou em y = 1409 (grupo de teste) e y = 1414 (modelo com 2 autores e 3 examinadores), dentro do limite de 1451; tabelas com cabeçalhos em linhas naturais; 1 autor sem vírgula final compilou (10 páginas no modelo7b); pasta-modelo com a errata ativada gerou 11 páginas, com a errata na página 3, sem página em branco.
- **Evidência:** `%TEMP%\opencode\gtc7\out2.pdf` e `png3\pag-28.png` (índice), `png4\pag-16.png` e `png4\pag-20.png` (numeração impressa), `png2\pag-10.png` (lista de ilustrações), `png\pag-11.png` (lista de tabelas) e `png\pag-22.png` (tabelas); `%TEMP%\opencode\modelo7\png\pag-03.png` e `pag-04.png`; `%TEMP%\opencode\modelo7b\png3\pag-01.png` e `pag-03.png`. Medição de tinta pelo script `linhas.ps1`/`crop.ps1` (mesmo método de T-10).
- **Limitações:** conteúdo fictício; validação em TCC real, em máquina de aluno (P-10) e em rede (P-11) pendentes. O grupo foi compilado à mão em `%TEMP%`, não pelo `gerar-pdf.bat`, para não criar PDFs em `saida/`.
- **Status:** Aprovado com ressalva.

---

### T-19 — Nova estrutura da pasta-modelo com `include.typ` por pasta (D-32)

- **Data:** 01/12/2026.
- **Objetivo:** validar a reorganização da pasta-modelo, com um `include.typ` em cada pasta e os capítulos textuais em subpastas, além da migração do grupo de teste.
- **Ambiente:** Windows 11; typst 0.15.1; pasta-modelo em `%TEMP%\opencode\modelo9\` (cópia com `tcc-v007.typ` como `tcc.typ`) e grupo migrado em `%TEMP%\opencode\gtc-migr\`.
- **Entradas:** pasta-modelo reorganizada e o grupo de teste migrado para a nova estrutura.
- **Resultado esperado:** compilação sem avisos; número de páginas igual ao da estrutura anterior (modelo: 12; grupo: 29); sumário com as seções primárias na ordem introdução, referencial teórico, materiais e métodos, resultados e discussão, considerações finais.
- **Resultado observado:** modelo compilou com 12 páginas e código 0; grupo migrado compilou com 29 páginas e código 0, igual ao original. A primeira tentativa do grupo deu 30 páginas por causa de um `#pagebreak()` extra antes da errata (a helper já quebra a página); corrigido, voltou a 29.
- **Evidência:** `%TEMP%\opencode\modelo9\out.pdf`; `%TEMP%\opencode\gtc-migr\out.pdf`.
- **Limitações:** validação em TCC real e em máquina de aluno pendentes.
- **Status:** Aprovado com ressalva.

---

### T-20 — Grupo de teste completo recriado pelo `criar-grupo.bat` e compilado pelo `gerar-pdf.bat`

- **Data:** 01/12/2026.
- **Objetivo:** verificar que a pasta-modelo reorganizada (D-32) gera um grupo completo pelo fluxo oficial e que o conteúdo fictício preservado em `test/grupo-teste-completo/` compila no grupo novo.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); grupo `grupos/Grupo-Teste-Completo` criado por `administracao/criar-grupo.bat`; compilação feita pelo `gerar-pdf.bat` do próprio grupo.
- **Entradas:** pasta-modelo com `include.typ` por pasta; textos, `referencias.bib` e imagens copiados de `test/grupo-teste-completo/`; `dados.typ` do modelo.
- **Resultado esperado:** grupo criado pelo BAT, sem montagem manual da estrutura; compilação sem avisos; PDF versionado em `saida/` com 29 páginas (mesmo total de T-18 e T-19); template v007 registrado em `template-usado.txt`, `saida/historico.txt` e nos metadados do PDF.
- **Resultado observado:** o `criar-grupo.bat` criou a pasta com a estrutura nova; o `gerar-pdf.bat` gerou `TCC-Grupo-Teste-Completo-v001.pdf` (277.158 bytes, 29 páginas). `template-usado.txt` registra `v007`; `saida/historico.txt` registra `2026-12-01 16:51  TCC-Grupo-Teste-Completo-v001.pdf  template v007  typst 0.15.1 (9dfd3a08)`; os metadados do PDF trazem `Keywords(template-v007, typist)` e `Creator(Typst 0.15.1)`. Conferência independente, em cópia temporária com `tcc-v007.typ` como `tcc.typ`, compilou em 29 páginas, código 0, sem avisos.
- **Evidência:** `grupos/Grupo-Teste-Completo/saida/TCC-Grupo-Teste-Completo-v001.pdf` (SHA-256 `db377a6cc4c3dbef4ce1e61314ee68a13fe1bd85ec25441fb2eb9140778a70c4`); `grupos/Grupo-Teste-Completo/saida/historico.txt`; `grupos/Grupo-Teste-Completo/template-usado.txt`. O grupo foi removido em 11/12/2026 (D-40) e continua recuperável no commit `c94cacc`; o conteúdo fictício permanece em `test/grupo-teste-completo/`.
- **Limitações:** conteúdo fictício; a cópia dos textos do backup para o grupo foi manual (o `criar-grupo.bat` copia apenas o modelo); validação em TCC real, em máquina de aluno (P-10) e em rede (P-11) pendentes.
- **Status:** Aprovado com ressalva.

---

### T-21 — Arquivos de include renomeados para `_include.typ` (D-33)

- **Data:** 10/12/2026.
- **Objetivo:** verificar que a renomeação de `include.typ` para `_include.typ`, na pasta-modelo, no `Grupo-Teste-Completo` e no backup `test/grupo-teste-completo/`, não quebra a compilação nem o guia de teste manual.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); pasta-modelo copiada para `%TEMP%\opencode\check-includes\` com `tcc-v007.typ` como `tcc.typ`; `grupos/Grupo-Teste-Completo` compilado com `--root` na própria pasta; guia extraído para `%TEMP%\opencode\teste-manual-check\`.
- **Entradas:** pasta-modelo renomeada; grupo de teste renomeado; os 24 blocos de código do guia `test/TESTE-MANUAL-COMPLETO.md`.
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v007`.
- **Resultado esperado:** compilação sem avisos; pasta-modelo com 12 páginas, como antes da renomeação; guia com 25 páginas e `template-v007` nos metadados; nenhuma referência a `include.typ` fora dos registros históricos.
- **Resultado observado:** pasta-modelo compilou com 12 páginas e código 0; grupo compilou com código 0; guia compilou com 25 páginas, código 0, sem avisos, e `template-v007` presente. Busca por `include.typ` encontrou ocorrências apenas em `docs/DECISOES.md` (D-32, histórico) e `docs/TESTES.md` (T-19, histórico). A primeira compilação da pasta-modelo falhou com `error: unclosed delimiter`, porque a menção a `_include.typ` em texto corrido (`referencial-teorico.typ`) abria itálico; corrigida com `\_include.typ`, compilou na segunda tentativa.
- **Evidência:** `%TEMP%\opencode\check-includes\modelo.pdf` (12 páginas) e `log-modelo.txt`; `%TEMP%\opencode\gtc-check.pdf` e `log-gtc.txt`; `%TEMP%\opencode\teste-manual-check\out.pdf` (25 páginas). Evidência em área temporária, fora do repositório.
- **Limitações:** a compilação foi feita direto pelo `typst.exe`, não pelo `gerar-pdf.bat`; validação em TCC real, em máquina de aluno (P-10) e em rede (P-11) pendentes.
- **Status:** Aprovado com ressalva.

---

### T-22 — Texto de orientação com o caminho do próprio arquivo (D-34)

- **Data:** 10/12/2026.
- **Objetivo:** verificar que a linha `Edite este texto a partir do arquivo <caminho>` é impressa com as barras invertidas corretas, sem negrito, sem quebrar o formato dos elementos (resumo em parágrafo único, dedicatória, epígrafe, glossário, errata) e sem partir o caminho no hífen das pastas.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); pasta-modelo copiada para `%TEMP%\opencode\final-modelo\` (só obrigatórios) e `%TEMP%\opencode\final-completo\` (todos os opcionais ativados), com `tcc-v007.typ` como `tcc.typ`.
- **Entradas:** os 24 arquivos `.typ` da pasta-modelo alterados por D-34.
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v007`.
- **Resultado esperado:** compilação sem avisos; 12 páginas com os elementos obrigatórios, como antes; nenhuma barra invertida perdida; caminho em Arial 12 normal (sem negrito e sem monoespaçada); resumo e abstract ainda em parágrafo único.
- **Resultado observado:** as duas compilações retornaram código 0, sem avisos; modelo com 12 páginas e `template-v007`; versão com todos os opcionais com 24 páginas. Conferência visual das páginas 3 (errata), 5 (dedicatória), 7 (epígrafe), 8 (resumo), 15 (introdução), 17 e 18 (referencial e resultados), 21 (glossário) e 22 (apêndice): caminho impresso como `02-textuais\introducao\introducao.typ`, sem negrito, resumo em parágrafo único. A primeira versão, com a barra simples, imprimiu `gruposTeste-Manual02-textuais...` (a barra invertida é escape no Typst); a segunda, com barra dupla, partiu o caminho no hífen (`02-` + `-textuais`); a solução final combina barra dupla com `#box[...]`, e o caminho passa inteiro para a linha seguinte.
- **Evidência:** `%TEMP%\opencode\final-modelo\modelo.pdf` (12 páginas) e `log.txt`; `%TEMP%\opencode\final-completo\modelo.pdf` (24 páginas) e `log.txt`; imagens em `%TEMP%\opencode\orientacao-png\` e `%TEMP%\opencode\box-png\`. Evidência em área temporária, fora do repositório.
- **Limitações:** a compilação foi feita direto pelo `typst.exe`, não pelo `gerar-pdf.bat`; a conferência não incluiu as páginas do abstract e da epígrafe, onde a linha ficou defeituosa (o `abstract.typ` recebeu a linha dentro do parâmetro `secao:` e a epígrafe ficou com o `p` fora do `#box`); os dois defeitos foram corrigidos no T-24; não há teste em TCC real, em máquina de aluno (P-10) nem em rede (P-11).
- **Status:** Aprovado com ressalva.

---

### T-23 - Linha de assinatura da folha de aprovação em toda a largura (D-35)

- **Data:** 10/12/2026.
- **Objetivo:** verificar que, na v008, a linha de assinatura de cada examinador vai de margem a margem (figura 6, p. 39), que nome e instituição continuam centralizados sob a linha, que a identificação da folha (natureza, orientador, coorientador e "Aprovado em:") mantém o recuo de 8 cm e que a pasta-modelo e um grupo continuam compilando sem avisos.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); pasta-modelo copiada para `%TEMP%\opencode\v008-modelo\` e grupo `Teste-Manual` copiado para `%TEMP%\opencode\v008-grupo\`, ambos com `tcc-v008.typ` como `tcc.typ`.
- **Entradas:** `ferramentas\template\tcc-v008.typ`; `modelo/` (2 autores, subtítulo, coorientador e 3 examinadores de exemplo); `grupos\Teste-Manual` (3 examinadores).
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v008`.
- **Resultado esperado:** código 0, sem avisos; 12 páginas na pasta-modelo e 20 no grupo; `template-v008` nos metadados; as três linhas de assinatura de margem a margem nos dois PDFs; nenhuma outra diferença em relação à v007.
- **Resultado observado:** as duas compilações retornaram código 0, sem avisos; pasta-modelo com 12 páginas e grupo com 20, com `template-v008` presente nos dois PDFs. Conferência visual das páginas de aprovação (p. 3 no modelo, p. 4 no grupo): as três linhas de cada PDF começam na margem esquerda e terminam na direita; nome e instituição centralizados sob a linha; natureza, orientador, coorientador e data mantidos com recuo. Medição nas imagens renderizadas a 900 px de largura (42,86 px/cm): as três linhas vão de x = 129 a 813, isto é, de 3,0 cm a 19,0 cm, ou 3,0 cm da margem esquerda e 2,0 cm da direita. Na v007, nas mesmas condições, as linhas iam de x = 471 a 813 (11,0 cm a 19,0 cm), confirmando o recuo de 8 cm que motivou a correção.
- **Evidência:** `%TEMP%\opencode\v008-modelo\modelo.pdf` e `log.txt`; `%TEMP%\opencode\v008-grupo\grupo.pdf` e `log.txt`; imagens `%TEMP%\opencode\v008-modelo-png\pag-03.png` e `%TEMP%\opencode\v008-grupo-png\pag-04.png`; medição por varredura de pixels escuros nas linhas de assinatura, comparada com a imagem da v007 em `%TEMP%\opencode\grupo-aprov\pag-04.png`. Área temporária, fora do repositório.
- **Limitações:** a compilação foi feita direto pelo `typst.exe`, não pelo `gerar-pdf.bat`; a medição vem da imagem renderizada, não do PDF vetorial, e tem a precisão de 1 px (cerca de 0,02 cm); o grupo `Teste-Manual` citado no ambiente foi removido em 11/12/2026 (D-40) e não é recuperável (não era versionado), mas a cópia usada no teste continua em `%TEMP%\opencode\v008-grupo\`; validação em TCC real, em máquina de aluno (P-10) e em rede (P-11) pendentes.
- **Status:** Aprovado com ressalva.

---

### T-24 - Epígrafe com autoria, ano e página, e a obra na lista de referências (D-36)

- **Data:** 10/12/2026.
- **Objetivo:** verificar que a epígrafe, por ser citação, imprime a indicação da autoria no formato do manual (5.2.8, p. 41: "(Fragoso, 1996, p. 74)"), que a obra citada entra na lista de referências e que a correção dos dois defeitos da pasta-modelo (linha de orientação do `abstract.typ` e `p` fora do `#box` na epígrafe) não alterou o resto do PDF.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); pasta-modelo copiada para `%TEMP%\opencode\fix-epigrafe\`, com `tcc-v008.typ` como `tcc.typ`; guia recompilado em `%TEMP%\opencode\teste-manual-check\`.
- **Entradas:** `modelo/01-pre-textuais/epigrafe.typ` (com `#cite`), `modelo/01-pre-textuais/abstract.typ` (linha de orientação e `secao: "5.2.10"`), `modelo/referencias.bib`, os blocos do guia (3.5 e 5.1) e `referencias.bib` do guia.
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v008`.
- **Resultado esperado:** código 0; pasta-modelo com 12 páginas sem a epígrafe e 13 com ela; guia com 25 páginas; a epígrafe imprime a autoria entre parênteses, com ano e página; a obra da epígrafe consta da lista de referências; abstract em parágrafo único, terminando com a linha de orientação.
- **Resultado observado:** as três compilações retornaram código 0, sem avisos. Pasta-modelo: 12 páginas sem a epígrafe e 13 com ela; a epígrafe imprime `(Sobrenome, 2025, p. NN)` à direita, abaixo da citação. Guia: 25 páginas, epígrafe na p. 7 com `(Moura, 2024, p. 27)` e a entrada `MOURA, Lúcia Helena. O ofício de aprender. São Paulo: Editora Modelo, 2024.` na lista, entre LIMA e SOUZA. O abstract voltou a terminar com `Edite este texto a partir do arquivo 01-pre-textuais\abstract.typ` no fim do parágrafo único. Dois testes negativos: (a) entrada `epigrafe-exemplo` acrescentada ao `.bib` e não citada **não** apareceu na lista; (b) `#cite` com chave inexistente parou a compilação com `error: citation key 'nao-existe' is not present in the bibliography`, apontando a linha da epígrafe.
- **Evidência:** `%TEMP%\opencode\fix-epigrafe\padrao.pdf` (12 páginas), `com-epigrafe.pdf` (13 páginas) e `log1.txt`/`log2.txt`; imagens `%TEMP%\opencode\fix-epigrafe-png\pag-04.png` e `pag-06.png`; `%TEMP%\opencode\teste-manual-check\out.pdf` (25 páginas) e texto extraído em `%TEMP%\opencode\guia-epigrafe.txt`; teste negativo em `%TEMP%\opencode\bib-naocitado\` e `%TEMP%\opencode\cite-inexistente\log.txt`. Área temporária, fora do repositório.
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; a obra citada no guia (`moura2024`) é fictícia, como as demais referências do teste; não há teste em TCC real, em máquina de aluno (P-10) nem em rede (P-11); registra o comportamento da v008 — a partir da v010 a epígrafe exige `chave:`/`pagina:` (T-27, D-41).
- **Status:** Aprovado.

### T-25 - Figura referenciável por rótulo (v009, P-22)

- **Data:** 11/12/2026.
- **Objetivo:** verificar que `#figura(...) <fig-...>` pode ser citada com `@fig-...` na v009, que o caminho padrão (largura total) não muda o layout em relação à v008 e que a lista de ilustrações continua na ordem do texto.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); pasta-modelo copiada para `%TEMP%\opencode\p22-antes\` (figura de 60% e figura de 100%), `%TEMP%\opencode\p22-regressao\` (figura de 100%) e guia em `%TEMP%\opencode\teste-manual-check\`.
- **Entradas:** `ferramentas/template/tcc-v009.typ`; trecho `#figura(...) <fig-bancada>` seguido de `@fig-bancada`; guia `test/TESTE-MANUAL-COMPLETO.md` atualizado para a v009 (passo 4.4 com rótulo).
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v009`.
- **Resultado esperado:** compilação sem erro; `@fig-bancada` impresso como "Figura 1"; página idêntica à da v008 no caso de largura total; guia com 25 páginas; lista de ilustrações inalterada.
- **Resultado observado:** com a v008, o mesmo trecho parou em `error: cannot reference align` (apontando `@fig-bancada`, coluna 14). Com a v009, a compilação retornou código 0 e 12 páginas; o texto saiu como "A Figura 1 mostra a configuração adotada" e a legenda como "Figura 1 – Bancada didática de ensaios de tração". Regressão de layout: no documento com uma figura de 100%, v008 e v009 geraram 11 páginas e a página 7 renderizada a 950 px saiu com o mesmo SHA-256 (`CF6788E543E0B63439FFD38D77A7E52A669ADC3B29BF3335BF8E4F16026DCCC1`). Guia: 25 páginas, `template-v009`, "A Figura 1 mostra a configuração adotada" e lista de ilustrações na ordem Quadro 1, Figura 1, Figura 2; os rótulos de tabela e de quadro (`@tab-forcas`, `@quadro-requisitos`) continuam funcionando.
- **Evidência:** `%TEMP%\opencode\p22-antes\log.txt` (erro da v008) e `out-v009c.pdf` (12 páginas); `%TEMP%\opencode\p22-regressao\v008-sem-rotulo.pdf`, `v009-sem-rotulo.pdf` e `png008\pag-07.png`/`png009\pag-07.png`; `%TEMP%\opencode\teste-manual-check\out.pdf` (25 páginas) e `texto-v009.txt`. Área temporária, fora do repositório.
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; com `largura` menor que 100%, a legenda ocupa a largura da mancha e a fonte acompanha o bloco da ilustração (medido: legenda de x=136 a 858 e "Fonte:" a partir de x=281 em figura de 60%, a 950 px); não há teste em TCC real, em máquina de aluno (P-10) nem em rede (P-11).
- **Status:** Aprovado com ressalva.

---

### T-26 - Grupo de referência `T001-V009` criado a partir da pasta-modelo numerada e compilado na v009 (D-40)

- **Data:** 11/12/2026.
- **Objetivo:** verificar que o grupo `T001-V009`, adotado como grupo de teste de referência no lugar dos grupos removidos (D-40), tem a mesma estrutura da pasta-modelo numerada (D-39) e compila pelo fluxo oficial, registrando a versão do template.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); grupo `grupos/T001-V009`; compilação feita pelo `gerar-pdf.bat` do próprio grupo em 11/12/2026 16:42.
- **Entradas:** pasta-modelo numerada (D-39); `dados.typ` com dados fictícios; `ferramentas/template/tcc-v009.typ`.
- **Resultado esperado:** estrutura idêntica à da pasta-modelo (sem `tcc.typ` antes da compilação); `gerar-pdf.bat` gera `saida/TCC-T001-V009-v001.pdf` com 12 páginas, sem avisos; template v009 registrado em `template-usado.txt`, `saida/historico.txt` e nos metadados do PDF.
- **Resultado observado:** `template-usado.txt` registra `v009`; `saida/historico.txt` registra `2026-12-11 16:42  TCC-T001-V009-v001.pdf  template v009  typst 0.15.1 (9dfd3a08)`; `saida/TCC-T001-V009-v001.pdf` tem 135.951 bytes, 12 páginas e o metadado `template-v009`. Conferência independente em 11/12/2026, compilando `grupos/T001-V009/main.typ` para PNG em `%TEMP%\opencode\t26-png\`, retornou código 0, sem avisos, e 12 páginas. Comparação de estrutura: o grupo tem exatamente os arquivos da pasta-modelo, mais os gerados (`tcc.typ`, `template-usado.txt`, `saida/historico.txt` e o PDF), e difere no conteúdo de `dados.typ`.
- **Evidência:** `grupos/T001-V009/saida/TCC-T001-V009-v001.pdf` (SHA-256 `E871F3A9CB232F4B7F48E31B66219A74969221CD29228C018AA4FD8435F9F509`); `grupos/T001-V009/template-usado.txt`; `grupos/T001-V009/saida/historico.txt`; `%TEMP%\opencode\t26-png\pag-01.png` a `pag-12.png` e `%TEMP%\opencode\t26-log.txt` (área temporária, fora do repositório).
- **Limitações:** o grupo já existia quando foi inspecionado; não há registro de que tenha sido criado pelo `administracao/criar-grupo.bat` (a estrutura é idêntica à da pasta-modelo). Conteúdo fictício; não é TCC real; o professor ainda não executou o fluxo do zero seguindo só o `LEIA-ME` (P-15); validação em máquina de aluno (P-10) e em rede (P-11) pendentes.
- **Status:** Aprovado com ressalva.

---

### T-27 - Epígrafe exige citação do `referencias.bib` na v010 (P-23, D-41)

- **Data:** 14/12/2026.
- **Objetivo:** verificar que, na v010, o helper `epigrafe()` monta a indicação da autoria a partir de `chave:` e `pagina:`, que a obra entra obrigatoriamente na lista de referências, que o parâmetro `autor:` digitado à mão é recusado com mensagem clara e que a pasta-modelo sem epígrafe continua com o mesmo layout.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); cópias de `modelo/` em `%TEMP%\opencode\p23\modelo-padrao\` e `modelo-epigrafe\` e do backup em `%TEMP%\opencode\p23\backup-completo\`, todas com `tcc-v010.typ` como `tcc.typ`; casos negativos em `neg-autor\`, `neg-sem-chave\`, `neg-sem-pagina\` e `neg-chave-inexistente\`.
- **Entradas:** `ferramentas/template/tcc-v010.typ`; `modelo/01-pre-textuais/01-07-epigrafe.typ` com `chave: "exemplo2025"` e `pagina: "NN"`; `test/grupo-teste-completo/01-pre-textuais/epigrafe.typ` com `chave: "moreira2018"` e `pagina: "23"`; item 3.5 do guia de teste atualizado.
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v010`.
- **Resultado esperado:** pasta-modelo sem a epígrafe com 12 páginas e com a epígrafe com 13; a epígrafe imprime a autoria entre parênteses, com ano e página, e a obra consta da lista de referências; `autor:` é recusado; `chave:` ou `pagina:` ausentes param a compilação; chave inexistente para com `citation key ... is not present in the bibliography`; metadado `template-v010`.
- **Resultado observado:** as duas compilações da pasta-modelo retornaram código 0, sem avisos. Sem a epígrafe: 12 páginas, 134.546 bytes. Com a epígrafe: 13 páginas, 136.423 bytes; a página 4 imprime "(Sobrenome, 2025, p. NN)" e a página 13 traz `SOBRENOME, Nome. Título do livro consultado. São Paulo: Editora, 2025.` em REFERÊNCIAS. O backup completo compilou em 29 páginas (277.164 bytes), com "(Moreira, 2018, p. 23)" na página 7 e a entrada `MOREIRA, Antônio Carlos. O ofício de aprender: notas sobre educação técnica. São Paulo: Editora Modelo, 2018.` na página 25. Casos negativos: `autor:` parou com `A epigrafe nao aceita mais o parametro autor:...`; sem `chave:` parou com `A epigrafe exige o parametro chave:...`; sem `pagina:` parou com `A epigrafe exige o parametro pagina:...`; chave `nao-existe` parou com `citation key 'nao-existe' is not present in the bibliography`. A forma `chave: <exemplo2025>` (rótulo) também compilou em 13 páginas. Duas compilações seguidas da pasta-modelo sem epígrafe (`a.pdf` e `b.pdf`) tiveram o mesmo tamanho (134.546 bytes) e diferiram em 46 bytes, só nas datas (`ModDate`/`CreationDate`), no `InstanceID` e no `ID` do trailer: o PDF do Typst 0.15.1 não é reproduzível byte a byte, então o SHA-256 muda a cada execução.
- **Evidência:** `%TEMP%\opencode\p23\modelo-padrao\out.pdf` (e `a.pdf`/`b.pdf`, a segunda compilação de controle), `%TEMP%\opencode\p23\modelo-epigrafe\out.pdf` e `%TEMP%\opencode\p23\backup-completo\out.pdf`; logs `log.txt` de cada pasta; imagens `modelo-epigrafe\png\pag-4.png` e `pag-13.png`, `backup-completo\png\pag-7.png` e `pag-25.png`; área temporária, fora do repositório. Não se registra SHA-256 fixo porque o PDF embute data e identificadores que mudam a cada compilação; valem o tamanho em bytes e o número de páginas, estáveis entre execuções com o mesmo conteúdo.
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; conteúdo sintético; não é TCC real; a P-24 (posição/alinhamento da epígrafe) continuava pendente nesta versão e foi resolvida na v011 (T-28, D-42); grupos que trocarem da v009 ou anterior para a v010 precisam converter a epígrafe ativa para `chave:`/`pagina:`; validação em máquina de aluno (P-10) e em rede (P-11) pendentes.
- **Status:** Aprovado com ressalva.

---

### T-28 - Epígrafe com autoria na coluna do texto e texto justificado na v011 (P-24, D-42)

- **Data:** 14/12/2026.
- **Objetivo:** verificar que, na v011, a epígrafe continua posicionada do meio da mancha à margem direita, no pé da página (manual, 2.6), com o texto justificado e a indicação da autoria continuando a citação na coluna esquerda do bloco, com ponto final — e não mais empurrada para a margem direita —, sem alterar o restante do PDF.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); cópias de `modelo/` em `%TEMP%\opencode\p24\modelo-padrao\` e `modelo-epigrafe\`, sonda de epígrafe curta em `probe-curta\`, backup em `backup-completo\`, todas com `tcc-v011.typ` como `tcc.typ`; casos negativos em `neg-autor\`, `neg-sem-chave\` e `neg-sem-pagina\`.
- **Entradas:** `ferramentas/template/tcc-v011.typ`; `modelo/01-pre-textuais/01-07-epigrafe.typ` (`chave: "exemplo2025"`, `pagina: "NN"`); `test/grupo-teste-completo/01-pre-textuais/epigrafe.typ` (`chave: "moreira2018"`, `pagina: "23"`); sonda com `[Aprender é viver.]`.
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v011`; imagens com `--format png` (render de 1191 × 1684 px).
- **Resultado esperado:** pasta-modelo sem a epígrafe com 12 páginas, igual à v010; com a epígrafe, 13 páginas, bloco começando no meio da mancha, citação justificada e autoria na coluna esquerda do bloco, terminando em ")."; casos negativos continuam abortando; metadado `template-v011`.
- **Resultado observado:** todas as compilações retornaram código 0, sem avisos. Sem a epígrafe: 12 páginas, 134.546 bytes (igual à v010). Com a epígrafe: 13 páginas, 136.723 bytes; na página 4, as três linhas da citação vão de x=624–626 a 1068 (todas fechando no mesmo x, justificadas) e a autoria vai de x=625 a 908, na mesma coluna esquerda, imprimindo "(Sobrenome, 2025, p. NN).". O backup completo compilou em 29 páginas (277.445 bytes), com "(Moreira, 2018, p. 23)." na página 7 (linhas da citação de x=624–625 a 1058–1059; autoria de x=625 a 688). A sonda de epígrafe curta compilou em 13 páginas: "Aprender é viver. (Sobrenome, 2025," na primeira linha e "p. NN)." na segunda, sem separar "p." do número. Casos negativos: `autor:` parou com `A epigrafe nao aceita mais o parametro autor:...`; sem `chave:` parou com `A epigrafe exige o parametro chave:...`; sem `pagina:` parou com `A epigrafe exige o parametro pagina:...`. Para comparação, na v010 o mesmo conteúdo dava autoria de x=797 a 1075, encostada na margem direita.
- **Medição do recorte do manual:** página 41 (página 46 do PDF) renderizada a 950 px: texto de x=335 a 829, com as cinco linhas fechando em 828–829 (justificado), e a linha "(Fragoso, 1996, p. 74)." de x=336 a 519, na mesma coluna esquerda do texto. A moldura da figura (x=141 a 864) é recorte e não representa a mancha.
- **Evidência:** `%TEMP%\opencode\p24\modelo-padrao\out.pdf`, `modelo-epigrafe\out.pdf`, `probe-curta\out.pdf` e `backup-completo\out.pdf`; logs `log.txt` de cada pasta; imagens `modelo-epigrafe\png\pag-4.png`, `probe-curta\png\pag-4.png` e `backup-completo\png\pag-7.png`; recorte do manual em `%TEMP%\opencode\p24-manual-img\pag-46.png`; área temporária, fora do repositório. Sem SHA-256 fixo: o PDF não é reproduzível byte a byte (ver T-27).
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; conteúdo sintético; em epígrafe curta a citação pode quebrar entre o ano e a página, como no texto corrido; a comparação visual com as demais figuras do manual (P-01) e a validação em TCC real, máquina de aluno (P-10) e rede (P-11) continuam pendentes.
- **Status:** Aprovado com ressalva.

---

### T-29 - Referência manual de tese junto com o CSL ABNT: duplicata ao citar por `@chave` (P-21, D-43)

- **Data:** 16/12/2026.
- **Objetivo:** verificar se o helper manual `referencia-manual()` mantém as citações ABNT e como se comporta a lista de referências quando a mesma dissertação é citada no texto: comprovar a duplicata ao citar por `@chave` e a entrada única quando a citação é digitada à mão e só o helper imprime a referência.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); cópias de `modelo/` em `%TEMP%\opencode\p21-dup\` (citação por `@coelho2009` e `referencia-manual()`) e `%TEMP%\opencode\p21-dup-var\` (citação digitada no texto como "Segundo Coelho (2009)" e `referencia-manual()`, sem `@chave`), ambas com `tcc-v011.typ` como `tcc.typ`.
- **Entradas:** `ferramentas/template/tcc-v011.typ`; `referencias.bib` com `@book{exemplo2025}`, `@misc{exemplo2026}` e `@mastersthesis{coelho2009}` (`author`, `title`, `year`, `type`, `school`, `address`, `publisher`); `02-textuais/01-introducao/02-01-01-introducao.typ` citando `@exemplo2025` e a tese; `03-pos-textuais/03-01-referencias.typ` chamando `#referencias("referencias.bib")` e, em seguida, `#referencia-manual[...]` com a referência de COELHO no formato do manual (4.4, p. 23).
- **Comando:** `ferramentas\typst.exe compile <main.typ> <saida.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v011`; imagens com `--format png` (render de 1191 × 1684 px).
- **Resultado esperado:** nas duas pastas, as citações de outras obras continuam automáticas e a referência sai na lista; na pasta com `@coelho2009`, a tese aparece duas vezes (CSL e manual); na pasta com citação digitada à mão, aparece só a manual; nas duas, a entrada manual fica depois da lista automática.
- **Resultado observado:** as duas compilações retornaram código 0, sem avisos. Em `p21-dup` (12 páginas, 137.396 bytes), a página 6 imprime "Segundo (Coelho, 2009)" e "Segundo (Sobrenome, 2025)"; a página 11 (REFERÊNCIAS) traz COELHO no formato do CSL (sem o ano após o título, `)—Porto Alegre: ...` e local/instituição invertidos), depois SOBRENOME e, em terceiro, a COELHO manual no formato do manual — **duplicata** e fora da ordem alfabética. Em `p21-dup-var` (12 páginas, 132.331 bytes), a página 6 imprime "Segundo Coelho (2009)" digitado no texto e a página 11 traz SOBRENOME e a COELHO manual uma única vez; a entrada `@mastersthesis{coelho2009}` permaneceu no `.bib` sem ser citada por `@chave` e não foi listada, confirmando que o gerador só lista obra citada. O helper manual não alterou as citações das demais obras.
- **Evidência:** `%TEMP%\opencode\p21-dup\out.pdf`, `log.txt`, `png\pag-7.png` e `png\pag-12.png`; `%TEMP%\opencode\p21-dup-var\out.pdf`, `log.txt`, `png\pag-7.png` e `png\pag-12.png`; área temporária, fora do repositório. Sem SHA-256 fixo: o PDF não é reproduzível byte a byte.
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; conteúdo sintético (uma dissertação formatada à mão); o teste demonstra a duplicata e o custo da opção manual, mas não altera a divergência de formatação do CSL em relação ao exemplo 4.4 do manual (aceita em D-43); validação em TCC real e em máquina de aluno (P-10) pendentes.
- **Status:** Aprovado com ressalva.

---

### T-30 - Código inline e em bloco com legenda, fonte, realce colorido, 10 pt e quebra entre páginas na v012 (P-25, D-44)

- **Data:** 16/12/2026.
- **Objetivo:** verificar na v012 o código inline entre crases e o bloco pelo helper `#codigo(...)`: legenda numerada e fonte obrigatórias, realce colorido, fonte monoespaçada embutida em 10 pt, alinhamento à esquerda, quebra entre páginas sem perda de linhas, citação `@cod-...`, casos negativos de legenda/fonte ausentes e ausência de regressão na pasta-modelo sem código.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); cópia de `modelo/` em `%TEMP%\opencode\codigo-v012\` com `ferramentas/template/tcc-v012.typ` como `tcc.typ`; negativos em `%TEMP%\opencode\codigo-neg-legenda\` e `codigo-neg-fonte\`; regressão em `%TEMP%\opencode\codigo-modelo-reg\` (v012) e `codigo-modelo-v011\` (v011); borda em `%TEMP%\opencode\codigo-borda\`.
- **Entradas:** `ferramentas/template/tcc-v012.typ`; `codigo-v012\02-textuais\01-introducao\02-01-01-introducao.typ` com código inline (incluindo `total % 2 & 0xFF`), três blocos `#codigo(...)` — Python curto com `rotulo: "cod-media"`, C++ longo com caracteres especiais (`#include`, `#define`, `<`, `>`, `%`, `&`, acentos e comentários) com `rotulo: "cod-sensor"`, JavaScript com crase interna no template literal e `rotulo: "cod-simples"` — e citações `@cod-media`, `@cod-sensor`, `@cod-simples`; em `codigo-neg-legenda\` e `codigo-neg-fonte\`, chamada sem `legenda:` ou sem `fonte:`; em `codigo-borda\`, seis parágrafos `#lorem(45)` antes de uma listagem curta para testar legenda perto do fim da página.
- **Comando:** `ferramentas\typst.exe compile <main.typ> <out.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v012`; imagens com `--format png` (1191 × 1684 px) na mesma pasta.
- **Resultado esperado:** `codigo-v012` com exit 0 e sem avisos; inline em monoespaçada 10 pt na linha do texto; cada bloco com legenda `Código N – ...` no topo, fonte `Fonte: ...` em 10 pt após a última linha, realce colorido e alinhamento à esquerda; o bloco longo continua na página seguinte com todas as linhas (sem sobrepor a fonte); `@cod-...` imprime `Código N`; o PDF contém `template-v012` e as fontes Arial e DejaVuSansMono embutidas; os negativos saem com código 1 e mensagem clara; a pasta-modelo sem código mantém 12 páginas e o mesmo tamanho da v011; na borda, a legenda não fica órfã no pé da página.
- **Resultado observado:** `codigo-v012`: exit 0, 13 páginas, 161.064 bytes; `png\pag-7.png` (página impressa 6) traz o código inline em monoespaçada, `Código 1 – Função de média em Python` com a fonte logo abaixo, a referência "O Código 1 mostra..." e o início do `Código 2 – Leitura de sensor e envio pela serial` com as primeiras linhas C++ (incluindo `#include <Arduino.h>`, `#define PINO_SENSOR A0`, `#define LIMITE 512`, `%` e `&`) até a linha `// Linha 1`; `png\pag-8.png` (página impressa 7) continua o mesmo bloco na linha `// Linha 2` até `// Linha 30`, sem repetir a legenda, seguido de `Fonte: Adaptado de Souza (2025).`, da referência "Depois do bloco longo, o Código 2 foi citado e o Código 3 também.", do `Código 3 – Exemplo simples em JavaScript` com a crase interna e de sua fonte. As fontes no PDF aparecem como `Arial-BoldItalicMT`, `ArialMT`, `Arial-BoldMT` e `DejaVuSansMono` (todas com prefixo de subconjunto), e o texto do PDF contém `template-v012`, `DejaVu` e `Arial`. `codigo-neg-legenda` e `codigo-neg-fonte`: exit 1, sem PDF, com `panicked with: O codigo exige o parametro legenda:` e `panicked with: O codigo exige o parametro fonte:`, respectivamente. `codigo-modelo-reg` (v012) e `codigo-modelo-v011` (v011): ambas exit 0, 12 páginas e 134.546 bytes. `codigo-borda`: exit 0, 13 páginas, 136.698 bytes; a listagem curta saiu inteira na página impressa 7 (legenda, código e fonte juntos), com a página 6 apenas com os parágrafos de preenchimento.
- **Evidência:** `%TEMP%\opencode\codigo-v012\out.pdf`, `log.txt` e `png\pag-7.png` a `pag-13.png`; `codigo-neg-legenda\log.txt`, `codigo-neg-fonte\log.txt`; `codigo-modelo-reg\out.pdf` e `log.txt`; `codigo-modelo-v011\out.pdf` e `log.txt`; `codigo-borda\out.pdf`, `log.txt` e `png\pag-7.png`/`pag-8.png`; área temporária, fora do repositório. Sem SHA-256 fixo: o PDF do Typst não é reproduzível byte a byte.
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; conteúdo sintético, não é TCC real; o Manual SENAI-SP 2025 não tem seção específica para código (D-44 registra a decisão e a ressalva); o rótulo usa `rotulo: "..."` e não `<cod-...>` após a chamada; a legenda não se repete nas páginas de continuação; o código inline não foi testado com realce de sintaxe; o helper exige acrescentar `codigo` à linha `#import` do arquivo de conteúdo; validação em máquina de aluno (P-10) pendente.
- **Status:** Aprovado com ressalva.

---

### T-31 - Análise do teste manual v002 e das anotações do professor (P-26 a P-36, D-45 a D-50)

- **Data:** 17/12/2026.
- **Objetivo:** consolidar o resultado do teste manual v002 executado pelo professor no grupo `grupos/Teste-Manual`, transformar as anotações em pendências e decisões e identificar o que precisava mudar na pasta-modelo e no guia.
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); grupo `grupos/Teste-Manual` compilado pelo `gerar-pdf.bat` com o template v012 (`template-usado.txt` = `v012`), 29 PDFs de `TCC-Teste-Manual-v001.pdf` a `v029.pdf` em `saida/`, `saida/historico.txt` com 29 linhas.
- **Entradas:** `test/TESTE-MANUAL-COMPLETO-v002.md`; `test/RESULTADO-TESTE-MANUAL-COMPLETO-v002.csv` (119 itens, preenchido pelo professor); `grupos/Teste-Manual/anotacoes sobre o teste.txt` (84 linhas, 22 itens iniciados com "- "); `grupos/Teste-Manual/saida/`; `grupos/Teste-Manual/template-usado.txt`.
- **Comando:** leitura e contagem dos arquivos com script Python (CSV lido com `csv.reader` e delimitador `;`; anotações conferidas linha a linha). Não houve compilação nova nesta análise.
- **Resultado esperado:** obter o panorama dos itens conferidos (C/D/NA/não testados), transformar cada anotação em pendência ou decisão registrada e preservar as evidências.
- **Resultado observado:** o CSV v002 tem 119 itens, com 111 preenchidos: 89 marcados `C`, 1 `D` (item 3.6, "Entre 150 e 500 palavras (conte)", observação "Não está sendo validado menos do que 150 palavras"), 2 `NA` (item 4.3, "apud" e sigla por extenso na 1ª menção), 19 `Não testado` (todos os 19 itens do Passo 7) e 8 em branco; uma observação preenchida. As anotações (84 linhas) pedem: negrito no cabeçalho da errata; epígrafe testada com e sem referência; resumo de 100 e de 550 palavras; alias `bloco-abstract` e argumento de título opcional; definição do travessão das listas; figura copiada de `test/` para conferir a lista de ilustrações; espaçamento das listas de ilustrações/tabelas; alinhamento da legenda e da fonte da tabela; mais níveis de título no 4.3; citações que entram na bibliografia; notas múltiplas na mesma página; `apud`; anais e patente; `referencias.bib` preenchido antes das citações; itens descritivos; 5.3 mais claro; helpers `#apendice`/`#anexo`; índice automático. Isso foi consolidado em P-26 a P-36 (`docs/PENDENCIAS.md`) e D-45 a D-50 (`docs/DECISOES.md`), levando à publicação da v013 e ao guia v003.
- **Evidência:** `test/RESULTADO-TESTE-MANUAL-COMPLETO-v002.csv`; `grupos/Teste-Manual/anotacoes sobre o teste.txt`; `grupos/Teste-Manual/saida/TCC-Teste-Manual-v001.pdf` a `v029.pdf`; `grupos/Teste-Manual/saida/historico.txt`; `grupos/Teste-Manual/template-usado.txt`. Registros em `docs/PENDENCIAS.md` e `docs/DECISOES.md`.
- **Limitações:** é a análise do teste manual do professor, não uma nova validação de conformidade; o Passo 7 ficou não testado no teste v002; o CSV v002 foi preservado como evidência; a execução do guia v003 pelo professor continua pendente.
- **Status:** Aprovado com ressalva.

---

### T-32 - Validação técnica da v013, da pasta-modelo e do guia v003 (incluindo 7 testes negativos)

- **Data:** 17/12/2026.
- **Objetivo:** validar tecnicamente a `tcc-v013.typ`, a pasta-modelo atualizada e os artefatos do guia v003 (extração dos blocos de código, compilação, metadados, fontes, páginas e conteúdo de errata/listas/sumário/notas/referências/glossário/apêndice/anexo/índice, sete testes negativos, CSV gerado etc.).
- **Ambiente:** Windows 11; typst 0.15.1 (9dfd3a08); cópias de `modelo/` em `%TEMP%\opencode\guia-v003\` (extração do guia + compilação) e em `%TEMP%\opencode\guia-v003-negativos\neg01\` a `neg07\` (um caso negativo por pasta); modelo compilado em `%TEMP%\opencode\teste-v013\modelo-v013.pdf`.
- **Entradas:** `ferramentas/template/tcc-v013.typ`; `test/TESTE-MANUAL-COMPLETO-v003.md`; `test/RESULTADO-TESTE-MANUAL-COMPLETO-v003.csv`; `modelo/` com os arquivos alterados (resumo, abstract, referências, apêndice, anexo, LEIA-ME); `test/bancada.svg` e `test/grafico.svg` (copiados para `imagens/` na cópia temporária); `modelo/referencias.bib` preenchido pelo item 2.1 do guia.
- **Comando:** `python %TEMP%\opencode\valida-guia-v003.py` (extração dos blocos `typst`/`bibtex` não marcados como `// TESTE NEGATIVO`, cópia de `tcc-v013.typ` como `tcc.typ`, cópia dos SVG e compilação com `ferramentas\typst.exe compile <main.typ> <out.pdf> --root <pasta> --font-path ferramentas\fontes --ignore-system-fonts --input versao-template=v013`); `python %TEMP%\opencode\testa-negativos-v003.py` (sete cópias da pasta e substituição do arquivo indicado de cada bloco negativo, repetindo o comando de compilação); `python %TEMP%\opencode\csv-v003.py` e `confere-v003.py` (geração e conferência do CSV).
- **Resultado esperado:** 22 arquivos escritos na extração (22 destinos únicos), 7 blocos negativos e 4 blocos ignorados de propósito, nenhum bloco órfão; compilação exit 0 sem avisos, 27 páginas, metadado `template-v013`; conteúdo esperado em errata, listas, sumário, notas, referências, glossário, apêndice, anexo e índice; os 7 casos negativos com exit 1, sem PDF e com mensagem clara; CSV com 143 itens + cabeçalho e 0 divergências; modelo compilando com a v013.
- **Resultado observado:** extração com 22 arquivos (22 destinos únicos; `referencias.bib` uma vez, item 2.1), 7 blocos negativos ignorados (`// TESTE NEGATIVO`) e 4 blocos ignorados de propósito (3 comandos PowerShell — linhas 75, 1177 e 1230 — e 1 bloco sem linguagem — linha 95), 0 órfãos. Compilação: exit 0, log vazio, 27 páginas, 278.209 bytes, metadados `/Keywords` = `template-v013, typist`, `/Creator` = `Typst 0.15.1`, `/Title` = `BANCADA DIDÁTICA DE ENSAIOS DE TRAÇÃO COM AQUISIÇÃO AUTOMÁTICA DE DADOS`; fontes embutidas: Arial (normal, negrito, itálico e negrito-itálico), DejaVuSansMono e NewCMMath-Book. Extração de texto (páginas do PDF, contagem sequencial): ERRATA p. 3; LISTA DE ILUSTRAÇÕES p. 10 (Quadro 1 – … 17, Figura 1 – … 17, Figura 2 – … 20); LISTA DE TABELAS p. 11 (Tabela 1 – … 18); SUMÁRIO p. 14 (níveis até `2.1.1.1.1` e `2.2.1.1.1`, `2.4 Notas de rodapé` e pós-textuais); notas 3, 4 e 5 na p. 17; REFERÊNCIAS p. 23 (incluindo as entradas manuais CID e SILVA depois da lista automática); GLOSSÁRIO p. 24; APÊNDICE A p. 25; ANEXO A p. 26; ÍNDICE p. 27. Conferência visual das páginas 3 (errata com cabeçalho em negrito), 10, 14, 17 (com zoom das notas: as três na mesma página, fonte 10, filete e alinhamento pela segunda linha; a nota longa em três linhas), 23, 24, 25 e 27. Sete testes negativos: todos exit 1 e sem PDF — neg01 `error: panicked with: A epigrafe nao aceita mais o parametro autor:. ...`; neg02 `... A epigrafe exige o parametro chave:, ...`; neg03 `... A epigrafe exige o parametro pagina:, ...`; neg04 ``error: citation key `naoexiste2026` is not present in the bibliography``; neg05 `... O texto tem 100 palavras e o manual (5.2.9, item h) exige pelo menos 150. Acrescente texto ao resumo.`; neg06 `... O texto tem 550 palavras e o manual (5.2.9, item h) limita o resumo a 500. Reduza o texto.`; neg07 `... O texto tem 130 palavras e o manual (5.2.10) exige pelo menos 150. Acrescente texto ao resumo.`. Modelo compilado com a v013: 12 páginas, 138.053 bytes, `template-v013`. CSV v003: 143 itens + cabeçalho (144 linhas), 5 colunas em todas as linhas, 0 divergências contra o guia, `Resultado` e `Observação` vazios.
- **Evidência:** `%TEMP%\opencode\guia-v003\out.pdf`, `log.txt` (vazio), `png\pag-03.png`, `pag-10.png`, `pag-11.png`, `pag-14.png`, `pag-15.png`, `pag-16.png`, `pag-17.png`, `zoom-p17-notas.png` e `pag-23.png` a `pag-27.png`; `%TEMP%\opencode\guia-v003-negativos\neg01\log.txt` a `neg07\log.txt`; `%TEMP%\opencode\teste-v013\modelo-v013.pdf`; `test/TESTE-MANUAL-COMPLETO-v003.md`; `test/RESULTADO-TESTE-MANUAL-COMPLETO-v003.csv`. Áreas temporárias, fora do repositório; sem SHA-256 fixo porque o PDF do Typst não é reproduzível byte a byte.
- **Limitações:** compilação direta pelo `typst.exe`, não pelo `gerar-pdf.bat`; conteúdo sintético, não é TCC real; o teste não cobre medições de margem/fonte/entrelinha (Passo 7), comparação com as figuras do manual, execução do guia pelo professor (CSV preenchido) nem máquina de aluno; o índice do guia é digitado à mão (o índice automático está adiado para a v014, P-33); as entradas manuais `#anais`/`#patente` saem depois da lista automática (P-06); o CSV v003 foi gerado por script e tem campos com `;` entre aspas (o guia alerta para não digitar `;` nas células).
- **Status:** Aprovado com ressalva.

---

## 5. Testes que faltam (não são testes aprovados)

- Compilação em máquina de aluno (P-10) e em rede/UNC (P-11).
- Execução manual do guia v003 pelo professor (CSV v003), validação em TCC real e teste do índice automático quando a v014 for publicada (P-33).

## 6. Histórico deste documento

| Data | Alteração |
|---|---|
| 23/11/2026 | Criação, com T-01 a T-06 |
| 23/11/2026 | Inclusão de T-07 a T-10 (dois grupos independentes, comparação visual com as figuras, referências por tipo, folha de aprovação e v002) | Sessão de trabalho autorizada pelo professor |
| 26/11/2026 | Inclusão de T-13 a T-15 (sumário com 11 seções, contagem de palavras do resumo, citações e notas) e publicação da v005 | Sessão de trabalho autorizada pelo professor |
| 01/12/2026 | Inclusão de T-16 (listas de ilustrações e de tabelas com figura, tabela e quadro) e T-17 (fonte na margem e mensagem do abstract); publicação da v006 | Sessão de trabalho autorizada pelo professor |
| 01/12/2026 | Inclusão de T-18 (grupo de teste completo, folha de aprovação, listas, tabelas e autor único); publicação da v007 | Sessão de trabalho autorizada pelo professor |
| 01/12/2026 | Inclusão de T-19 (nova estrutura da pasta-modelo com include.typ por pasta); migração do grupo de teste | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de T-20 (grupo de teste completo recriado pelo criar-grupo.bat e compilado pelo gerar-pdf.bat) | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de T-21 (arquivos de include renomeados para `_include.typ`, D-33) | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de T-22 (texto de orientação com o caminho do próprio arquivo, D-34) | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de T-23 (linha de assinatura da folha de aprovação em toda a largura, D-35); completadas no índice as linhas T-18 a T-23, que faltavam | Sessão de trabalho autorizada pelo professor |
| 10/12/2026 | Inclusão de T-24 (epígrafe com autoria, ano e página, D-36) e ajuste do T-22, que não conferia as páginas do abstract e da epígrafe | Sessão de trabalho autorizada pelo professor |
| 11/12/2026 | Inclusão de T-25 (figura referenciável por rótulo na v009, P-22) | Sessão de trabalho autorizada pelo professor |
| 11/12/2026 | Inclusão de T-26 (grupo de referência `T001-V009` a partir da pasta-modelo numerada, na v009, D-40); anotação em T-02, T-20 e T-23 sobre a remoção dos grupos citados em 11/12/2026 | Sessão de trabalho autorizada pelo professor |
| 14/12/2026 | Inclusão de T-27 (epígrafe exige `chave:`/`pagina:` e monta o `#cite` na v010, P-23/D-41) | Sessão de trabalho autorizada pelo professor |
| 14/12/2026 | Inclusão de T-28 (epígrafe com autoria na coluna do texto e texto justificado na v011, P-24/D-42) | Sessão de trabalho autorizada pelo professor |
| 16/12/2026 | Inclusão de T-29 (referência manual de tese junto com o CSL ABNT: duplicata ao citar por `@chave`, P-21/D-43) | Sessão de trabalho autorizada pelo professor |
| 16/12/2026 | Inclusão de T-30 (código inline e em bloco com legenda, fonte, realce colorido, 10 pt e quebra entre páginas na v012, P-25/D-44) | Sessão de trabalho autorizada pelo professor |
| 17/12/2026 | Inclusão de T-31 (análise do teste manual v002 e das anotações do professor, P-26 a P-36/D-45 a D-50) e T-32 (validação técnica da v013, da pasta-modelo e do guia v003, incluindo 7 testes negativos) | Sessão de trabalho autorizada pelo professor |
