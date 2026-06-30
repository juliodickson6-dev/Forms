# ⚡ DEPLOYMENT RÁPIDO - NETLIFY

## 🔥 TL;DR (5 minutos)

### 1️⃣ Prepare seu código
```bash
cd e:\Dickson\cadastro
git init
git add .
git commit -m "Initial commit"
```

### 2️⃣ Crie repositório no GitHub
- Vá em https://github.com/new
- Crie um repositório `cadastro-ajov`
- Copie o comando que aparece:
```bash
git remote add origin https://github.com/SEU_USUARIO/cadastro-ajov.git
git branch -M main
git push -u origin main
```

### 3️⃣ Deploy no Netlify
1. Acesse https://app.netlify.com
2. Clique **Add new site** → **Import an existing project**
3. Selecione **GitHub** e autorize
4. Selecione seu repositório
5. Clique **Deploy site**

### 4️⃣ Configure ambiente
No painel Netlify:
- **Site settings** → **Build & deploy** → **Environment**
- Adicione variáveis (copie de `.env.example`)

### 5️⃣ Pronto! 🎉
Sua URL está em: **Production deploys** → **URL do site**

---

## 🔗 Links Importantes

| Serviço | Link | Ação |
|---------|------|------|
| **GitHub** | https://github.com | Criar repositório |
| **Netlify** | https://app.netlify.com | Deploy automático |
| **Gmail App Passwords** | https://myaccount.google.com/apppasswords | Senha de email |
| **Seu Site** | https://seu-site.netlify.app | Acessar aplicação |

---

## ✅ Checklist de Deploy

- [ ] Git inicializado e commitado
- [ ] Repositório criado no GitHub
- [ ] Código enviado para GitHub (git push)
- [ ] Netlify conectado ao GitHub
- [ ] Variáveis de ambiente configuradas
- [ ] Deploy concluído com sucesso
- [ ] Site acessível em https://seu-site.netlify.app
- [ ] Formulário preenchendo e enviando
- [ ] Email de confirmação recebido

---

## 🆘 Erros Comuns

| Erro | Solução |
|------|---------|
| Deploy falha | Aguarde 2-3 minutos, recarregue |
| API 404 | Limpe cache (Ctrl+Shift+Del) e aguarde |
| Email não envia | Verifique credenciais em Environment |
| Site branco | Verifique publicar corretamente em raiz (`.`) |

---

## 📞 Suporte

Documentação completa em: `GUIA_NETLIFY.md`
