# Instala o WSL com Ubuntu no Windows (passo 1 do GuardAI).
# Rode no PowerShell como ADMINISTRADOR:
#   Set-ExecutionPolicy -Scope Process Bypass -Force; .\instalar-wsl.ps1

$ErrorActionPreference = "Stop"

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
         ).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) {
    Write-Host "Abra o PowerShell como Administrador e rode de novo." -ForegroundColor Red
    exit 1
}

# 'wsl -l -q' devolve texto em UTF-16; remove os caracteres nulos para comparar
$distros = ""
try { $distros = (wsl.exe -l -q 2>$null | Out-String) -replace "`0", "" } catch { }

if ($distros -match "Ubuntu") {
    Write-Host "Ubuntu ja esta instalado no WSL." -ForegroundColor Green
    Write-Host "Proximo passo: abra o 'Ubuntu' pelo menu Iniciar e rode o script setup-guardai.sh."
    exit 0
}

Write-Host "Instalando WSL + Ubuntu (pode demorar alguns minutos)..." -ForegroundColor Cyan
wsl.exe --install -d Ubuntu

Write-Host ""
Write-Host "Pronto. Agora:" -ForegroundColor Green
Write-Host "  1. Reinicie o computador se o Windows pedir."
Write-Host "  2. Abra o 'Ubuntu' pelo menu Iniciar e crie seu usuario e senha do Linux."
Write-Host "  3. No Ubuntu, rode:"
Write-Host "     curl -fsSL https://raw.githubusercontent.com/luisfelipecorrea/guardai/main/scripts/setup-guardai.sh | bash"
