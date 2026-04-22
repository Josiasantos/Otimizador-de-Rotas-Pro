@echo off
REM ==============================================
REM Otimizador de Rotas Pro - Utility Scripts
REM ==============================================

setlocal enabledelayedexpansion

if "%1"=="" goto menu

:menu
cls
echo.
echo ╔════════════════════════════════════════════╗
echo ║   Otimizador de Rotas Pro - Menu Utilitario║
echo ╚════════════════════════════════════════════╝
echo.
echo Comandos disponiveis:
echo.
echo   run          - Executa a aplicacao
echo   install      - Instala as dependencias
echo   dev          - Instala ferramentas de desenvolvimento
echo   clean        - Limpa cache e arquivos temporarios
echo   test         - Executa testes
echo   format       - Formata o codigo (black)
echo   lint         - Analisa o codigo (flake8)
echo   help         - Mostra esta mensagem
echo.
echo Exemplo: run_app.bat run
echo.

goto :eof

if "%1"=="run" goto run
if "%1"=="install" goto install
if "%1"=="dev" goto dev
if "%1"=="clean" goto clean
if "%1"=="test" goto test
if "%1"=="format" goto format
if "%1"=="lint" goto lint
if "%1"=="help" goto menu

:run
echo.
echo [*] Iniciando Otimizador de Rotas Pro...
echo.
uv run streamlit run app_logistica.py
goto :eof

:install
echo.
echo [*] Instalando dependencias...
echo.
uv pip install -r requirements.txt
echo.
echo [✓] Dependencias instaladas!
goto :eof

:dev
echo.
echo [*] Instalando ferramentas de desenvolvimento...
echo.
uv pip install -r requirements-dev.txt
echo.
echo [✓] Ferramentas instaladas!
goto :eof

:clean
echo.
echo [*] Limpando cache e arquivos temporarios...
echo.
uv cache clean
if exist __pycache__ rmdir /s /q __pycache__
if exist .pytest_cache rmdir /s /q .pytest_cache
if exist .coverage del .coverage
echo.
echo [✓] Limpeza concluida!
goto :eof

:test
echo.
echo [*] Executando testes...
echo.
uv run pytest
goto :eof

:format
echo.
echo [*] Formatando codigo com Black...
echo.
uv run black *.py
echo.
echo [✓] Codigo formatado!
goto :eof

:lint
echo.
echo [*] Analisando codigo com Flake8...
echo.
uv run flake8 *.py
echo.
echo [✓] Analise concluida!
goto :eof

echo.
echo [!] Comando nao reconhecido: %1
echo Digite 'run_app.bat help' para ver opcoes
echo.
