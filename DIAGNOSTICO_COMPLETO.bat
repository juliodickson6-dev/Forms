@echo off
REM Script de diagnóstico COMPLETO - Testa tudo passo a passo
REM Execute: DIAGNOSTICO_COMPLETO.bat

echo.
echo =========================================================
echo    DIAGNOSTICO COMPLETO - EMAIL FALHA AO ENVIAR
echo =========================================================
echo.

cd backend

REM Passo 1: Testar arquivo .env
echo [1/4] Verificando arquivo .env...
if not exist .env (
    echo.
    echo ❌ ERRO CRÍTICO: Arquivo .env NAO ENCONTRADO!
    echo.
    echo Solução:
    echo   1. Copy .env.example .env
    echo   2. Edite .env e preencha EMAIL_USER e EMAIL_PASSWORD
    echo   3. Rode este script novamente
    echo.
    pause
    exit /b 1
)
echo ✅ Arquivo .env encontrado

REM Passo 2: Teste de email avançado
echo.
echo [2/4] Testando credenciais de email...
echo Executando teste avançado...
echo.
call node test-email-advanced.js

if errorlevel 1 (
    echo.
    echo ❌ ERRO no teste de email!
    echo.
    echo Próximo passo:
    echo   1. Verifique a mensagem de erro acima
    echo   2. Se erro de autenticação:
    echo      - Gere nova senha em: https://myaccount.google.com/apppasswords
    echo      - Atualize EMAIL_PASSWORD em .env
    echo   3. Rode este script novamente
    echo.
    pause
    exit /b 1
)

REM Passo 3: Iniciar servidor
echo.
echo [3/4] Iniciando servidor...
echo.
start cmd /k "npm start"

REM Aguardar servidor iniciar
timeout /t 3 /nobreak

REM Passo 4: Teste do formulário
echo.
echo [4/4] Instruções para testar...
echo.
echo ✅ Servidor iniciado em http://localhost:3000
echo.
echo Próximos passos:
echo   1. Abra http://localhost:3000 no navegador
echo   2. Preencha o formulário completo
echo   3. Clique em ENVIAR
echo   4. Verifique se email chegou (verifique SPAM também)
echo.
echo Se AINDA der erro:
echo   1. Pressione F12 no navegador
echo   2. Vá para ABA "CONSOLE"
echo   3. Procure por mensagens de erro VERMELHAS
echo   4. Screenshot da mensagem de erro
echo   5. Mostre para suporte
echo.
pause
