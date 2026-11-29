<#
.SYNOPSIS
    Deploy completo del sitio: build -> commit/push de main -> publicación de dist en gh-pages.

.DESCRIPTION
    Fases:
      1. Verifica el token contra el remoto (falla antes de tocar nada si no sirve).
      2. Build de producción (vite).
      3. Commit + push de main (con la identidad git de esta carpeta).
      4. Publica dist/ en la rama gh-pages (creándola si no existe).

    SEGURIDAD DEL TOKEN (reglas de credenciales de la carpeta OlympusDCM):
      - El token NUNCA se escribe en el repositorio, en configs, en URLs de remote,
        en scripts ni en notas: este fichero no lo contiene.
      - Se toma de $env:GITHUB_TOKEN o se pide con input enmascarado (Read-Host).
      - Vive sólo en un fichero temporal con formato URL (UTF-8 sin BOM, barras "/",
        salto de línea final) y se BORRA SIEMPRE al terminar, aunque falle.

.PARAMETER Message
    Mensaje de commit para main. Por defecto: "deploy: yyyy-MM-dd HH:mm".

.PARAMETER SkipBuild
    Reutiliza dist/ existente en vez de ejecutar npm run build.

.PARAMETER SkipMain
    No hace commit ni push de main; sólo publica gh-pages.

.PARAMETER SkipPages
    No publica gh-pages; sólo hace commit/push de main.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\deploy.ps1
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\deploy.ps1 -Message "nuevo hero" -SkipBuild
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\deploy.ps1 -SkipMain     # sólo publicar dist
#>
[CmdletBinding()]
param(
    [string]$Message,
    [switch]$SkipBuild,
    [switch]$SkipMain,
    [switch]$SkipPages
)

# Este script vive en C:\Users\rowel\Desktop\Trabajo\OlympusDCM\... -> identidad OlympusDCM
$ExpectedName  = 'OlympusDCM'
$ExpectedEmail = 'olympusdcm@gmail.com'
$ExpectedOrg   = 'OlympusDCM'

Set-Location $PSScriptRoot

function Step($text) { Write-Host "`n=== $text" -ForegroundColor Cyan }
$script:Failed = $null

