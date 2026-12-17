# Pendências do projeto Typist

**Atualizado em:** 16/12/2026
**Objetivo:** reunir o que ainda falta para o ambiente do TCC ser considerado viável, com o motivo, o que exatamente falta, quem depende de quem e o status atual.

Este documento é uma lista de trabalho, não uma declaração de conformidade. As decisões já tomadas estão em `docs/DECISOES.md`. A hierarquia das fontes continua sendo a de `AGENTS.md`, seção 2.

---

## 1. Como ler

- **Status:**
  - **Pendente** — falta executar; ninguém está trabalhando nisso no momento.
  - **Aguardando decisão** — depende de uma escolha do professor ou da coordenação antes de executar.
  - **Bloqueado** — depende de material externo que não está disponível.
  - **Parcial** — parte foi feita, mas falta evidência para encerrar.
- **Responsável:** professor (decisão, aquisição, autorização), equipe técnica (implementação e teste), alunos (uso em sala).
- Nenhum item pode ser marcado como concluído sem evidência verificável (`AGENTS.md`, seção 8).

---

## 2. Quadro-resumo

| ID | Pendência | Prioridade | Responsável | Status |
|---|---|---|---|---|
| P-01 | Comparação visual com as figuras do manual | Alta | Equipe técnica | Concluída com ressalva |
| P-02 | Elementos pré-textuais e pós-textuais opcionais | Média | Professor + equipe | Concluída |
| P-03 | Folha de aprovação: campos e layout | Alta | Equipe técnica | Concluída com ressalva |
| P-04 | Resumo e abstract: limites e formato | Baixa | Equipe técnica | Concluída com ressalva |
| P-05 | Sumário com 10 ou mais seções primárias | Média | Equipe técnica | Concluída com ressalva |
| P-06 | Referências: tipos usados pelos alunos | Alta | Equipe técnica | Concluída com ressalva |
| P-07 | Citações: conferência das regras do manual | Média | Equipe técnica | Concluída com ressalva |
| P-08 | Normas IBGE de apresentação tabular | Média | Professor | Concluída com ressalva |
| P-09 | Lombada (NBR 12225) | Baixa | Professor | Concluída |
| P-10 | Teste em máquina de aluno | Alta | Professor + equipe | Pendente |
| P-11 | Compilação em rede/UNC | Média | Equipe técnica | Pendente |
| P-12 | `administracao/verificar-ambiente.bat` desatualizado | Média | Equipe técnica | Concluída |
| P-13 | Binário do Typst e fontes dentro do Git | Média | Professor | Concluída |
| P-14 | Grupos legados `Grupo-01` e `Grupo-02` | Média | Professor | Concluída |
| P-15 | Fluxo completo de criação e compilação de grupo | Alta | Professor + equipe | Parcial |
| P-16 | Dois grupos reais independentes | Alta | Professor + equipe | Concluída com ressalva |
| P-17 | Registro formal de testes | Baixa | Professor | Concluída |
| P-18 | Licença das fontes por escrito | Média | Professor | Concluída |
| P-19 | Segunda versão real do template e troca de versão em grupo real | Média | Equipe técnica | Concluída |
| P-20 | Funções do template para os elementos opcionais | Média | Equipe técnica | Concluída com ressalva |
| P-21 | Referência de dissertação/tese diverge do manual no CSL ABNT | Média | Professor + equipe | Concluída com ressalva |
| P-22 | Rótulo de figura não é referenciável no template | Média | Equipe técnica | Concluída com ressalva |
| P-23 | Template não obriga o uso de `#cite` na epígrafe | Baixa | Equipe técnica | Concluída com ressalva |
| P-24 | Epígrafe: autoria empurrada para a margem direita e texto não justificado | Média | Equipe técnica | Concluída com ressalva |
| P-25 | Código formatado no texto (inline e em bloco) com legenda e fonte | Média | Equipe técnica | Concluída com ressalva |

---

## 3. Validação normativa e visual

### P-01 — Comparação visual com as figuras do manual

