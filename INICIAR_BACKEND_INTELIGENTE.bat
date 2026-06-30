@echo off
REM Script de inicialização inteligente do backend
REM Verifica .env, testa email e inicia servidor

cd backend

echo.
echo =========================================================
echo    AJOV CADASTRO - INICIALIZAÇÃO INTELIGENTE
echo =========================================================
echo.

REM Verificar se .env existe
if not exist .env (
    echo ❌ ERRO: Arquivo .env NÃO encontrado!
    echo.
    echo Criando .env a partir de .env.example...
    copy .env.example .env
    echo ✅ Arquivo .env criado!
    echo.
    echo ⚠️  IMPORTANTE: Edite o arquivo .env e preencha:
    echo    - EMAIL_USER: seu email Gmail
    echo    - EMAIL_PASSWORD: senha de app do Gmail
    echo.
    pause
)

REM Verificar se node_modules existe
if not exist node_modules (
    echo 📦 Instalando dependências...
    call npm install
    if errorlevel 1 (
        echo ❌ Erro ao instalar dependências!
        pause
        exit /b 1
    )
    echo ✅ Dependências instaladas!
)

REM Rodar diagnóstico
echo.
echo 🔍 Executando diagnóstico...
echo.
call node check-setup.js

echo.
echo ✅ Iniciando servidor...
echo.

REM Iniciar servidor
npm start

pause
