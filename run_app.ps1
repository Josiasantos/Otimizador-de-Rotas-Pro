# ============================================
# Otimizador de Rotas Pro - PowerShell Utilities
# ============================================
# 
# Uso: .\run_app.ps1 -Command "run"
# Ou:  .\run_app.ps1 -Command "help"
#

param(
    [Parameter(Mandatory=$true)]
    [string]$Command
)

function Show-Menu {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════╗"
    Write-Host "║   Otimizador de Rotas Pro - Utilities    ║"
    Write-Host "╚════════════════════════════════════════════╝"
    Write-Host ""
    Write-Host "Comandos disponíveis:"
    Write-Host ""
    Write-Host "  run          - Executa a aplicação"
    Write-Host "  install      - Instala as dependências"
    Write-Host "  dev          - Instala ferramentas de desenvolvimento"
    Write-Host "  clean        - Limpa cache e arquivos temporários"
    Write-Host "  test         - Executa testes"
    Write-Host "  format       - Formata o código (black)"
    Write-Host "  lint         - Analisa o código (flake8)"
    Write-Host "  help         - Mostra esta mensagem"
    Write-Host ""
    Write-Host "Exemplo: .\run_app.ps1 -Command run"
    Write-Host ""
}

function Run-App {
    Write-Host ""
    Write-Host "[*] Iniciando Otimizador de Rotas Pro..." -ForegroundColor Cyan
    Write-Host ""
    & uv run streamlit run app_logistica.py
}

function Install-Dependencies {
    Write-Host ""
    Write-Host "[*] Instalando dependências..." -ForegroundColor Cyan
    Write-Host ""
    & uv pip install -r requirements.txt
    Write-Host ""
    Write-Host "[✓] Dependências instaladas!" -ForegroundColor Green
}

function Install-DevTools {
    Write-Host ""
    Write-Host "[*] Instalando ferramentas de desenvolvimento..." -ForegroundColor Cyan
    Write-Host ""
    & uv pip install -r requirements-dev.txt
    Write-Host ""
    Write-Host "[✓] Ferramentas instaladas!" -ForegroundColor Green
}

function Clean-Cache {
    Write-Host ""
    Write-Host "[*] Limpando cache e arquivos temporários..." -ForegroundColor Cyan
    Write-Host ""
    
    & uv cache clean
    Get-ChildItem -Path "__pycache__" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
    Get-ChildItem -Path ".pytest_cache" -Recurse -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
    Remove-Item -Path ".coverage" -ErrorAction SilentlyContinue
    
    Write-Host ""
    Write-Host "[✓] Limpeza concluída!" -ForegroundColor Green
}

function Run-Tests {
    Write-Host ""
    Write-Host "[*] Executando testes..." -ForegroundColor Cyan
    Write-Host ""
    & uv run pytest
}

function Format-Code {
    Write-Host ""
    Write-Host "[*] Formatando código com Black..." -ForegroundColor Cyan
    Write-Host ""
    & uv run black *.py
    Write-Host ""
    Write-Host "[✓] Código formatado!" -ForegroundColor Green
}

function Lint-Code {
    Write-Host ""
    Write-Host "[*] Analisando código com Flake8..." -ForegroundColor Cyan
    Write-Host ""
    & uv run flake8 *.py
    Write-Host ""
    Write-Host "[✓] Análise concluída!" -ForegroundColor Green
}

# ============================================
# Main Logic
# ============================================

switch ($Command.ToLower()) {
    "run" {
        Run-App
    }
    "install" {
        Install-Dependencies
    }
    "dev" {
        Install-DevTools
    }
    "clean" {
        Clean-Cache
    }
    "test" {
        Run-Tests
    }
    "format" {
        Format-Code
    }
    "lint" {
        Lint-Code
    }
    "help" {
        Show-Menu
    }
    default {
        Write-Host ""
        Write-Host "[!] Comando não reconhecido: $Command" -ForegroundColor Red
        Write-Host "Digite '.\run_app.ps1 -Command help' para ver opções"
        Write-Host ""
    }
}