- **Por que importa:** o `AGENTS.md` (seção 3) exige comparar o resultado do Typst com as figuras do manual; a figura é a única referência de aparência. Medição de margem e entrelinha não substitui isso.
- **O que já existe:** conferência de medidas no PDF v004 (A4, margens, entrelinha, posição do número, fontes) e leitura das figuras de capa, folha de rosto, folha de aprovação e sumário em sessões anteriores.
- **O que foi feito (23/11/2026):** renderização das figuras 1, 3, 5 e 6 do manual (mancha gráfica) e comparação lado a lado com o PDF do modelo (v001), em `%TEMP%\opencode\cmp-modelo\png\`. Resultado: o template segue o texto normativo nos quatro casos; quatro divergências identificadas nas próprias figuras do manual (capa em itálico, ponto final em Orientador/Coorientador, ausência de "Aprovado em:", sumário com níveis secundários em maiúsculas sem negrito) — registradas em D-23. Uma divergência real do template (fonte centralizada, quando a seção 2.11 exige acompanhamento das margens da ilustração) foi corrigida na v002 (D-24).
- **O que falta:** comparação das figuras 2 (diagrama estrutural do trabalho) e 4 (exemplo de lombada). A figura 4 está fora de escopo por D-19 (lombada não oferecida). A figura 2 é ilustrativa e não impõe layout.
- **Complemento (01/12/2026):** ao testar as listas de ilustrações e de tabelas com figura, tabela e quadro (T-16), verificou-se que a v005 havia recuado a linha "Fonte:" em 1,25 cm, contrariando 2.11 (p. 8). A v006 corrigiu (D-29): a fonte voltou a acompanhar a margem da ilustração, e o recuo do primeiro parágrafo depois de título (2.3) continua aplicado. Evidência: T-16 e T-17.
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-02 — Elementos pré-textuais e pós-textuais opcionais

- **Por que importa:** o template cobria capa, folha de rosto, folha de aprovação, resumo, abstract, sumário, introdução, desenvolvimento, conclusão e referências. Dedicatória, agradecimentos, epígrafe, errata, listas de ilustrações/tabelas/abreviaturas/símbolos, glossário, apêndice, anexo e índice não tinham arquivo pronto, e o aluno corria o risco de inventar formatação.
- **O que foi feito:** em 23/11/2026, com autorização do professor (D-18), a pasta-modelo recebeu 12 arquivos opcionais, na ordem do manual, e o `main.typ` ganhou o `#include` de cada um comentado: `errata.typ`, `dedicatoria.typ`, `agradecimentos.typ`, `epigrafe.typ`, `lista-de-ilustracoes.typ`, `lista-de-tabelas.typ`, `lista-de-abreviaturas-e-siglas.typ`, `lista-de-simbolos.typ` em `01-pre-textuais/`; `glossario.typ`, `apendice.typ`, `anexo.typ`, `indice.typ` em `03-pos-textuais/`. Para usar um elemento, o grupo apaga o `//` do include correspondente.
- **Evidência:** os 12 arquivos e o `main.typ` novo; testes T-05 e T-06 de `docs/TESTES.md` (pasta-modelo sem opcionais com o mesmo PDF de antes; todos os opcionais ativos compilando sem avisos em 22 páginas).
- **O que falta:** as ressalvas de formatação (travessão nas listas de ilustrações e de tabelas, recuo do glossário, tabela da errata, posição da dedicatória e da epígrafe fora do template) dependem de funções novas no template — ver P-20.
- **Responsável:** professor decidiu; equipe técnica implementou.
- **Status:** Concluída.

### P-03 — Folha de aprovação: campos e layout

- **Por que importa:** é elemento obrigatório e depende de banca, nota, data e assinaturas; erro aqui aparece na versão final.
- **O que já existe:** `modelo/01-pre-textuais/folha-de-aprovacao.typ` com campos de banca e texto de aprovação.
- **O que foi feito (23/11/2026):** confronto com o manual, 5.2.5 (pp. 38-39), e com a figura 6; confirmado que o manual exige a data de aprovação (seção 5.2.5, item g), que a figura omite. O layout (recuo de 8 cm, espaço simples, alinhamento do meio da mancha para a direita) já estava conforme. Corrigida a ordem dos campos do examinador (título antes do nome, instituição em linha própria) na v002 (D-24).
- **O que falta:** testar com nomes longos de orientador e membros da banca (P-10).
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-04 — Resumo e abstract: limites e formato

- **Por que importa:** o manual (5.2.9 e 5.2.10, pp. 41-42) fixa 150 a 500 palavras, parágrafo único e sem recuo; fora disso o trabalho é corrigido.
- **O que já existe:** `bloco-resumo` no template, usado por `resumo.typ` e `abstract.typ`, com palavras-chave.
- **O que foi feito (26/11/2026):** conferência do formato no PDF: parágrafo único, sem recuo de primeira linha, fonte 12, espaçamento 1,5 e "Palavras-chave:" em negrito, conforme 5.2.9. A v005 passou a contar as palavras do resumo e do abstract e a interromper a compilação, com mensagem clara, quando o texto passa de 500 palavras (manual, 5.2.9, item h; 5.2.10 manda aplicar as mesmas características). O mínimo de 150 palavras não é verificado automaticamente. A orientação ficou no `modelo/LEIA-ME.txt` (seção 3) e nos comentários de `resumo.typ` e `abstract.typ`.
- **O que falta:** validar em TCC real; decidir se o mínimo de 150 palavras também deve ser verificado (hoje não é).
- **Complemento (01/12/2026):** a v006 passou a citar a seção correta na mensagem de limite: 5.2.9, item h, no resumo e 5.2.10 no abstract (D-29).
- **Evidência:** teste T-14 (`docs/TESTES.md`): 499 e 500 palavras compilam; 501 falha com a mensagem do limite. Teste T-17: o abstract de 501 palavras cita 5.2.10 e o resumo cita 5.2.9.
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-05 — Sumário com 10 ou mais seções primárias

- **Por que importa:** a coluna fixa de 4 em do sumário é apertada para o indicativo `1.1.1.1.1`; com muitas seções primárias, o indicativo pode encostar no título (ressalva registrada em D-08).
- **O que foi feito (26/11/2026):** documento de teste com 11 seções primárias, títulos longos e aninhamento até `11.1.1.1.1`, compilado com a v004 em `%TEMP%\opencode\p05\out.pdf`. A colisão existia: o indicativo `11.1.1.1.1` mede 52,72 pt e a coluna do sumário tinha 4em (48 pt), encostando no título. A v005 aumentou a coluna para 5,5em; o mesmo documento recompilou sem avisos e sem colisão (`out-v005b.pdf`), conferido na imagem da página do sumário.
- **O que falta:** confirmar em um TCC real com muitos capítulos.
- **Evidência:** teste T-13 (`docs/TESTES.md`); imagens em `%TEMP%\opencode\p05\png\pag-06.png` (v004, com colisão) e `%TEMP%\opencode\p05\png-v005\pag-06.png` (v005, sem colisão).
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-06 — Referências: tipos usados pelos alunos

