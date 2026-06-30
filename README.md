# 📋 AJOV - Plataforma de Cadastro

> Ficha de Cadastro para Associação dos Jovens Voluntários

[![Netlify Status](https://api.netlify.com/api/v1/badges/your-site-id/deploy-status)](https://app.netlify.com)

## 🌟 Visão Geral

Plataforma completa e responsiva para cadastro de voluntários da AJOV com:
- ✅ Formulário dinâmico e validado
- ✅ Notificações por email (Nodemailer)
- ✅ Banco de dados SQLite
- ✅ Backup automático de dados
- ✅ Hospedagem gratuita no Netlify
- ✅ Design moderno e acessível

## 🚀 Deployment Rápido

### Opção 1: Netlify (Recomendado)

```bash
# 1. Clonar/Fork este repositório
git clone https://github.com/seu-usuario/cadastro-ajov.git
cd cadastro-ajov

# 2. Conectar ao Netlify
# Acesse: https://app.netlify.com/sites
# Selecione: Import an existing project
# Conecte seu repositório GitHub

# 3. Configurar variáveis de ambiente
# Site settings → Build & deploy → Environment
# Adicione:
# - EMAIL_CONFIGURADO=true
# - EMAIL_USER=seu@gmail.com
# - EMAIL_PASSWORD=sua-senha-app
# - EMAIL_DESTINATARIO=admin@ajov.co.mz
```

### Opção 2: Local (Desenvolvimento)

```bash
# 1. Instalar dependências
npm install
cd backend && npm install

# 2. Configurar .env
cp .env.example .env
# Edite .env com suas credenciais

# 3. Iniciar servidor
cd backend
npm start

# 4. Abrir navegador
# http://localhost:3000 ou file:///path/to/index.html
```

## 📁 Estrutura do Projeto

```
cadastro-ajov/
├── index.html              # Formulário principal
├── netlify.toml           # Configuração Netlify
├── .env.example           # Variáveis de exemplo
├── .gitignore             # Arquivos ignorados
├── package.json           # Dependências
│
├── backend/
│   ├── server.js          # Servidor Express
│   ├── package.json       # Deps backend
│   │
│   ├── controllers/
│   │   └── cadastroController.js    # Lógica do cadastro
│   │
│   ├── services/
│   │   └── emailService.js          # Notificações
│   │
│   ├── routes/
│   │   └── cadastro.js              # Endpoints API
│   │
│   ├── database/
│   │   └── connection.js            # Conexão SQLite
│   │
│   └── data-backup/      # Backups JSON automáticos
│
├── functions/
│   └── api.js            # Função Netlify serverless
│
└── DOCS/
    ├── GUIA_NETLIFY.md
    ├── CHECKLIST_NETLIFY.md
    └── DEPLOYMENT_RAPIDO.md
```

## 🔧 Configuração

### Variáveis de Ambiente

```env
# Email (Gmail)
EMAIL_CONFIGURADO=true
EMAIL_USER=seu-email@gmail.com
EMAIL_PASSWORD=sua-senha-app-google
EMAIL_DESTINATARIO=admin@ajov.co.mz

# Banco de dados
SQLITE_DB_PATH=/tmp/ajov_cadastro.db

# Ambiente
NODE_ENV=production
```

### Gerar Senha de App Google

1. Ativar 2FA: https://myaccount.google.com/security
2. Gerar senha: https://myaccount.google.com/apppasswords
3. Selecionar: Mail + Windows Computer
4. Copiar senha de 16 caracteres

## 📋 Endpoints da API

### Criar Cadastro
```http
POST /api/cadastro/criar
Content-Type: application/json

{
  "nomeCompleto": "João Silva",
  "nomeMae": "Maria Silva",
  "dataNascimento": "1990-05-15",
  "sexo": "masculino",
  "estadoCivil": "solteiro",
  "nacionalidade": "Moçambicana",
  "naturalidade": "Maputo",
  "numeroIdentificacao": "BT123456",
  "celular": "+258 84 1234567",
  "email": "joao@example.com",
  "aceiteDeclaracao": true
}
```

### Listar Cadastros
```http
GET /api/cadastro/listar
```

### Obter Cadastro
```http
GET /api/cadastro/:id
```

## 🧪 Testes

```bash
# Teste de API
cd backend
node test-quick.js

# Diagnóstico do sistema
node diagnostic.js
```

## 🐛 Troubleshooting

### Email não funciona
- [ ] Verifique 2FA ativado
- [ ] Use senha de APP, não a senha do Gmail
- [ ] Verifique variáveis em Netlify Site Settings

### Deploy falha
- [ ] Aguarde 2-3 minutos
- [ ] Verifique `netlify.toml` existe
- [ ] Recarregue página do Netlify

### Formulário não envia
- [ ] Limpe cache (Ctrl+Shift+Del)
- [ ] Verifique console (F12) para erros
- [ ] Aguarde deploy completar

## 📚 Documentação

- [GUIA_NETLIFY.md](./GUIA_NETLIFY.md) - Guia completo de hospedagem
- [CHECKLIST_NETLIFY.md](./CHECKLIST_NETLIFY.md) - Passo a passo visual
- [DEPLOYMENT_RAPIDO.md](./DEPLOYMENT_RAPIDO.md) - Deploy em 5 minutos

## 🔐 Segurança

- ✅ Validação de campos no frontend e backend
- ✅ Proteção CORS configurada
- ✅ Credenciais em variáveis de ambiente
- ✅ HTTPS automático no Netlify
- ✅ Backup automático de dados

## 📊 Monitoramento

No painel Netlify:
- **Analytics**: Visualizar acessos
- **Deploy History**: Histórico de deployments
- **Functions**: Logs das funções serverless
- **Environment**: Variáveis de configuração

## 🚀 Atualizações

```bash
# Fazer mudanças locais
git add .
git commit -m "Descrição das mudanças"
git push origin main

# Netlify faz deploy automaticamente!
```

## 💡 Dicas

1. **Domínio customizado**: Site settings → Domain settings
2. **HTTPS**: Ativado automaticamente
3. **Performance**: CDN global do Netlify
4. **Escalabilidade**: Funções serverless automáticas

## 📄 Licença

ISC

## 👥 Contribuindo

Pull requests são bem-vindas! Para mudanças maiores, abra uma issue primeiro.

## 📞 Suporte

Para dúvidas sobre:
- **Netlify**: https://docs.netlify.com
- **Express**: https://expressjs.com
- **SQLite**: https://www.sqlite.org/docs.html

---

**Desenvolvido com ❤️ para AJOV**

🌐 Site: https://seu-site.netlify.app
📧 Email: admin@ajov.co.mz
