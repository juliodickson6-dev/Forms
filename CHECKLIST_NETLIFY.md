# 📋 CHECKLIST DE DEPLOYMENT PARA NETLIFY

## 🎯 Objetivo
Hospedar sua plataforma AJOV no Netlify com domínio app.netlify.com em apenas 5 passos.

---

## ✅ PASSO 1: VERIFICAÇÃO LOCAL (2 minutos)

Abra PowerShell e execute:

```powershell
# ✅ Verificar Node.js
node --version

# ✅ Verificar Git
git --version

# ✅ Verificar estrutura do projeto
ls e:\Dickson\cadastro\
```

**Arquivo esperado:**
- ✅ `index.html` (formulário frontend)
- ✅ `netlify.toml` (configuração Netlify)
- ✅ `functions/api.js` (backend serverless)
- ✅ `package.json` (dependências)

---

## ✅ PASSO 2: CONFIGURAR GIT (3 minutos)

```powershell
# Navegar para o projeto
cd e:\Dickson\cadastro

# Inicializar Git (se não existir)
git init

# Configurar usuário
git config user.name "Seu Nome"
git config user.email "seu.email@gmail.com"

# Fazer primeiro commit
git add .
git commit -m "Inicializar projeto AJOV para Netlify"

# Verificar commits
git log --oneline
```

**Saída esperada:**
```
[main] Inicializar projeto AJOV para Netlify
```

---

## ✅ PASSO 3: CRIAR REPOSITÓRIO NO GITHUB (2 minutos)

1. **Abrir navegador**: https://github.com/new
2. **Preencher:**
   - Repository name: `cadastro-ajov`
   - Description: `Plataforma de Cadastro - AJOV`
   - Visibility: `Public` (para Netlify acessar)
3. **Clicar**: Create repository

**Será exibido um comando como:**
```bash
git remote add origin https://github.com/SEUSUSERNAME/cadastro-ajov.git
git branch -M main
git push -u origin main
```

---

## ✅ PASSO 4: ENVIAR CÓDIGO PARA GITHUB (1 minuto)

```powershell
# Copie e execute os comandos do GitHub (ver acima)

# Exemplo:
git remote add origin https://github.com/seu-usuario/cadastro-ajov.git
git branch -M main
git push -u origin main

# Será pedido seu usuário e senha (use token de acesso)
```

**Verificar:**
- Acesse https://github.com/seu-usuario/cadastro-ajov
- Veja seus arquivos lá? ✅ Sucesso!

---

## ✅ PASSO 5: DEPLOY NO NETLIFY (3 minutos)

### 5.1 Acessar Netlify
1. Abra https://app.netlify.com
2. Faça login (ou crie conta gratuitamente)
3. Clique **Add new site**

### 5.2 Conectar GitHub
1. Selecione **Import an existing project**
2. Escolha **GitHub**
3. Autorize Netlify a acessar seus repositórios
4. Selecione seu repositório `cadastro-ajov`

### 5.3 Configurar Build
- **Base directory**: (deixe vazio)
- **Build command**: (deixe vazio)
- **Publish directory**: `.` ou vazio
- Clique **Deploy site**

**Aguarde:** 2-3 minutos para deploy completar

---

## ✅ PASSO 6: CONFIGURAR EMAIL (2 minutos)

No painel do Netlify:

1. Vá para **Site settings**
2. Selecione **Build & deploy**
3. Clique em **Environment**
4. Clique **Edit variables**
5. Adicione estas variáveis:

| Nome | Valor | Exemplo |
|------|-------|---------|
| `EMAIL_CONFIGURADO` | `true` | true |
| `EMAIL_USER` | Seu email Gmail | seu-email@gmail.com |
| `EMAIL_PASSWORD` | Senha de app Google | xxxx xxxx xxxx xxxx |
| `EMAIL_DESTINATARIO` | Email admin | admin@ajov.co.mz |

### ⚠️ IMPORTANTE - Gerar Senha de App Google:
1. Acesse https://myaccount.google.com/security
2. Ative **2-Step Verification**
3. Vá para https://myaccount.google.com/apppasswords
4. Selecione **Mail** e **Windows Computer**
5. Google gera uma senha de 16 caracteres
6. Copie e use em `EMAIL_PASSWORD`

---

## ✅ PASSO 7: TESTAR DEPLOY (2 minutos)

### 7.1 Acessar o site
1. No painel Netlify, vá para **Deploys**
2. Clique na URL gerada (algo como `https://seu-site-xxxxx.netlify.app`)
3. Seu formulário deve carregar ✅

### 7.2 Testar formulário
1. Preencha todos os campos
2. Clique **Enviar Cadastro**
3. Você deve ver:
   - ✅ Mensagem "Cadastro criado com sucesso"
   - ✅ Email de confirmação recebido

---

## 📊 RESUMO DO PROGRESSO

```
[ ✅ ] Verificar ambiente local (Node.js, Git)
[ ✅ ] Configurar Git e fazer commit
[ ✅ ] Criar repositório no GitHub
[ ✅ ] Enviar código (git push)
[ ✅ ] Deploy automático no Netlify
[ ✅ ] Configurar variáveis de ambiente
[ ✅ ] Configurar credenciais de email
[ ✅ ] Testar funcionamento completo

🎉 PLATAFORMA NO AR! 🎉
```

---

## 🆘 ERROS COMUNS E SOLUÇÕES

### ❌ "Git não reconhecido"
**Solução**: Instale Git em https://git-scm.com/download/win

### ❌ "Deploy falha"
**Solução**: 
- Aguarde 2-3 minutos
- Verifique se `netlify.toml` existe na raiz
- Recarregue a página do Netlify

### ❌ "API retorna 404"
**Solução**:
- Limpe cache do navegador (Ctrl+Shift+Del)
- Aguarde deploy completar
- Verifique console (F12) para detalhes

### ❌ "Email não funciona"
**Solução**:
- Verifique senha de app (não a senha do Gmail)
- Ative 2FA no Gmail primeiro
- Aguarde redeploy do Netlify após alterar variáveis

---

## 📞 PRÓXIMOS PASSOS

Após deploy bem-sucedido:

1. **Domínio customizado** (opcional)
   - Vá em **Site settings** → **Domain settings**
   - Adicione seu domínio (ex: cadastro.ajov.co.mz)

2. **HTTPS automático**
   - Netlify ativa automaticamente
   - Certifique verificado em 24h

3. **Monitoramento**
   - Acesse **Analytics** para ver acessos
   - Verifique **Deploy history** para histórico

4. **Atualizações futuras**
   - Faça mudanças no código local
   - Execute `git add .` → `git commit` → `git push`
   - Netlify faz deploy automaticamente!

---

## 🎉 PARABÉNS!

Sua plataforma está:
- ✅ Hospedada no Netlify
- ✅ Acessível publicamente
- ✅ Com domínio `*.netlify.app`
- ✅ Com HTTPS seguro
- ✅ Com email funcionando
- ✅ Pronta para receber cadastros!

**URL do seu site**: https://seu-site-xxxxx.netlify.app

Compartilhe este link com seus voluntários! 🚀