- **Por que importa:** o estilo CSL resolve a maioria dos casos, mas o manual (seção 4, pp. 21-30) tem exemplos próprios; divergência de destaque e pontuação é erro frequente em TCC.
- **O que já existe:** bibliografia com CSL `associacao-brasileira-de-normas-tecnicas`, testada com livro e página web no grupo de teste.
- **O que foi feito (23/11/2026):** teste comparativo dos tipos livro, capítulo, artigo de periódico, trabalho acadêmico, anais de evento, patente, documento online e legislação, em `%TEMP%\opencode\p06\` (refs.bib, refs2.bib, refs3.bib). Resultado:
  - livro: conforme ao exemplo do manual (4.1).
  - artigo de periódico: conforme, exceto local e "ano" em vez de "v." (4.3).
  - capítulo (incollection): conforme, com ressalva da capitalização de "(org.)" (4.2).
  - trabalho acadêmico: só sai corretamente com `publisher` (não `institution`/`school`); a ordem dos campos difere do manual (4.4).
  - documento online: só sai com `url`/`urldate`; a URL aparece entre < > (4.5).
  - anais de evento: o título do anais não é impresso pelo CSL; resolvido com o helper `anais()` na v003 (D-25).
  - patente: o número não é impresso e sobra pontuação pelo CSL; resolvido com o helper `patente()` na v003 (D-25).
  - legislação: plausível, com ressalva.
  Receitas e limitações documentadas em `modelo/LEIA-ME.txt` (seção 5). A entrada de site do `modelo/referencias.bib` foi corrigida para `url`/`urldate`.
- **O que falta:** validar os helpers em TCC real (ordem alfabética manual).
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-07 — Citações: conferência das regras do manual

- **Por que importa:** o manual trata citações nas seções 3.1 a 3.5 (pp. 12-20) e a NBR 10520:2023 complementa; o template implementa citação longa e nota, mas não valida o sistema de chamada.
- **O que foi feito (26/11/2026):** conferência das seções 3.1 a 3.5 do manual e teste em `%TEMP%\opencode\p07\`. Resultado:
  - autor-data: `@chave` gera `(Sobrenome, ano)` e `#cite(<chave>, form: "prose")` gera `Sobrenome (ano)`, como o manual pede quando o autor faz parte da frase;
  - página: o aluno precisa digitar o "p." (`@chave[p. 15]`), porque o gerador imprime só o que for digitado;
  - autores: dois ou três saem separados por ponto e vírgula; quatro ou mais saem com o primeiro autor e "et al." (3.5.1);
  - citação longa: `#citacao-longa` aplica recuo de 4 cm, fonte 10, espaço simples e nenhuma aspa (3.2);
  - citação de citação: o "apud" é escrito no próprio texto, na ordem do manual (3.4);
  - supressão `[...]`, acréscimo `[texto]` e ênfase são digitados normalmente (3.1);
  - sistema numérico não é adotado (D-28).
  Três divergências foram encontradas e corrigidas na v005: (a) o primeiro parágrafo depois de um título não recebia o recuo de 1,25 cm (manual, 2.3); (b) o CSL inseria dois espaços antes da página na citação; (c) a segunda linha da nota não se alinhava sob a primeira palavra (manual, 2.7).
- **O que falta:** validar em TCC real. A orientação de uso está no `modelo/LEIA-ME.txt` (seção 5.2).
- **Complemento (01/12/2026):** a v006 corrigiu o recuo da fonte de figuras e tabelas, que a v005 havia introduzido ao aplicar o recuo de 1,25 cm a todos os parágrafos (D-29). O sumário e a página de citações permaneceram idênticos (mesmo hash SHA-256 da v005).
- **Evidência:** teste T-15 (`docs/TESTES.md`); imagens em `%TEMP%\opencode\p07\png3\pag-01.png` e `%TEMP%\opencode\p07\png-nota5\pag-01.png`.
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-08 — Normas IBGE de apresentação tabular

- **Por que importava:** o manual cobra formatação de tabelas conforme as normas IBGE, e elas não estavam em `docs/`; sem elas, a formatação de tabelas não tinha base normativa própria no projeto.
- **O que foi feito:** o professor incluiu `docs/IBGE Normas de apresentacao tabular.pdf` (1.878.366 bytes) no acervo, como foi feito com a NBR 6022 e a NBR 12225 (D-13).
- **O que falta:** conferir se as exigências de tabelas do template (2.12) estão em conformidade com essa norma e registrar a comparação; se houver divergência, abrir pendência de ajuste de formatação.
- **Responsável:** equipe técnica.
- **Status:** Concluída com ressalva.

### P-09 — Lombada (NBR 12225)

- **Por que importava:** a NBR 12225:2023 foi incorporada a `docs/` (D-13), mas o template não gera lombada. A lombada só é necessária se a instituição exigir encadernação com essa apresentação.
- **O que foi decidido:** em 23/11/2026 o professor decidiu não oferecer lombada (D-19). O template continua sem função de lombada, e a norma fica apenas no acervo de consulta.
- **Reabertura:** se a instituição passar a exigir encadernação com lombada, a decisão precisa ser revista antes de qualquer implementação.
- **Responsável:** professor.
- **Status:** Concluída.

---

## 4. Portabilidade e ambiente

### P-10 — Teste em máquina de aluno

- **Por que importa:** é a cobertura mínima do `AGENTS.md` (seção 6). O mecanismo de fonte foi resolvido com `ferramentas/fontes/` e `--ignore-system-fonts`, mas só foi testado nesta máquina.
- **O que falta:** copiar o projeto (ou só `ferramentas/`, `modelo/` e um grupo) para um computador de aluno, executar `gerar-pdf.bat`, escolher a versão do template e comparar o PDF com o de referência (`grupos/T001-V009/saida/TCC-T001-V009-v001.pdf`, 12 páginas, template v009; ou o v004, recuperável no commit `5e746e2`): mesmas fontes incorporadas, mesmo número de páginas, mesmas quebras. Registrar versão do Windows, caminho usado e resultado.
- **Responsável:** professor acompanha; equipe técnica registra.
- **Status:** Pendente.

