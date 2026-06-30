@echo off
REM Script para enviar código para GitHub e Netlify automaticamente

cls
echo.
echo ============================================================
echo 🚀 ENVIAR PARA GITHUB E NETLIFY
echo ============================================================
echo.

REM Verificar se git está instalado
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git não está instalado!
    echo Baixe em: https://git-scm.com/download/win
    pause
    exit /b 1
)

REM Verificar se estamos em um repositório git
if not exist .git (
    echo ❌ Este não é um repositório Git!
    echo.
    echo Inicialize com:
    echo   git init
    echo   git remote add origin https://github.com/SEU_USUARIO/cadastro-ajov.git
    pause
    exit /b 1
)

REM Verificar status
echo 📋 Status do repositório:
git status --short
echo.

REM Perguntar descrição do commit
set /p DESCRICAO="📝 Descrição das mudanças (ou Enter para 'Atualização'): "
if "%DESCRICAO%"=="" set DESCRICAO=Atualização

REM Adicionar tudo
echo.
echo 📦 Adicionando arquivos...
git add .

REM Fazer commit
echo 💾 Criando commit...
git commit -m "%DESCRICAO%"

if errorlevel 1 (
    echo ⚠️  Nenhuma mudança para commit
    pause
    exit /b 1
)

REM Push para GitHub
echo.
echo 🚀 Enviando para GitHub...
git push origin main

if errorlevel 1 (
    echo ❌ Erro ao fazer push!
    echo Verifique sua conexão de internet e credenciais.
    pause
    exit /b 1
)

REM Mensagem de sucesso
echo.
echo ============================================================
echo ✅ ENVIADO COM SUCESSO!
echo ============================================================
echo.
echo 📍 Seu código está no GitHub
echo 🌐 Netlify fará deploy automaticamente em alguns segundos
echo 🔗 Acompanhe em: https://app.netlify.com
echo.
pause