# ---------------------------------------------------------------- token ----
$token = $env:GITHUB_TOKEN
if (-not $token) {
    Write-Host 'Introduce el token de GitHub (se pide enmascarado y NO se guarda en ningún sitio):' -ForegroundColor Yellow
    $secure = Read-Host -AsSecureString 'Token'
    $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    try     { $token = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
}
if (-not $token) { Write-Host 'ERROR: no se recibió token.' -ForegroundColor Red; exit 1 }

# Fichero temporal con formato URL (nunca con barras invertidas en el nombre)
$CredFile  = ("$env:TEMP/gitcred-olympus-" + [guid]::NewGuid().ToString('N')) -replace '\\', '/'
$CredLines = "https://x-access-token:$token@github.com`n"
$Worktree  = $null

# git con credenciales SÓLO para este comando (helper del sistema desactivado)
function Invoke-Git {
    param([string[]]$Arguments, [string]$In = '')
    $argv = @()
    if ($In) { $argv += @('-C', $In) }
    $argv += @('-c', 'credential.helper=', '-c', "credential.helper=store --file=$CredFile")
    $argv += $Arguments
    $out = & git @argv
    if ($LASTEXITCODE -ne 0) { throw "git $($Arguments -join ' ') -> exit $LASTEXITCODE" }
    return $out
}

try {
    # UTF-8 sin BOM + salto de línea final (formato exigido por git)
    [System.IO.File]::WriteAllText($CredFile, $CredLines, (New-Object System.Text.UTF8Encoding($false)))

    # ---------------------------------------------------- precondiciones ----
    $remoteUrl = git config --get remote.origin.url
    if (-not $remoteUrl) { throw 'No hay remote "origin" configurado.' }
    if ($remoteUrl -notmatch "github\.com/$ExpectedOrg/") {
        throw "El remoto no pertenece a la organización esperada ($ExpectedOrg): $remoteUrl"
    }

    Step "Verificando token ($remoteUrl)"
    $heads = Invoke-Git -Arguments @('ls-remote', '--heads', 'origin')
    if (-not $heads) { throw 'El token no puede leer el repositorio (¿caducado o sin permisos?).' }
    Write-Host "OK: $($heads.Count) rama(s) visibles en origin." -ForegroundColor Green

    # ------------------------------------------------------------- build ----
    if (-not $SkipBuild) {
        Step 'Build de producción'
        $npm = $null
        if (Get-Command npm.cmd -ErrorAction SilentlyContinue) { $npm = 'npm.cmd' }
        elseif (Get-Command npm -ErrorAction SilentlyContinue) { $npm = 'npm' }
        else { throw 'npm no está en el PATH.' }
        & $npm run build
        if ($LASTEXITCODE -ne 0) { throw 'npm run build falló.' }
    }
    if (-not (Test-Path (Join-Path $PSScriptRoot 'dist\index.html'))) {
        throw 'No existe dist\index.html; ejecuta sin -SkipBuild.'
    }

    # -------------------------------------------------------------- main ----
    if (-not $SkipMain) {
        Step 'main: identidad + commit + push'

        $name  = git config user.name
        $email = git config user.email
        if ($name -ne $ExpectedName -or $email -ne $ExpectedEmail) {
            Write-Warning "Identidad local '$name <$email>' incorrecta; se corrige a '$ExpectedName <$ExpectedEmail>'."
            git config user.name  $ExpectedName
            git config user.email $ExpectedEmail
        }

        git add -A
        if ($LASTEXITCODE -ne 0) { throw 'git add falló.' }

        $pending = @(git status --porcelain)
        if ($pending.Count -gt 0) {
            if (-not $Message) { $Message = 'deploy: ' + (Get-Date -Format 'yyyy-MM-dd HH:mm') }
            git commit -m $Message
            if ($LASTEXITCODE -ne 0) { throw 'git commit falló.' }
        } else {
            Write-Host 'Sin cambios que commitear en main.'
        }

        $null = Invoke-Git -Arguments @('push', 'origin', 'main')
        Write-Host 'main actualizado en origin.' -ForegroundColor Green
    }

    # ---------------------------------------------------------- gh-pages ----
    if (-not $SkipPages) {
        Step 'gh-pages: publicar dist/'

        $pagesExists = [bool](Invoke-Git -Arguments @('ls-remote', '--heads', 'origin', 'gh-pages'))
        if ($pagesExists) { $null = Invoke-Git -Arguments @('fetch', 'origin', 'gh-pages') }

        & git worktree prune
        $Worktree = ("$env:TEMP/olympus-ghp-" + [guid]::NewGuid().ToString('N')) -replace '\\', '/'

        if ($pagesExists) {
            $null = Invoke-Git -Arguments @('worktree', 'add', '--force', '--detach', $Worktree, 'origin/gh-pages')
        } else {
            $null = Invoke-Git -Arguments @('worktree', 'add', '--force', '--detach', $Worktree, 'HEAD')
            $null = Invoke-Git -Arguments @('checkout', '--orphan', 'gh-pages') -In $Worktree
        }

        # Deja el worktree limpio y cópialo desde dist/ (incluye CNAME -> dominio propio)
        Get-ChildItem -Force $Worktree | Where-Object { $_.Name -ne '.git' } |
            Remove-Item -Recurse -Force
        Get-ChildItem -Force (Join-Path $PSScriptRoot 'dist') |
            Copy-Item -Destination $Worktree -Recurse -Force

        $null = Invoke-Git -Arguments @('add', '-A') -In $Worktree
        $pendingPages = @(Invoke-Git -Arguments @('status', '--porcelain') -In $Worktree)

        if ($pendingPages.Count -eq 0) {
            Write-Host 'gh-pages ya está publicado; sin cambios.' -ForegroundColor Green
        } else {
            $mainSha = git rev-parse --short HEAD
            $deployMsg = "deploy: $mainSha ($((Get-Date -Format 'yyyy-MM-dd HH:mm')))"
            $null = Invoke-Git -Arguments @('commit', '-m', $deployMsg) -In $Worktree
            $null = Invoke-Git -Arguments @('push', 'origin', 'HEAD:gh-pages') -In $Worktree
            Write-Host "gh-pages publicado ($deployMsg)." -ForegroundColor Green
        }
    }

    Step 'Listo'
    Write-Host '  https://olympusdcm.com' -ForegroundColor Green
    Write-Host '  https://olympusdcm.github.io/Company_website/' -ForegroundColor Green
    Write-Host '  (Pages tarda ~30-60 s en reconstruir tras cada push)'
}
catch {
    $script:Failed = $_
    Write-Host "`nFALLO: $_" -ForegroundColor Red
}
finally {
    if ($Worktree) { & git worktree remove --force $Worktree 2>$null | Out-Null; & git worktree prune | Out-Null }
    if (Test-Path -LiteralPath $CredFile) { Remove-Item -LiteralPath $CredFile -Force }
    $token = $null; $CredLines = $null; [System.GC]::Collect()
}

if ($script:Failed) { exit 1 }
exit 0
