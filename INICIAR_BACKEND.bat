@echo off
REM ============================================
REM Script para iniciar o Backend AJOV
REM ============================================

echo.
echo 🚀 INICIANDO BACKEND AJOV
echo ============================================
echo.

cd /d "%~dp0\backend"

echo 📦 Verificando dependências...
if not exist "node_modules" (
    echo ⏳ Instalando dependências (primeira vez)...
    call npm install
) else (
    echo ✅ Dependências já instaladas
)

echo.
echo 🔧 Iniciando servidor...
echo.

npm start

pause