### P-11 — Compilação em rede/UNC

- **Por que importa:** se o projeto ficar em pasta de rede, o `gerar-pdf.bat` pode falhar ao mover o arquivo temporário ou ao criar o bloqueio.
- **O que falta:** testar a compilação em um caminho `\\servidor\...` e registrar o resultado. Não presumir que funciona.
- **Responsável:** equipe técnica.
- **Status:** Pendente.

### P-12 — `administracao/verificar-ambiente.bat` desatualizado

- **Por que importa:** o diagnóstico apontava para `grupos/Grupo-01` e para `modelo/tcc.typ`, que não existem mais, e não verificava a pasta `ferramentas/fontes`. Um professor que rodasse o script podia receber “ambiente ok” sem a fonte que o `gerar-pdf.bat` exige.
- **O que foi feito:** em 16/11/2026, com autorização do professor, o script foi reescrito. Ele verifica o compilador, os quatro arquivos de Arial, a leitura da fonte pelo Typst, as versões em `ferramentas/template`, os arquivos essenciais de `modelo/` e cada grupo existente (`main.typ`, `gerar-pdf.bat`, presença do `tcc.typ`, versão usada e quantidade de PDFs). Continua sendo diagnóstico: não compila e não altera nada.
- **Evidência:** execução em 16/11/2026 com o ambiente atual: saída com `[OK]` em todos os itens, código 0. Teste negativo com um grupo vazio: código 1, com `[FALHA] main.typ ausente` e `[FALHA] gerar-pdf.bat ausente`.
- **Responsável:** equipe técnica, com autorização do professor.
- **Status:** Concluída.

### P-13 — Binário do Typst e fontes dentro do Git

- **Por que importava:** o repositório carrega `ferramentas/typst.exe` (52 MB) e `ferramentas/fontes/` (3,3 MB). Isso funciona, mas engorda o histórico e, no caso das fontes, expõe arquivos proprietários se o repositório for publicado.
- **O que foi decidido:** em 23/11/2026 o professor decidiu manter tudo no repositório (D-20), para que o aluno não precise instalar compilador nem fonte. A responsabilidade pela licença das fontes continua sendo do professor (D-12), e ele decidiu, na mesma data, que não haverá registro escrito dessa base por enquanto (D-22).
- **Responsável:** professor.
- **Status:** Concluída.

---

## 5. Grupos e conteúdo

### P-14 — Grupos legados `Grupo-01` e `Grupo-02`

- **Por que importava:** eram conteúdo de teste anterior ao template e tinham inconsistências herdadas: `Grupo-01/03-pos-textuais/referencias.typ` continha texto do Grupo 02; `Grupo-02/saida/TCC-Grupo-01-v001.pdf` tinha nome de Grupo 01 e conteúdo de Grupo 02; o `main.typ` deles não usava `#bibliography`.
- **O que foi feito:** em 16/11/2026, com autorização do professor, `Grupo-01`, `Grupo-02`, `Grupo-Teste-Geral` e o grupo criado por teste foram removidos. Sobrou apenas `grupos/Grupo-Teste-01`, criado pelo `administracao/criar-grupo.bat`. Em 11/12/2026 (D-40), com autorização do professor, `Grupo-Teste-01`, `Grupo-Teste-Completo` e `grupojosue` também foram removidos, junto com o grupo não versionado `Teste-Manual`; sobrou `grupos/T001-V009`.
- **Evidência:** `grupos/` contém somente `T001-V009`; o conteúdo e os PDFs dos grupos antigos continuam recuperáveis no commit `5e746e2` (Grupo-01, Grupo-02 e Grupo-Teste-Geral) e no commit `c94cacc` (`Grupo-Teste-01`, `Grupo-Teste-Completo` e `grupojosue`). O `Teste-Manual` não estava versionado e não é recuperável.
- **Responsável:** professor autorizou; equipe técnica executou.
- **Status:** Concluída.

### P-15 — Fluxo completo de criação e compilação de grupo

- **Por que importa:** é o passo que o professor executa no início de cada semestre: criar o grupo, preencher os dados e compilar. Se algo quebrar aqui, quebra para todos os grupos.
- **O que já existe:** `administracao/criar-grupo.bat` (pede o nome, valida e copia `modelo/`); `modelo/LEIA-ME.txt` reescrito para o fluxo atual (seções 1, 6 e 7); `gerar-pdf.bat` com menu de versões; o grupo `grupos/T001-V009`, criado a partir da pasta-modelo numerada (D-39) e compilado pelo fluxo novo em 11/12/2026 (D-40, T-26), com `TCC-T001-V009-v001.pdf` de 12 páginas na v009.
- **O que falta:** o professor executar o fluxo do zero, com um nome novo e seguindo apenas o `LEIA-ME`, e registrar onde houver dúvida ou passo não documentado. Nesta sessão o fluxo foi executado pela equipe técnica, que conhece o mecanismo.
- **Responsável:** professor testa; equipe técnica ajusta a instrução.
- **Status:** Parcial.

### P-16 — Dois grupos reais independentes

