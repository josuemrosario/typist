<#
.SYNOPSIS
Cria um grupo de teste, preenche os arquivos do guia v003 e gera o PDF.

.DESCRIPTION
Este script automatiza o roteiro de test/TESTE-MANUAL-COMPLETO-v003.md:

1. cria um grupo novo a partir de modelo/ usando administracao/criar-grupo.bat;
2. extrai do guia os blocos de código typst e bibtex que representam o
   conteúdo a ser gravado no grupo;
3. grava cada bloco no arquivo indicado pelo próprio guia;
4. copia as imagens de test/ usadas no roteiro;
5. seleciona a versão do template e executa o gerar-pdf.bat do grupo.

Os blocos marcados com "// TESTE NEGATIVO" são ignorados de propósito:
eles existem para provar que a compilação falha. Os comandos PowerShell
do guia também são ignorados, porque são instruções de execução, não
conteúdo do trabalho.

O grupo é criado com o nome indicado em -NomeGrupo. Se a pasta já existir,
o script para sem apagar nada. Para gerar outro teste, use outro nome.

.PARAMETER NomeGrupo
Nome da pasta do grupo, sem espaços e sem acentos. Padrão: Teste-Automatico.

.PARAMETER VersaoTemplate
Versão do template a usar, por exemplo v013, 013 ou 13. Padrão: v013.

.PARAMETER AbrirPdf
Abre o PDF gerado no leitor padrão ao final.

.EXAMPLE
powershell -ExecutionPolicy Bypass -File .\test\gerar-teste-manual-v003.ps1

.EXAMPLE
powershell -ExecutionPolicy Bypass -File .\test\gerar-teste-manual-v003.ps1 -NomeGrupo Teste-Guia-v003 -AbrirPdf
#>

