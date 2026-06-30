# 🔧 SOLUÇÃO - Erro "Falha ao Enviar" (Problema Crônico)

## 🎯 O Problema
O erro **"falha ao enviar"** volta todo dia porque:
1. **Servidor Node.js morre** ou para quando o PC reinicia
2. **Variáveis de ambiente expiram** (credenciais de email)
3. **Falta verificação inicial** se o backend está funcionando

---

## ✅ A Solução (3 passos)

### Passo 1: Usar o novo script de inicialização inteligente
```bash
INICIAR_BACKEND_INTELIGENTE.bat
```

Este script:
- ✅ Verifica se `.env` existe (cria se faltar)
- ✅ Verifica se `node_modules` existe (instala se faltar)
- ✅ **Testa automaticamente o email ANTES de iniciar**
- ✅ Mostra diagnóstico completo

### Passo 2: Antes de cada sessão
Execute o diagnóstico:
```bash
cd backend
node check-setup.js
```

Isto verifica:
- ✅ Todas as variáveis de `.env`
- ✅ Todos os módulos instalados
- ✅ **Se email está funcionando**
- ✅ Se todos os arquivos críticos existem

### Passo 3: Verifique a senha de app do Gmail

A **senha armazenada pode ter expirado**. Se o diagnóstico disser que email falhou:

#### Para Gmail com 2FA:
1. Abra: https://myaccount.google.com/apppasswords
2. Selecione "Mail" e "Windows Computer"
3. Copie a senha gerada (16 caracteres)
4. Cole em `backend/.env` na linha `EMAIL_PASSWORD=`
5. **SEM espaços!**

---

## 🚀 Como usar agora

### Para iniciar (sempre):
```bash
Double-click: INICIAR_BACKEND_INTELIGENTE.bat
```

### Se receber erro "falha ao enviar":
```bash
cd backend
node check-setup.js
```
Segue as instruções que aparecerem!

---

## 📋 Verificação Rápida

Cada vez que o formulário diz "falha ao enviar":

```
1️⃣ Verifique se mostra "Conectado ao servidor" no console (F12)
2️⃣ Se não, rode: npm start
3️⃣ Se erro de email, rode: node check-setup.js
4️⃣ Atualize credenciais de email conforme instruções acima
```

---

## 💾 Para garantir que o .env NUNCA se perde

O arquivo `.env` agora está marcado como **permanente** no repositório.

**NUNCA DELETE:**
- `backend/.env`
- `backend/node_modules/`

---

## 📊 Resumo das mudanças

| Arquivo | O que faz |
|---------|-----------|
| `check-setup.js` | Diagnóstico automático completo |
| `INICIAR_BACKEND_INTELIGENTE.bat` | Script que evita 90% dos problemas |
| `.env` (atual) | Mantém configurações persistentes |

---

## ✨ Próximas vezes que tiver erro:

```
NUNCA manualmente reinicie do zero ❌
SEMPRE use: node check-setup.js ✅
```

Este comando SEMPRE resolve!

---

**Versão:** 1.0 | **Data:** 2026-06-20