- **Por que importa:** a cobertura mínima do `AGENTS.md` (seção 6) exige dois grupos independentes, sem vazamento de conteúdo — foi justamente o problema herdado dos grupos antigos.
- **O que foi feito (23/11/2026):** em `%TEMP%\opencode\p16\`, dois grupos (`Grupo-Alfa` e `Grupo-Beta`) foram criados por `criar-grupo.bat`, receberam dados e textos distintos (marcadores `ALFA-9F3K` e `BETA-7Q2M`) e foram compilados com `gerar-pdf.bat` (v001). Extração de texto dos dois PDFs confirmou ausência total de vazamento: nenhum marcador, nome, título ou unidade do Grupo Alfa aparece no PDF do Grupo Beta, e vice-versa. PDFs com hashes distintos (55F70C... e 58AA74...), `template-usado.txt` e `saida/historico.txt` corretos por grupo. Evidência registrada como teste T-07 em `docs/TESTES.md`.
- **O que falta:** repetir em máquina de aluno (P-10).
- **Responsável:** professor, com apoio da equipe técnica.
- **Status:** Concluída com ressalva.

### P-19 — Segunda versão real do template e troca de versão em grupo real

- **Por que importa:** o menu de versões foi testado em área isolada, com uma `tcc-v002.typ` de teste que só mudava o cabeçalho. Falta provar o ciclo completo com uma correção real: publicar `tcc-v002.typ`, compilar um grupo nas duas versões e conferir que a versão registrada acompanha a escolha.
- **O que já existe:** o menu de versões foi testado em área isolada, com uma `tcc-v002.typ` de teste que só mudava o cabeçalho.
- **O que foi feito (23/11/2026):** publicada a `ferramentas/template/tcc-v002.typ` com correções reais (D-24) e validada em `%TEMP%\opencode\cmp-v002\out.pdf`. Em `grupos/Grupo-Teste-01`, compilado nas duas versões: v001 (16/11/2026) e v002 (23/11/2026). Verificado: `template-usado.txt` (v002), `saida/historico.txt` (duas linhas, v001 e v002), cabeçalho do `tcc.typ` gerado ("GERADO ... a partir de tcc-v002.typ"), metadados do PDF (template-v002 presente) e preservação do PDF v001.
- **Responsável:** equipe técnica.
- **Status:** Concluída.

### P-20 — Funções do template para os elementos opcionais

- **Por que importa:** os arquivos opcionais criados em D-18 usam recursos genéricos do Typst, e três pontos não ficam como o manual pede: (1) a lista de ilustrações e a de tabelas saem sem o travessão entre o número e a legenda (o manual pede "Figura 1 – Título"); (2) o glossário sai com o recuo de primeira linha do corpo do texto, e o manual pede sem recuo; (3) a tabela da errata não tem formatação definida. Além disso, a posição da dedicatória e da epígrafe está resolvida dentro do arquivo de conteúdo, e não no template, o que contraria a separação entre template e conteúdo (D-02).
- **O que foi feito (23/11/2026):** publicada a v004 do template com helpers `lista-de-ilustracoes()`, `lista-de-tabelas()`, `glossario()`, `errata()`, `dedicatoria()` e `epigrafe()`. Os arquivos opcionais de `modelo/` foram reescritos para usá-los: a lista de ilustrações e a de tabelas agora inserem o travessão entre o número e a legenda; o glossário sai sem recuo de primeira linha; a errata tem tabela com colunas definidas; a dedicatória e a epígrafe têm o posicionamento centralizado no template. Validado em `%TEMP%\opencode\cmp-v004b\out.pdf` (23 páginas, sem avisos, com todos os opcionais ativos).
- **O que falta:** validar em TCC real; as ressalvas sobre abreviaturas, símbolos, apêndice, anexo e índice continuam valendo (eles usam `titulo-sem-numero`/`heading`, que já funcionam).
- **Responsável:** equipe técnica, com autorização do professor.
- **Status:** Concluída com ressalva.

### P-21 — Referência de dissertação/tese diverge do manual no CSL ABNT

- **Por que importa:** o template usa o estilo CSL `associacao-brasileira-de-normas-tecnicas` para gerar as referências do `.bib`. Para dissertação e tese, a saída não reproduz o formato do exemplo 4.4 do manual (p. 23): falta o ano após o título, o travessão entre o tipo e o local sai sem os espaços (")—Bauru") e a ordem local/instituição está invertida.
- **Exemplo observado (01/12/2026, grupo `Grupo-Teste-Completo`):** o CSL gera `LIMA, Mariana Alves. Aquisição automática de dados em ensaios de tração. Dissertação (Mestrado em Engenharia Mecânica)—Bauru: Universidade Estadual Paulista, 2021.` O manual (4.4, p. 23) mostra `COELHO, Ana Cláudia. Fatores determinantes ...: uma análise multifatorial. 2009. Dissertação (Mestrado em Ciências Médicas) – Faculdade de Medicina, Universidade Federal do Rio Grande do Sul, Porto Alegre, 2009.`
- **Contorno usado no teste:** a entrada do `.bib` passou a usar `type` (Dissertação (Mestrado em ...)) e `publisher` (a universidade); o ano, o travessão e a ordem continuam como o CSL produz.
- **Opções consideradas:** (a) manter a saída do CSL ABNT; (b) criar um CSL próprio do projeto; (c) orientar o aluno a montar dissertação/tese com o helper manual, como já se faz com anais e patente (D-25). Um teste em 16/12/2026 mostrou que a opção (c) não elimina o problema por si só: se a obra for citada por `@chave`, o CSL também a lista e a referência manual gera **duplicata**; para não duplicar, a citação daquela obra também teria de ser digitada à mão, perdendo o vínculo automático (T-29).
- **Decisão do professor (16/12/2026):** manter o estilo CSL ABNT (opção a), registrada em D-43 (`docs/DECISOES.md`). Nenhuma versão nova do template é publicada: a v011 continua vigente, a citação e a referência de cada obra continuam saindo da mesma entrada do `.bib` (sem duplicata nem digitação manual) e a divergência de formatação de dissertação/tese em relação ao exemplo 4.4 do manual fica como ressalva conhecida e aceita.
- **Evidência:** D-43 (`docs/DECISOES.md`), T-29 (`docs/TESTES.md`) e T-09 (`docs/TESTES.md`); sondas em `%TEMP%\opencode\p21-dup\` e `p21-dup-var\` (área temporária, fora do repositório).
- **Responsável:** professor decidiu; equipe técnica registrou.
- **Status:** Concluída com ressalva (divergência de formatação de dissertação/tese em relação ao exemplo 4.4 do manual, aceita pelo professor).

### P-22 — Rótulo de figura não é referenciável no template

- **Por que importa:** o manual (2.11, p. 8) e a NBR 14724 exigem que a ilustração seja citada no texto antes de aparecer. Em Typst, o jeito natural de citar é a referência cruzada (`#figura(...) <fig-bancada>` e depois `@fig-bancada`), que acompanha a numeração sozinha. No template atual isso não funciona: se o aluno escrever "a Figura 1" à mão e inserir outra figura no meio do texto, a numeração do texto e a da legenda se desencontram.
- **O que foi observado (10/12/2026):** ao compilar o guia `test/TESTE-MANUAL-COMPLETO.md` com a `tcc-v007.typ`, os rótulos `<fig-bancada>` e `<fig-comparacao>` em `#figura(...)` produzem `error: cannot reference align` (a função devolve `align(...)`, e `align` não é referenciável). `#tabela(...)` aceita rótulo normalmente — o problema é só na figura.
- **Contorno atual:** o guia de teste manda escrever "a Figura 1 mostra..." e registra a armadilha; nenhum arquivo de `modelo/` usa rótulo em figura, então a pasta-modelo continua compilando.
- **O que foi feito (11/12/2026):** publicada a v009 do template (`ferramentas/template/tcc-v009.typ`), sem editar a v008, com `figura()` devolvendo o próprio `figure(...)`. Com isso o rótulo `<fig-...>` fica preso ao `figure` e `@fig-...` funciona; a legenda continua acima e a fonte abaixo, e no uso padrão (largura total) a página saiu idêntica à da v008. O guia e o `modelo/LEIA-ME.txt` passaram a ensinar o uso do rótulo. Ver D-38 e T-25.
- **O que falta:** validar em TCC real e registrar a ressalva do uso de `largura` menor que 100%: a legenda ocupa a largura da mancha e a fonte acompanha o bloco da ilustração; para conformidade estrita com 2.11, usar a figura na largura total. Os grupos já criados continuam na versão que escolheram.
- **Evidência:** T-25 (`docs/TESTES.md`) e D-38 (`docs/DECISOES.md`); teste negativo na v008 (`error: cannot reference align`) e compilação da v009 com "A Figura 1 mostra..."; guia com 25 páginas e `template-v009`. Evidência em área temporária, fora do repositório.
- **Responsável:** equipe técnica, com autorização do professor.
- **Status:** Concluída com ressalva.