[CmdletBinding()]
param(
    [string]$NomeGrupo = "Teste-Automatico",
    [string]$VersaoTemplate = "v013",
    [switch]$AbrirPdf
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$utf8SemBom = New-Object System.Text.UTF8Encoding -ArgumentList $false

function Falhar {
    param([string]$Mensagem)
    throw $Mensagem
}

function EscreverArquivoUtf8 {
    param(
        [string]$Caminho,
        [string]$Texto
    )
    [System.IO.File]::WriteAllText($Caminho, $Texto, $utf8SemBom)
}

try {
    $scriptDir = $PSScriptRoot
    if (-not $scriptDir) {
        Falhar "Nao foi possivel identificar a pasta do script."
    }

    $repoDir = Split-Path -Parent $scriptDir
    $guia = Join-Path $scriptDir "TESTE-MANUAL-COMPLETO-v003.md"
    $modeloDir = Join-Path $repoDir "modelo"
    $criador = Join-Path $repoDir "administracao\criar-grupo.bat"
    $gruposDir = Join-Path $repoDir "grupos"
    $fontesDir = Join-Path $repoDir "ferramentas\fontes"
    $typstExe = Join-Path $repoDir "ferramentas\typst.exe"
    $templateDir = Join-Path $repoDir "ferramentas\template"

    # ---------- Validações iniciais ----------
    if ($NomeGrupo -notmatch "^[A-Za-z0-9_-]{1,40}$") {
        Falhar "Nome de grupo invalido: '$NomeGrupo'. Use apenas letras sem acento, numeros, hifen e sublinhado, com ate 40 caracteres."
    }
    if ($NomeGrupo -match "^[.-]") {
        Falhar "O nome do grupo nao pode comecar com ponto ou hifen: '$NomeGrupo'."
    }
    $reservados = @("CON", "PRN", "AUX", "NUL", "COM1", "COM2", "COM3", "COM4", "COM5", "COM6", "COM7", "COM8", "COM9", "LPT1", "LPT2", "LPT3", "LPT4", "LPT5", "LPT6", "LPT7", "LPT8", "LPT9")
    if ($reservados -contains $NomeGrupo.ToUpperInvariant()) {
        Falhar "Nome reservado do Windows: '$NomeGrupo'."
    }

    foreach ($caminho in @($guia, $modeloDir, $criador, $typstExe, $templateDir)) {
        if (-not (Test-Path -LiteralPath $caminho)) {
            Falhar "Arquivo ou pasta nao encontrado: $caminho"
        }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $fontesDir "arial.ttf"))) {
        Falhar "Fonte Arial nao encontrada em: $fontesDir"
    }

    $codigoVersao = $VersaoTemplate.Trim()
    if ($codigoVersao -match "^[vV]") {
        $codigoVersao = $codigoVersao.Substring(1)
    }
    if ($codigoVersao -notmatch "^\d{1,3}$") {
        Falhar "Versao de template invalida: '$VersaoTemplate'. Use, por exemplo, v013, 013 ou 13."
    }
    $codigoVersao = $codigoVersao.PadLeft(3, "0")
    $codigoVersao = "v$codigoVersao"
    $arquivoTemplate = Join-Path $templateDir ("tcc-{0}.typ" -f $codigoVersao)
    if (-not (Test-Path -LiteralPath $arquivoTemplate)) {
        Falhar "Versao do template nao encontrada: $arquivoTemplate"
    }

    $grupoDir = Join-Path $gruposDir $NomeGrupo
    if (Test-Path -LiteralPath $grupoDir) {
        Falhar "A pasta do grupo ja existe: $grupoDir. Escolha outro -NomeGrupo; o script nao apaga grupos existentes."
    }

    # ---------- Leitura e extração do guia ----------
    Write-Host ""
    Write-Host "=== Teste automatico do guia v003 ===" -ForegroundColor Cyan
    Write-Host "Guia:  $guia"
    Write-Host "Grupo: $grupoDir"
    Write-Host "Template: $codigoVersao"

    $linhas = [System.IO.File]::ReadAllLines($guia, [System.Text.Encoding]::UTF8)
    $abreBloco = '^(`{3,})([A-Za-z0-9]*)\s*$'
    $fechaBloco = '^(`+)\s*$'
    $caminhoRegex = '`([^`]*\.(?:typ|bib|svg))`'

    $blocos = New-Object System.Collections.Generic.List[object]
    $semDestino = New-Object System.Collections.Generic.List[object]
    $ignoradosNegativos = 0
    $ignoradosOutros = 0
    $i = 0

    while ($i -lt $linhas.Count) {
        $abertura = [regex]::Match($linhas[$i], $abreBloco)
        if (-not $abertura.Success) {
            $i++
            continue
        }

        $cerca = $abertura.Groups[1].Value
        $linguagem = $abertura.Groups[2].Value
        $linhaAbertura = $i
        $corpo = New-Object System.Collections.Generic.List[string]
        $i++
        $fechado = $false

        while ($i -lt $linhas.Count) {
            $fechamento = [regex]::Match($linhas[$i], $fechaBloco)
            if ($fechamento.Success -and $fechamento.Groups[1].Value.Length -ge $cerca.Length) {
                $fechado = $true
                break
            }
            $corpo.Add($linhas[$i])
            $i++
        }

        if (-not $fechado) {
            Falhar "Bloco de codigo sem fechamento na linha $($linhaAbertura + 1) do guia."
        }

        $i++

        $primeiraLinha = ""
        foreach ($linha in $corpo) {
            if ($linha.Trim().Length -gt 0) {
                $primeiraLinha = $linha.Trim()
                break
            }
        }

        if ($primeiraLinha.StartsWith("// TESTE NEGATIVO", [System.StringComparison]::OrdinalIgnoreCase)) {
            $ignoradosNegativos++
            continue
        }

        if ($linguagem -ne "typst" -and $linguagem -ne "bibtex") {
            $ignoradosOutros++
            continue
        }

        $destinoRelativo = $null
        $limite = [Math]::Max(0, $linhaAbertura - 7)
        for ($k = $linhaAbertura - 1; $k -ge $limite; $k--) {
            if ([regex]::IsMatch($linhas[$k], '^`{3,}')) {
                continue
            }
            $achado = [regex]::Match($linhas[$k], $caminhoRegex)
            if ($achado.Success) {
                $destinoRelativo = $achado.Groups[1].Value
                break
            }
        }

        if (-not $destinoRelativo) {
            $semDestino.Add([pscustomobject]@{
                Linha = $linhaAbertura + 1
                Linguagem = $linguagem
                PrimeiraLinha = $primeiraLinha
            })
            continue
        }

        $destinoRelativo = $destinoRelativo.Replace("/", "\")
        foreach ($prefixo in @("grupos\Teste-Manual\", "Teste-Manual\", "grupos\")) {
            if ($destinoRelativo.StartsWith($prefixo, [System.StringComparison]::OrdinalIgnoreCase)) {
                $destinoRelativo = $destinoRelativo.Substring($prefixo.Length)
                break
            }
        }

        if ([string]::IsNullOrWhiteSpace($destinoRelativo)) {
            Falhar "Destino vazio no bloco da linha $($linhaAbertura + 1)."
        }
        if ([System.IO.Path]::IsPathRooted($destinoRelativo)) {
            Falhar "Destino absoluto nao permitido no guia: $destinoRelativo"
        }
        if ($destinoRelativo -match "(^|\\)\.\.(\\|$)") {
            Falhar "Destino com '..' nao permitido no guia: $destinoRelativo"
        }

        $blocos.Add([pscustomobject]@{
            Linha = $linhaAbertura + 1
            Linguagem = $linguagem
            DestinoRelativo = $destinoRelativo
            Texto = (($corpo -join "`n") + "`n")
        })
    }

    if ($semDestino.Count -gt 0) {
        $detalhes = ($semDestino | ForEach-Object { "linha $($_.Linha): $($_.PrimeiraLinha)" }) -join "; "
        Falhar "Ha bloco(s) de codigo sem arquivo de destino no guia: $detalhes"
    }
    if ($blocos.Count -eq 0) {
        Falhar "Nenhum bloco de conteudo foi encontrado no guia."
    }

    Write-Host ("Blocos de conteudo encontrados: {0}" -f $blocos.Count)
    Write-Host ("Blocos negativos ignorados: {0}" -f $ignoradosNegativos)
    Write-Host ("Blocos de outras linguagens ignorados: {0}" -f $ignoradosOutros)

    # ---------- Criação do grupo pelo script oficial ----------
    Write-Host ""
    Write-Host "Criando o grupo com administracao\criar-grupo.bat ..." -ForegroundColor Cyan
    $comandoCriador = 'echo {0}| "{1}"' -f $NomeGrupo, $criador
    & cmd.exe /d /c $comandoCriador
    if ($LASTEXITCODE -ne 0) {
        Falhar "criar-grupo.bat falhou com codigo $LASTEXITCODE."
    }
    if (-not (Test-Path -LiteralPath $grupoDir)) {
        Falhar "O grupo nao foi criado: $grupoDir"
    }

    # ---------- Gravação dos arquivos ----------
    Write-Host ""
    Write-Host "Gravando os arquivos do guia no grupo ..." -ForegroundColor Cyan
    $raizGrupo = [System.IO.Path]::GetFullPath($grupoDir).TrimEnd("\") + "\"

    foreach ($bloco in $blocos) {
        $destino = [System.IO.Path]::GetFullPath((Join-Path $grupoDir $bloco.DestinoRelativo))
        if (-not $destino.StartsWith($raizGrupo, [System.StringComparison]::OrdinalIgnoreCase)) {
            Falhar "Destino fora da pasta do grupo: $($bloco.DestinoRelativo)"
        }

        $pastaDestino = Split-Path -Parent $destino
        if (-not (Test-Path -LiteralPath $pastaDestino)) {
            New-Item -ItemType Directory -Path $pastaDestino -Force | Out-Null
        }

        EscreverArquivoUtf8 -Caminho $destino -Texto $bloco.Texto
        Write-Host ("  {0} (linha {1}, {2})" -f $bloco.DestinoRelativo, $bloco.Linha, $bloco.Linguagem)
    }

    # ---------- Imagens usadas no roteiro ----------
    foreach ($imagem in @("bancada.svg", "grafico.svg")) {
        $origem = Join-Path $scriptDir $imagem
        if (-not (Test-Path -LiteralPath $origem)) {
            Falhar "Imagem nao encontrada: $origem"
        }
        $destinoImagem = Join-Path $grupoDir ("imagens\" + $imagem)
        Copy-Item -LiteralPath $origem -Destination $destinoImagem -Force
        Write-Host ("  imagens\{0}" -f $imagem)
    }

    # Registra a versão antes de compilar; o gerar-pdf.bat usa essa
    # escolha como padrão e o Enter confirma.
    EscreverArquivoUtf8 -Caminho (Join-Path $grupoDir "template-usado.txt") -Texto ($codigoVersao + "`n")

    # ---------- Compilação pelo gerar-pdf.bat do grupo ----------
    $gerarPdf = Join-Path $grupoDir "gerar-pdf.bat"
    if (-not (Test-Path -LiteralPath $gerarPdf)) {
        Falhar "gerar-pdf.bat nao encontrado no grupo: $gerarPdf"
    }

    Write-Host ""
    Write-Host "Executando gerar-pdf.bat (Enter confirma a versao $codigoVersao) ..." -ForegroundColor Cyan
    $comandoGerar = 'echo.| "' + $gerarPdf + '"'
    Push-Location $grupoDir
    try {
        & cmd.exe /d /c $comandoGerar
        $codigoSaida = $LASTEXITCODE
    }
    finally {
        Pop-Location
    }
    if ($codigoSaida -ne 0) {
        Falhar "gerar-pdf.bat falhou com codigo $codigoSaida. O grupo ficou em $grupoDir para inspecao."
    }

    $saidaDir = Join-Path $grupoDir "saida"
    $pdf = Get-ChildItem -LiteralPath $saidaDir -Filter ("TCC-{0}-v*.pdf" -f $NomeGrupo) -File |
        Sort-Object Name |
        Select-Object -Last 1
    if (-not $pdf) {
        Falhar "O gerar-pdf.bat terminou, mas nenhum PDF foi encontrado em $saidaDir."
    }

    # ---------- Relatório ----------
    $relatorio = New-Object System.Collections.Generic.List[string]
    $relatorio.Add("Relatorio do teste automatico do guia v003")
    $relatorio.Add("Data: " + (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
    $relatorio.Add("Guia: " + $guia)
    $relatorio.Add("Grupo: " + $grupoDir)
    $relatorio.Add("Template: " + $codigoVersao)
    $relatorio.Add("Arquivos gravados: " + $blocos.Count)
    foreach ($bloco in $blocos) {
        $relatorio.Add(("  {0} (linha {1}, {2})" -f $bloco.DestinoRelativo, $bloco.Linha, $bloco.Linguagem))
    }
    $relatorio.Add("Blocos negativos ignorados: " + $ignoradosNegativos)
    $relatorio.Add("Blocos de outras linguagens ignorados: " + $ignoradosOutros)
    $relatorio.Add("PDF: " + $pdf.FullName)
    $relatorio.Add("Bytes: " + $pdf.Length)

    $arquivoHistorico = Join-Path $saidaDir "historico.txt"
    if (Test-Path -LiteralPath $arquivoHistorico) {
        $ultimaLinha = Get-Content -LiteralPath $arquivoHistorico -Encoding UTF8 -Tail 1
        $relatorio.Add("Historico: " + $ultimaLinha)
    }

    $relatorioPath = Join-Path $saidaDir "relatorio-automatico.txt"
    EscreverArquivoUtf8 -Caminho $relatorioPath -Texto (($relatorio -join "`r`n") + "`r`n")

    Write-Host ""
    Write-Host "=== Concluido ===" -ForegroundColor Green
    Write-Host "PDF gerado: $($pdf.FullName)"
    Write-Host "Tamanho: $($pdf.Length) bytes"
    if (Test-Path -LiteralPath $arquivoHistorico) {
        Write-Host ("Historico: " + (Get-Content -LiteralPath $arquivoHistorico -Encoding UTF8 -Tail 1))
    }
    Write-Host "Relatorio: $relatorioPath"

    if ($AbrirPdf) {
        Start-Process -FilePath $pdf.FullName
    }

    exit 0
}
catch {
    Write-Host ""
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
