# 🚨 ERRO AO ENVIAR - GUIA DE RESOLUÇÃO RÁPIDA

## ⚡ Primeiro, execute o diagnóstico:

```bash
cd backend
node diagnostic.js
```

Isso vai mostrar exatamente qual é o problema.

---

## ❌ PROBLEMAS COMUNS E SOLUÇÕES

### **PROBLEMA 1: "Não foi possível conectar ao servidor"**

**Causa:** Backend não está rodando

**Solução:**
```bash
# Terminal 1 - Na pasta backend
npm start

# Você deve ver:
# ✅ Conectado ao SQLite
# ✅ Banco de dados inicializado
# ✅ Servidor rodando em http://localhost:3000
```

Se não funciona, execute o diagnóstico:
```bash
node diagnostic.js
```

---

### **PROBLEMA 2: "node_modules não encontrado"**

**Causa:** Dependências não foram instaladas

**Solução:**
```bash
cd backend
npm install
npm start
```

---

### **PROBLEMA 3: "Validação falhou"**

**Causa:** Um ou mais campos obrigatórios estão vazios ou com formato incorreto

**Solução:**
1. Abra o Developer Tools (F12) no navegador
2. Vá para a aba "Console"
3. Verifique a mensagem de erro exacta que aparece
4. Preencha os campos indicados

**Campos obrigatórios:**
- ✅ Nome Completo (texto)
- ✅ Nome da Mãe (texto)
- ✅ Data de Nascimento (YYYY-MM-DD)
- ✅ Sexo (Masculino/Feminino)
- ✅ Estado Civil (um valor)
- ✅ Nacionalidade (texto)
- ✅ Naturalidade (texto)
- ✅ Número de Identificação (texto, único)
- ✅ Celular (número)
- ✅ Aceitar declaração (✓)

---

### **PROBLEMA 4: Erro 500 "Erro ao processar cadastro"**

**Causa:** Pode ser:
1. Banco de dados corrompido
2. Erro na inserção de dados
3. Problema nas variáveis de ambiente

**Solução:**
1. Verifique os logs no terminal do backend (deve aparecer mensagens detalhadas com 📥, 📋, ✅, ❌)
2. Se vir erro de banco de dados, execute:
   ```bash
   # Remover banco para recriá-lo
   cd backend
   del ajov_cadastro.db
   npm start
   ```

---

### **PROBLEMA 5: Email está travando o sistema**

**Causa:** Credenciais de email inválidas ou expiradas

**Solução - JÁ CORRIGIDA:**
- O email agora é **OPCIONAL**
- O cadastro vai funcionar mesmo sem email

Para desabilitar emails completamente, edite `.env`:
```
# EMAIL_USER=seu-email@gmail.com
# EMAIL_PASSWORD=sua-senha-de-app
```

---

### **PROBLEMA 6: "Este número de identificação já está cadastrado"**

**Causa:** Você está tentando cadastrar com um número que já existe

**Solução:**
Use um número de identificação diferente

Para limpar o banco e começar do zero:
```bash
cd backend
del ajov_cadastro.db
npm start
```

---

## 🔍 COMO VER OS LOGS DETALHADOS

### No Backend (Terminal):
```
📥 [CADASTRO] Nova requisição recebida
   IP: 127.0.0.1
🔍 [BD] Verificando se número de ID já existe
✅ [VALIDAÇÃO] Todos os campos estão corretos
💾 [BD] Iniciando inserção no banco de dados...
✅ [BD] Registro inserido com sucesso
📝 [BACKUP] Salvando backup JSON...
📧 [EMAIL] Agendando envio de emails
✅ [CADASTRO] Cadastro finalizado com sucesso em 234ms
```

### No Navegador (F12 → Console):
```
📤 Enviando cadastro para: http://localhost:3000/api/cadastro/criar
📋 Dados: {nomeCompleto, nomeMae, ...}
📥 Resposta recebida: {success: true, data: {...}}
✅ Cadastro enviado com sucesso!
```

---

## 📝 CHECKLIST DE CORREÇÃO

Após seguir as soluções acima, verifique:

- [ ] Backend está rodando (npm start)
- [ ] Servidor responde em http://localhost:3000
- [ ] Todos os campos estão preenchidos
- [ ] Número de Identificação é único
- [ ] Email está no formato correto (se preenchido)
- [ ] Data de Nascimento está em YYYY-MM-DD
- [ ] Declaração está marcada
- [ ] Console (F12) mostra "✅ Cadastro enviado com sucesso!"
- [ ] Arquivo criado em `backend/data-backup/`

---

## ⚡ TESTE RÁPIDO

Se ainda houver problema, faça um teste direto:

```bash
# Terminal na pasta backend
npm start
```

Em outro terminal:
```bash
curl -X POST http://localhost:3000/api/cadastro/criar \
  -H "Content-Type: application/json" \
  -d "{
    \"nomeCompleto\": \"TESTE\",
    \"nomeMae\": \"MÃE TESTE\",
    \"dataNascimento\": \"1990-01-01\",
    \"sexo\": \"masculino\",
    \"estadoCivil\": \"solteiro\",
    \"nacionalidade\": \"Moçambicana\",
    \"naturalidade\": \"Maputo\",
    \"numeroIdentificacao\": \"TESTE123\",
    \"celular\": \"+258 84 123 4567\",
    \"aceiteDeclaracao\": true
  }"
```

Se receber:
```json
{
  "success": true,
  "message": "Cadastro realizado com sucesso!"
}
```

✅ A API está funcionando!

---

## 📞 SE NADA FUNCIONAR

1. Salve os logs do terminal (copie e cole tudo)
2. Abra F12 no navegador e copie a aba de console
3. Envie esses logs para análise

Eles vão mostrar exatamente onde está o problema! 🔍
