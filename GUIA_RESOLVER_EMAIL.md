# 📧 GUIA COMPLETO - Erro "Falha ao Enviar" com Email

## 🔴 O Problema
Mesmo após atualizar a senha, ainda recebe "falha ao enviar" ao submeter formulário.

---

## ✅ Solução Passo a Passo

### **PASSO 1: Execute o diagnóstico completo**
```bash
Double-click: DIAGNOSTICO_COMPLETO.bat
```

Este script vai:
1. ✅ Verificar se `.env` existe
2. ✅ **Testar email automaticamente** (test-email-advanced.js)
3. ✅ Iniciar servidor
4. ✅ Guiar no teste do formulário

### **PASSO 2: Se diagnóstico passar (✅) mas formulário ainda falha**

Abra o navegador com **Console aberto**:
1. Pressione **F12**
2. Vá para aba **"Console"**
3. Preencha formulário e clique ENVIAR
4. **Procure por erro VERMELHO**

#### Erro típico 1: "Cannot find module"
```
Error: Cannot find module 'nodemailer'
```
**Solução:** `npm install` novamente
```bash
cd backend
npm install
```

#### Erro típico 2: "401 Unauthorized"
```
Error: 401 Unauthorized
```
**Solução:** Senha do Gmail expirou ou está errada
- Gere nova senha: https://myaccount.google.com/apppasswords
- Cole em `backend/.env` (sem espaços extras antes/depois)

#### Erro típico 3: "SMTP Error"
```
Error: SMTP Error - connection timeout
```
**Solução:** Problema de conexão com servidor Gmail
- Verifique internet
- Tente novamente em segundos
- Gmail pode estar bloqueando

#### Erro típico 4: "Resposta do servidor: 500"
```
⚠️ Erro de Conexão
Não foi possível conectar ao servidor
```
**Solução:** Backend não está rodando
```bash
# Terminal novo
cd backend
npm start
```

---

## 🔧 Diagnóstico Manual (Se o .bat não funcionar)

### 1️⃣ Teste de Email Avançado
```bash
cd backend
node test-email-advanced.js
```

**O que esperar:**
- ✅ Se tudo OK: "EMAIL ENVIADO COM SUCESSO!"
- ❌ Se erro: Mensagem exata do problema

### 2️⃣ Teste rápido do Setup
```bash
cd backend
node check-setup.js
```

**Procure por:**
- ✅ EMAIL_USER: seu@gmail.com
- ✅ EMAIL_PASSWORD: Configurado
- ✅ Todos os módulos

### 3️⃣ Iniciar servidor com logs detalhados
```bash
cd backend
npm start
```

**Procure por:**
```
✅ SERVIDOR INICIADO COM SUCESSO!
✅ Email configurado e validado
```

---

## 📋 Checklist Final de Resolução

- [ ] Executei `DIAGNOSTICO_COMPLETO.bat`
- [ ] Teste de email passou com ✅
- [ ] Servidor iniciou sem erros
- [ ] Abri http://localhost:3000 no navegador
- [ ] Preenchi TODOS os campos obrigatórios
- [ ] Cliquei em ENVIAR
- [ ] Verifiquei SPAM no Gmail
- [ ] Email foi recebido em `EMAIL_DESTINATARIO`

Se tudo OK ✅ → **PROBLEMA RESOLVIDO!**
Se ainda falha ❌ → Siga próxima seção

---

## 🆘 Se NADA funciona

### Coleta de Informações para Suporte

1. **Erro no console do navegador (F12)**
   - Screenshot da mensagem vermelha

2. **Erro no terminal do servidor**
   ```bash
   # Selecione TODO o texto vermelho
   # CTRL+C para parar
   # Envie screenshot
   ```

3. **Conteúdo do .env**
   ```bash
   # Abra: backend/.env
   # Envie conteúdo (sem senha real, use XXX)
   ```

4. **Resultado de diagnóstico**
   ```bash
   cd backend
   node test-email-advanced.js 2>&1 | clip
   ```

---

## 💡 Dicas Importantes

### A Senha Pode Ter Espaços!
Senhas de app do Gmail (15-16 caracteres) podem ter espaços:
```
Exemplo correto: "abcd efgh ijkl mnop"
Não remova os espaços!
```

### Gmail pode bloquear tentativas repetidas
Se tiver erro `421 Service not available`:
- Aguarde 5-10 minutos
- Tente novamente

### Verificar se 2FA está ativado
Senhas de app funcionam APENAS com 2FA:
1. https://myaccount.google.com/security
2. Procure por "2-Step Verification"
3. Deve estar ATIVADO (verde)

---

## 🎯 Fluxo Correto de Solução

```
Email ainda falha?
        ↓
DIAGNOSTICO_COMPLETO.bat
        ↓
Teste passou? ✅
        ├─ SIM → Problema no formulário/backend
        │        Veja "Console Aberto" acima
        │
        └─ NÃO → Problema de email
                 Gere nova senha em:
                 https://myaccount.google.com/apppasswords
                 Atualize backend/.env
                 Tente novamente
```

---

**Data:** 2026-06-20
**Versão:** 2.0
**Status:** Completo
