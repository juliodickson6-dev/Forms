# 📧 GUIA COMPLETO - Sistema de Email para Cadastro AJOV

## 🎯 Objetivo
Quando um usuário clicar em "Enviar Cadastro", os detalhes são enviados para seu email: **ajovnampula@gmail.com**

## ✅ O que foi Implementado

### 1. **Serviço de Email** (`backend/services/emailService.js`)
- Integração com Gmail via Nodemailer
- Função `enviarEmailCadastro()` - Envia email com detalhes do cadastro para você
- Função `enviarEmailConfirmacao()` - Envia email de confirmação para o candidato
- Templates HTML profissionais e responsivos

### 2. **Integração no Backend** (`backend/controllers/cadastroController.js`)
- Chamadas automáticas das funções de email após cadastro bem-sucedido
- Tratamento de erros robusto
- Logs detalhados

### 3. **Frontend Aprimorado** (`cadastro_ajov.html`)
- Validação completa de formulário
- Feedback visual melhorado
- Trata erros de conexão com graça
- Modal de sucesso/erro personalizado
- Função de retry automático

### 4. **Configuração de Ambiente** (`.env`)
```env
EMAIL_USER=ajovnampula@gmail.com
EMAIL_PASSWORD=COLOQUE_A_SENHA_DE_APP_AQUI
EMAIL_DESTINATARIO=ajovnampula@gmail.com
```

## 🚀 PRIMEIRA EXECUÇÃO - PASSO A PASSO

### Passo 1️⃣ - Configure o Gmail
```
1. Acesse: https://myaccount.google.com/
2. Clique em "Segurança" (menu esquerdo)
3. Procure por "Autenticação em duas etapas" e ATIVE
4. Volte e procure "Senhas de app"
5. Selecione: Mail + Windows
6. Copie a senha gerada (ex: xxxx xxxx xxxx xxxx)
```

### Passo 2️⃣ - Atualize o .env
```bash
EMAIL_PASSWORD=xxxxx xxxxx xxxxx xxxxx
```

### Passo 3️⃣ - Instale Dependências
```bash
cd backend
npm install
```

### Passo 4️⃣ - Inicie o Servidor
```bash
npm start
```

Você verá:
```
✅ Servidor rodando em http://localhost:3000
✅ Banco de dados inicializado
```

### Passo 5️⃣ - Teste com o Formulário
```bash
1. Abra: cadastro_ajov.html no navegador
2. Preencha todos os campos
3. Clique em "Enviar Cadastro"
4. Verifique seu email ajovnampula@gmail.com
```

## 📧 O Que Você Receberá

### Email 1: Notificação de Cadastro
```
Assunto: Novo Cadastro Recebido - [Nome do Candidato]
Conteúdo: Tabela completa com todos os dados do formulário
```

### Email 2: Confirmação (Para o Candidato)
```
Assunto: Cadastro Realizado com Sucesso - AJOV
Conteúdo: Mensagem de agradecimento e próximas etapas
```

## 🧪 SCRIPT DE TESTE

Depois de iniciar o servidor, em outro terminal:
```bash
cd backend
node test-function.js
```

Isso enviará um cadastro de teste e você receberá os emails.

## 🔍 Troubleshooting

### ❌ "Invalid login credentials"
- Você está usando a SENHA DE APP do Gmail, não a senha da conta, certo?
- Verifique se ativou Autenticação em 2 Fatores

### ❌ "Cannot find module"
```bash
rm -Recurse node_modules -Force
npm install
```

### ❌ "Servidor não está acessível"
- Verifique se o servidor está rodando: `npm start`
- Verifique se a porta 3000 está disponível
- Tente outra porta editando o .env: `PORT=3001`

### ⚠️ Email não chega
- Verifique SPAM
- Verifique os logs do servidor
- Aguarde 30 segundos (tempo de envio)
- Teste com: `node test-function.js`

## 📝 Estrutura de Pastas
```
backend/
├── server.js                 # Servidor principal
├── .env                      # Configurações (EDIT AQUI!)
├── package.json             # Dependências
├── controllers/
│   └── cadastroController.js # Lógica do cadastro + email
├── services/
│   └── emailService.js       # Serviço de email
├── routes/
│   └── cadastro.js          # Rotas da API
├── database/
│   └── connection.js        # Conexão com BD
└── test-function.js         # Script de teste
```

## 📋 Checklist de Implementação
- [x] Serviço de email criado
- [x] Nodemailer instalado
- [x] Integração no controller
- [x] Frontend aprimorado
- [x] .env configurado
- [x] Documentação completa
- [x] Script de teste criado

## 🎓 Próximas Etapas (Opcional)
1. Adicionar campos de anexo
2. Criar dashboard de cadastros
3. Adicionar filtros e busca
4. Integrar com banco de dados remoto
5. Adicionar autenticação de admin

---
**Pronto!** Quando o usuário clicar em enviar, você receberá o email automaticamente! 🎉
