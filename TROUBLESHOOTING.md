# 🔧 TROUBLESHOOTING RÁPIDO - Email AJOV

## ⚡ Problema: Módulo não encontrado

Se você receber erro como:
```
Error: Cannot find module 'dotenv'
Error: Cannot find module 'express'
```

**SOLUÇÃO RÁPIDA:**
```bash
cd backend
npm ci
npm start
```

## ⚡ Problema: npm não instala nada

Se `npm install` mostra "up to date" mas node_modules vazio:

```bash
cd backend
npm cache clean --force
rm -Recurse -Force node_modules -ErrorAction SilentlyContinue
del package-lock.json
npm install
```

## ⚡ Problema: Servidor não inicia

```
1. Verifique se está na pasta backend:
   cd "e:\Dickson\cadastro\backend"

2. Verifique package.json:
   npm run

3. Inicie:
   npm start
```

## 📧 Como Testar o Email

1. **Servidor rodando:**
   ```
   ✅ Servidor rodando em http://localhost:3000
   ```

2. **Abra em browser:**
   - `file:///e:/Dickson/cadastro/cadastro_ajov.html`

3. **Preencha o formulário e clique Enviar**

4. **Receba o email em juliodickson6@gmail.com**

## 📋 Checklist Final

- [ ] Node.js v14+ instalado
- [ ] `npm install` completado sem erros
- [ ] `.env` preenchido com senha de app do Gmail
- [ ] `npm start` mostra "✅ Servidor rodando"
- [ ] HTML abre no navegador
- [ ] Formulário preenche sem erros
- [ ] Email recebido após envio

## 🆘 Suporte Rápido

| Erro | Solução |
|------|---------|
| `Cannot find module` | `npm install` novamente |
| `Port 3000 in use` | Mude `PORT=3001` em .env |
| `No email received` | Verifique SPAM, ajuste EMAIL_PASSWORD |
| `CORS error` | Verifique `CORS_ORIGIN=*` em .env |

---
**Tudo configurado!** Quando o usuário clicar em enviar, você recebe o email! 🎉