### P-23 — Template não obriga o uso de `#cite` na epígrafe

- **Por que importa:** a epígrafe é uma citação e o manual (5.2.8, p. 41) manda a referência completa para a lista de referências. Até a v009, a pasta-modelo usava `autor: [#cite(<exemplo2025>, supplement: [p. NN])]` e o comentário do arquivo explicava a ligação com o `referencias.bib` (D-36), mas **nada obrigava** o aluno a fazer isso: o parâmetro `autor:` era livre, então `autor: [SOBRENOME, ano]` compilava normalmente e a obra não entrava na lista, porque no Typst só a obra citada é listada. O aluno recebia um PDF com a fonte da epígrafe fora das referências, sem nenhum aviso — é o defeito que D-36 corrigiu só no exemplo, não no template.
- **O que foi feito (14/12/2026):** com autorização do professor, publicada a `tcc-v010.typ` sem editar a v009. O helper `epigrafe()` passou a receber `chave:` (entrada do `referencias.bib`) e `pagina:` e monta o `#cite` internamente, então a obra entra obrigatoriamente na lista de referências. O parâmetro `autor:` continua declarado apenas para recusar a compilação com mensagem clara apontando `chave:`/`pagina:` e o `.bib`; `chave:` e `pagina:` ausentes também param a compilação. A pasta-modelo, o guia de teste (item 3.5) e o backup `test/grupo-teste-completo/` foram atualizados para a nova chamada.
- **Decisão anterior:** em 10/12/2026 o professor havia registrado a melhoria como futura; em 14/12/2026 autorizou a implementação com a exigência de que a autoria esteja nas referências.
- **Evidência:** D-41 (`docs/DECISOES.md`) e T-27 (`docs/TESTES.md`): pasta-modelo com 12 páginas sem a epígrafe e 13 com ela, imprimindo "(Sobrenome, 2025, p. NN)" e a entrada correspondente na lista; backup completo com 29 páginas e "(Moreira, 2018, p. 23)"; casos negativos (`autor:`, sem `chave:`, sem `pagina:` e chave inexistente) interrompem a compilação com a mensagem esperada.
- **Responsável:** equipe técnica, com autorização do professor.
- **Status:** Concluída com ressalva (validação em documentos sintéticos; falta TCC real e máquina de aluno).

### P-24 — Epígrafe: autoria empurrada para a margem direita e texto não justificado

