# 🚀 REFERÊNCIA RÁPIDA - CADASTRO AJOV

## ⚡ INICIAR TUDO EM 3 PASSOS

### 1️⃣ Diagnóstico
```bash
cd backend
node diagnostic.js
```

### 2️⃣ Iniciar Servidor
```bash
npm start
```

### 3️⃣ Abrir no Navegador
```
http://localhost:3000
```

---

## 🎯 COMANDOS PRINCIPAIS

| Comando | O que faz |
|---------|----------|
| `npm install` | Instalar dependências |
| `npm start` | Iniciar servidor |
| `node diagnostic.js` | Verificar sistema |
| `node test-send.js` | Testar API |
| `INICIAR_E_TESTAR.bat` | Duplo-clique para iniciar |

---

## 🐛 SE HOUVER ERRO

### Erro: "Não foi possível conectar"
```bash
cd backend
npm start
```
**Causa:** Backend não está rodando

### Erro: "node_modules não encontrado"
```bash
cd backend
npm install
npm start
```
**Causa:** Dependências não instaladas

### Erro: "Validação falhou"
Verifique F12 → Console no navegador
**Causa:** Campos obrigatórios faltando

### Erro: "node: command not found"
Instale Node.js: https://nodejs.org/
**Causa:** Node.js não está instalado

### Erro: "Porta 3000 em uso"
Edite `backend/.env`:
```
PORT=3001
```
Reinicie: `npm start`

---

## 📁 ESTRUTURA IMPORTANTE

```
e:\Dickson\cadastro\
├── index.html                    ← Frontend
├── INICIAR_E_TESTAR.bat         ← Clique para iniciar
│
├── backend/
│   ├── package.json              ← Dependências
│   ├── .env                       ← Configurações
│   ├── server.js                 ← Servidor
│   ├── npm start
│   ├── ajov_cadastro.db          ← Banco de dados (criado automaticamente)
│   │
│   ├── controllers/
│   │   └── cadastroController.js ← Lógica
│   ├── services/
│   │   └── emailService.js       ← Emails
│   ├── routes/
│   │   └── cadastro.js           ← Rotas
│   ├── database/
│   │   └── connection.js         ← BD
│   │
│   ├── diagnostic.js              ← Diagnóstico ✨
│   ├── test-send.js               ← Testes ✨
│   │
│   ├── data-backup/               ← Backups
│   ├── uploads/                   ← Arquivos
│   └── node_modules/              ← Dependências instaladas
│
├── RELATORIO_FINAL_CORRECOES.md   ← Detalhes técnicos
├── RESOLVER_ERRO_RAPIDO.md        ← Troubleshooting
└── VERIFICACAO_CORRECOES.md       ← Checklist
```

---

## 🔧 CONFIGURAÇÃO (.env)

Se quiser mudar porta ou email:

```bash
# backend/.env

# Servidor
PORT=3000

# CORS
CORS_ORIGIN=*

# Email (opcional - cadastro funciona sem)
EMAIL_USER=seu-email@gmail.com
EMAIL_PASSWORD=sua-senha-app
EMAIL_DESTINATARIO=destino@email.com

# Caminhos
DATABASE_PATH=./ajov_cadastro.db
DATA_BACKUP_DIR=./data-backup
UPLOADS_DIR=./uploads
```

---

## ✅ VALIDAR FUNCIONAMENTO

```bash
# Terminal 1 - Backend
cd backend
npm start

# Terminal 2 - Testes
cd backend
node test-send.js
```

Ou no navegador:
1. http://localhost:3000
2. Preencha o formulário
3. Clique "Enviar"
4. Aguarde "✅ Sucesso!"

---

## 📊 BANCO DE DADOS

### Ver dados salvos
```bash
# O banco está em:
e:\Dickson\cadastro\backend\ajov_cadastro.db

# E também em backup:
e:\Dickson\cadastro\backend\data-backup\
```

### Limpar tudo (recomeçar)
```bash
cd backend
del ajov_cadastro.db
npm start
```

---

## 📧 EMAIL

### Se receber erro com email:

1. **Opção 1:** Desabilitar email (comentar em .env)
   ```
   # EMAIL_USER=seu-email@gmail.com
   # EMAIL_PASSWORD=sua-senha-app
   ```
   ✅ Cadastro vai funcionar normalmente

2. **Opção 2:** Usar senha de app do Gmail
   - Acesso: https://myaccount.google.com/apppasswords
   - Gere uma nova senha para seu app
   - Cole em `.env` → `EMAIL_PASSWORD`

---

## 🔍 DEBUG

### Ver logs detalhados

**Terminal do backend:**
```
📥 [CADASTRO] Nova requisição
🔍 [BD] Verificando...
✅ [VALIDAÇÃO] OK
💾 [BD] Inserindo...
📝 [BACKUP] Salvando...
✅ [CADASTRO] Sucesso em 234ms
```

**Console do navegador (F12):**
```
📤 Enviando cadastro...
📥 Resposta: 201
✅ Cadastro enviado com sucesso!
```

---

## 💡 DICAS

1. **Nunca delete `/backend/node_modules/`** (muito grande)
2. **Use `npm install` só uma vez**
3. **Mantenha servidor rodando enquanto testa**
4. **Abra F12 para ver logs do frontend**
5. **Verifique terminal do backend para logs**
6. **Email é OPCIONAL - cadastro funciona sem**

---

## 📞 FICOU COM DÚVIDA?

1. Execute `node diagnostic.js` para verificar
2. Abra `RELATORIO_FINAL_CORRECOES.md` para detalhes
3. Abra `RESOLVER_ERRO_RAPIDO.md` para problemas comuns
4. Verifique o arquivo que mencionou o erro

---

## ✨ RESUMO

| Situação | Comando |
|----------|---------|
| Primeira vez | `npm install` depois `npm start` |
| Começar a usar | `npm start` na pasta backend |
| Testar API | `node test-send.js` |
| Diagnosticar | `node diagnostic.js` |
| Limpar BD | `del ajov_cadastro.db` depois `npm start` |
| Mudar porta | Edite `backend/.env` |
| Desabilitar email | Comente em `backend/.env` |

---

**🎯 Tudo pronto! Execute e aproveite!** 🚀
