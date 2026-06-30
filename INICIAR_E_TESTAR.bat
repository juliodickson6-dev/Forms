@echo off
chcp 65001 >nul
REM Script para iniciar o sistema rapidamente
REM Duplo-clique para executar

cls
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║       SISTEMA DE CADASTRO AJOV - INICIALIZAÇÃO RÁPIDA     ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Verificar se estamos na pasta correta
if not exist "backend" (
    echo [❌ ERRO] Pasta 'backend' não encontrada!
    echo.
    echo Execute este script na RAIZ do projeto, não dentro de subpastas.
    echo.
    pause
    exit /b 1
)

REM Verificar Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [❌ ERRO] Node.js não está instalado!
    echo.
    echo Instale Node.js de: https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo [✅] Node.js instalado: 
node --version

REM Ir para pasta backend
cd backend

echo.
echo [📋] Executando diagnóstico...
echo.

REM Executar diagnóstico
node diagnostic.js
if errorlevel 1 (
    echo.
    echo [❌ ERRO] Diagnóstico encontrou problemas!
    echo.
    echo Execute: npm install
    echo.
    pause
    exit /b 1
)

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                INICIANDO SERVIDOR                          ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo [⏳] Iniciando... (aguarde 3 segundos)
echo.

timeout /t 3 /nobreak

REM Iniciar npm
echo [🚀] npm start
npm start