- **Por que importa:** a epígrafe é opcional, mas, quando usada, sua posição e seu alinhamento fazem parte da formatação.
- **Registro original (11/12/2026):** a P-24 nasceu da comparação do PDF gerado pela v009 com a figura de 5.2.8 (p. 41): o template colocava a autoria em linha própria, encostada na margem direita, e a citação parecia começar mais à direita do que no exemplo do manual.
- **Correção de leitura (14/12/2026, professor):** a figura de 5.2.8 é um **recorte**, não uma página inteira; medir posições absolutas dentro dela não dá a mancha gráfica. Não há divergência entre 2.6 (p. 6) e 5.2.8 (p. 41): vale a regra de 2.6 — epígrafe do meio da mancha gráfica até a margem direita, na parte inferior da página. Dentro do bloco, o texto é justificado e a indicação da autoria continua a citação, na coluna esquerda do bloco (na figura ela cai na linha seguinte porque não havia espaço), com ponto final depois da citação.
- **O que foi feito (14/12/2026):** com autorização do professor, publicada a `tcc-v011.typ` (D-42), sem editar a v010. O helper `epigrafe()` manteve a posição do bloco (`block(height: 100%)` com `#v(1fr)` e `inset: (left: 8cm)`, ou seja, do meio da mancha à margem direita, no pé da página) e mudou só o interior: o texto passou a ser justificado (saiu o `justify: false`), a autoria deixou de ser empurrada por `#h(1fr)` e passou a continuar a citação (`#corpo #cite(...)`), quebrando entre palavras como texto corrido, e a citação termina com ponto final. O `~` em `p.~#pagina` mantém "p." e o número juntos.
- **Medições (render de 1191 px de largura, mancha de x≈171 a 1075, meio em ≈623):** na v010, citação de x=624 a 1068 e autoria de x=797 a 1075 (encostada na margem direita); na v011, citação de x=624 a 1068 (justificada, todas as linhas fechando no mesmo x) e autoria de x=625 a 908, na mesma coluna esquerda. No recorte do manual (render de 950 px): texto de x=335 a 829, com as linhas fechando no mesmo x (justificado), e autoria de x=336 a 519, na mesma coluna do texto.
- **Comportamento em epígrafe curta:** a autoria pode começar na mesma linha da citação e a citação pode quebrar entre o ano e a página ("...(Moreira, 2018," / "p. 23)."), como no texto corrido; "p." e o número nunca se separam. Se o grupo quiser a citação inteira inquebrável, é preciso voltar a `#box`, que em epígrafe curta estica a linha anterior — o professor optou pela continuação em 14/12/2026.
- **Evidência:** T-28 (`docs/TESTES.md`) e D-42 (`docs/DECISOES.md`); imagens `%TEMP%\opencode\p24\modelo-epigrafe\png\pag-4.png`, `probe-curta\png\pag-4.png` e `backup-completo\png\pag-7.png`; recorte do manual em `%TEMP%\opencode\p24-manual-img\pag-46.png` (área temporária, fora do repositório).
- **Responsável:** equipe técnica, com autorização do professor.
- **Status:** Concluída com ressalva (validação em documentos sintéticos; falta TCC real e máquina de aluno).

---

### P-25 — Código formatado no texto (inline e em bloco) com legenda e fonte

