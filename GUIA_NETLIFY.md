# 🚀 GUIA DE HOSPEDAGEM NO NETLIFY

## ✅ Pré-requisitos

1. **GitHub** - Conta ativa (https://github.com)
2. **Netlify** - Conta criada (https://app.netlify.com)
3. **Git** - Instalado no seu computador

---

## 📋 PASSO 1: Preparar o Repositório Git

### 1.1 Inicializar Git (se não existir)
```bash
cd e:\Dickson\cadastro
git init
git config user.name "Seu Nome"
git config user.email "seu.email@exemplo.com"
```

### 1.2 Criar arquivo .gitignore
```
node_modules/
.env
.DS_Store
*.log
ajov_cadastro.db
```

### 1.3 Fazer primeiro commit
```bash
git add .
git commit -m "Inicializar projeto AJOV cadastro"
```

---

## 📦 PASSO 2: Criar Repositório no GitHub

1. Acesse https://github.com/new
2. **Repository name**: `cadastro-ajov` (ou seu nome preferido)
3. **Description**: Ficha de Cadastro - Associação dos Jovens Voluntários
4. Deixe **Public** ou **Private** conforme preferir
5. Clique **Create repository**

### Conectar repositório local ao GitHub:
```bash
cd e:\Dickson\cadastro
git remote add origin https://github.com/SEU_USUARIO/cadastro-ajov.git
git branch -M main
git push -u origin main
```

---

## 🌐 PASSO 3: Conectar ao Netlify

### 3.1 Acessar Netlify
1. Acesse https://app.netlify.com
2. Faça login com sua conta

### 3.2 Conectar repositório GitHub
1. Clique em **Add new site** → **Import an existing project**
2. Selecione **GitHub**
3. Autorize Netlify a acessar seus repositórios
4. Selecione o repositório `cadastro-ajov`

### 3.3 Configurar Build
- **Base directory**: (deixe em branco ou `.`)
- **Build command**: (deixe em branco)
- **Publish directory**: `.` (ou especifique o folder raiz)

Clique **Deploy site**

---

## 🔧 PASSO 4: Configurar Variáveis de Ambiente

No painel do Netlify:
1. Vá para **Site settings** → **Build & deploy** → **Environment**
2. Clique **Edit variables**
3. Adicione as variáveis:

| Variável | Valor | Descrição |
|----------|-------|-----------|
| `EMAIL_CONFIGURADO` | `true` | Habilitar notificações por email |
| `EMAIL_USER` | seu-email@gmail.com | Seu email Gmail |
| `EMAIL_PASSWORD` | sua-senha-app-gmail | Senha de app do Gmail |
| `EMAIL_DESTINATARIO` | admin@ajov.co.mz | Email do administrador |
| `SQLITE_DB_PATH` | `/tmp/ajov_cadastro.db` | Path do banco de dados |

**Nota sobre Gmail**: Você precisa gerar uma [senha de app específica](https://support.google.com/accounts/answer/185833)

---

## 📝 PASSO 5: Configurar Email (Gmail)

### 5.1 Ativar 2FA no Gmail
1. Acesse https://myaccount.google.com
2. Vá em **Security**
3. Ative **2-Step Verification**

### 5.2 Gerar Senha de App
1. Acesse https://myaccount.google.com/apppasswords
2. Selecione **Mail** e **Windows Computer**
3. Copie a senha de 16 caracteres
4. Use esta senha em `EMAIL_PASSWORD` no Netlify

---

## 🔍 PASSO 6: Validar Deploy

### 6.1 Verificar URL
No painel Netlify, você verá uma URL como:
```
https://seu-site-random.netlify.app
```

### 6.2 Testar formulário
1. Abra a URL no navegador
2. Preencha o formulário
3. Clique em enviar
4. Você deve receber:
   - ✅ Mensagem de sucesso
   - ✅ Email de confirmação
   - ✅ Email ao administrador

---

## 🐛 Troubleshooting

### API retorna 404
```
❌ Erro: Endpoint não encontrado
```
**Solução**: Aguarde alguns minutos para deploy completar. Limpe cache (Ctrl+Shift+Del)

### Erro ao enviar email
```
❌ Erro ao enviar - Error sending mail
```
**Solução**: Verifique credenciais Gmail em **Site settings** → **Environment**

### Banco de dados vazio após deploy
A primeira execução cria o banco em memória. Para persistência:
```
SQLITE_DB_PATH = /tmp/ajov_cadastro.db
```

---

## 📱 Atualizar Código

Qualquer alteração que você fazer localmente:

```bash
git add .
git commit -m "Descrição das mudanças"
git push origin main
```

Netlify fará deploy automaticamente! ✨

---

## 🎯 Status Final

Após estes passos:
- ✅ Aplicação rodando em `https://seu-site.netlify.app`
- ✅ Formulário acessível publicamente
- ✅ Emails configurados
- ✅ Banco de dados funcional
- ✅ Backups automáticos

**Parabéns! 🎉 Sua plataforma está no ar!**