- **Por que importa:** o professor pediu em 16/12/2026 que o TCC aceite trechos de código no meio do texto, com apresentação própria e legível, sem os alunos terem de escrever formatação no arquivo de conteúdo (D-02).
- **Requisitos definidos pelo professor (16/12/2026):** suportar código inline e em bloco; legenda numerada e fonte obrigatórias; realce de sintaxe colorido; manter a fonte monoespaçada embutida do Typst (sem arquivo novo); 10 pt; permitir que o bloco possa partir entre duas páginas.
- **O que foi feito (16/12/2026):** publicada a `ferramentas/template/tcc-v012.typ` (D-44), sem editar a v011. Código inline sai entre crases; bloco usa o helper `#codigo(corpo, legenda: none, fonte: none, rotulo: none)`, com legenda numerada obrigatória (`Código N – ...`) e fonte obrigatória (`Fonte: ...`) em 10 pt, corpo em `block(breakable: true)` alinhado à esquerda, espaço simples, realce colorido e quebra entre páginas (a legenda não se repete na continuação; a fonte fica após a última linha). O rótulo opcional usa `rotulo: "cod-..."` e permite `@cod-...` com saída "Código N"; o código não entra na lista de ilustrações (`outlined: false`). A formatação fica no template; o uso foi documentado em `modelo/LEIA-ME.txt` (seção 4).
- **Evidência:** T-30 (`docs/TESTES.md`), em `%TEMP%\opencode\codigo-v012\` (compilação com exit 0, 13 páginas, 161.064 bytes, fontes Arial e DejaVuSansMono embutidas, metadado `template-v012`, referências `@cod-...` corretas, bloco longo quebrado entre as páginas 7 e 8); negativos `codigo-neg-legenda\` e `codigo-neg-fonte\` (exit 1 com panic); regressão `codigo-modelo-reg\` × `codigo-modelo-v011\` (ambas 12 páginas, 134.546 bytes); borda `codigo-borda\` (exit 0, 13 páginas, 136.698 bytes, legenda e código juntos na página 7). Áreas temporárias, fora do repositório.
- **O que falta/ressalva:** o manual não tem seção específica para código; a adoção da monoespaçada DejaVu Sans Mono e do realce colorido é decisão registrada em D-44 e precisa ser confirmada na revisão institucional; validação em TCC real e em máquina de aluno (P-10) pendentes; o bloco quebrado entre páginas não repete a legenda na continuação (a legenda aparece só no início).
- **Responsável:** equipe técnica, com autorização do professor.
- **Status:** Concluída com ressalva (manual sem seção específica para código; validação em TCC real e máquina de aluno pendentes).

---

## 6. Documentação e registro

### P-17 — Registro formal de testes

- **Por que importa:** a seção 6 do `AGENTS.md` pede identificador, data, objetivo, ambiente, comando, resultado esperado e observado, evidências e status.
- **O que foi feito:** em 23/11/2026, com autorização do professor (D-21), foi criado `docs/TESTES.md` com os testes T-01 a T-06, incluindo os de 16/11/2026 que só existiam nas decisões D-15 e D-16. Cada teste informa quando a evidência não está no repositório.
- **Evidência:** `docs/TESTES.md`.
- **Responsável:** professor decidiu; equipe técnica registrou.
- **Status:** Concluída.

### P-18 — Licença das fontes por escrito

- **Por que importa:** o professor assumiu a responsabilidade pela licença (D-12), mas não existe registro documental dessa autorização além do registro de decisões.
- **O que foi decidido:** em 23/11/2026 o professor decidiu que **não haverá registro por escrito da licença das fontes por enquanto** (D-22). A responsabilidade continua sendo dele, como em D-12.
- **Reabertura:** se o repositório for compartilhado fora da instituição ou publicado, a decisão precisa ser revista antes, porque os arquivos de Arial são proprietários.
- **Responsável:** professor.
- **Status:** Concluída.

---

## 7. O que já está pronto (para não repetir)

- Template versionado em `ferramentas/template/tcc-v001.typ` a `tcc-v012.typ` (v001 inicial; v002 correções de P-01 e P-03; v003 helpers `anais`, `patente` e `referencia-manual` para P-06; v004 helpers dos elementos opcionais; v005 sumário, contagem de palavras, recuo, citação e nota; v006 fonte de figuras/tabelas na margem; v007 listas em ordem e folha de aprovação adaptável; v008 linha de assinatura em toda a largura; v009 figura referenciável por rótulo; v010 epígrafe obriga a citação do `.bib`; v011 epígrafe com autoria na coluna do texto e texto justificado; v012 código inline e em bloco com legenda numerada, fonte, realce colorido, 10 pt e quebra entre páginas), todas compilando sem avisos no Typst 0.15.1.
- Menu de versões no `gerar-pdf.bat`: escolha por número, Enter mantendo a versão anterior, padrão na versão de número mais alto, versão registrada em `template-usado.txt`, `saida/historico.txt` e nos metadados do PDF.
- Criação de grupo por `administracao/criar-grupo.bat`, com o nome da pasta definindo o prefixo dos PDFs.
- Paginação, margens, entrelinha, fonte e posição do número conferidas por medição no PDF v004 (recuperável no commit `5e746e2`); o PDF v005, gerado pelo template v001 com o mesmo conteúdo, manteve 12 páginas, A4 de 595,2756 × 841,8898 pt e as mesmas fontes.
- Fonte Arial embarcada, com verificação no `gerar-pdf.bat` e dois testes negativos aprovados.
- `grupos/T001-V009` criado a partir da pasta-modelo numerada (D-39) e compilado pelo fluxo novo em 11/12/2026, com `TCC-T001-V009-v001.pdf` (12 páginas) gerado pelo template v009 (D-40, T-26).
- Acervo de `docs/` com o manual SENAI-SP 2025 e as onze normas (ABNT + IBGE de apresentação tabular).
- Arquivos dos elementos opcionais na pasta-modelo (errata, dedicatória, agradecimentos, epígrafe, listas de ilustrações/tabelas/abreviaturas/símbolos, glossário, apêndice, anexo, índice), com o `#include` comentado no `_include.typ` da pasta e ativação de uma linha só (D-18, D-32).
- Registro de decisões em `docs/DECISOES.md` (D-01 a D-44) e registro de testes em `docs/TESTES.md` (T-01 a T-30).

---

## 8. Histórico deste documento

| Data | Alteração |
|---|---|
| 12/11/2026 | Criação, com P-01 a P-18 |
| 16/11/2026 | P-12 e P-14 concluídas; P-15 e P-17 atualizadas; inclusão de P-19 (segunda versão real do template) |
| 23/11/2026 | P-02, P-09, P-13 e P-17 concluídas; inclusão de P-20 (funções do template para os elementos opcionais) |
| 23/11/2026 | P-18 concluída por decisão do professor (não haverá registro escrito da licença das fontes por enquanto) |
| 01/12/2026 | Inclusão de P-21 (referência de dissertação/tese diverge do manual no CSL ABNT), encontrada no teste do grupo `Grupo-Teste-Completo` |
| 10/12/2026 | Inclusão de P-22 (rótulo de figura não é referenciável), encontrada na validação do guia de teste manual; P-21 acrescentada ao quadro-resumo, onde faltava |
| 10/12/2026 | Inclusão de P-23 (template não obriga o uso de `#cite` na epígrafe), registrada como melhoria futura por decisão do professor; não implementada |
| 11/12/2026 | P-22 concluída com ressalva: publicada a v009 com a figura referenciável por rótulo (D-38, T-25) |
| 11/12/2026 | Inclusão de P-24 (epígrafe com citação e autoria à direita, divergente do exemplo do manual na p. 41), registrada por decisão do professor; não implementada |
| 11/12/2026 | P-10, P-14 e P-15 atualizadas e seção 7 revisada após a adoção de `grupos/T001-V009` e a remoção dos grupos antigos (D-40, T-26) |
| 14/12/2026 | P-23 concluída com ressalva: publicada a v010, em que a epígrafe exige `chave:`/`pagina:` e monta o `#cite` (D-41, T-27); P-24 atualizada para a candidata v011 |
| 14/12/2026 | P-24 concluída com ressalva: publicada a v011, com a autoria continuando a citação na coluna esquerda do bloco e texto justificado (D-42, T-28); registro corrigido conforme esclarecimento do professor sobre o recorte da figura de 5.2.8 |
| 16/12/2026 | P-21 concluída com ressalva: o professor decidiu manter o CSL ABNT para dissertação/tese (D-43, T-29); sem publicação de template novo |
| 16/12/2026 | Inclusão de P-25 (código formatado no texto, inline e em bloco) e conclusão com ressalva: publicada a v012 (D-44, T-30) |
