# 🚀 Como Enviar para GitHub - Rápido

## ⚡ Método Rápido (Recomendado)

### 1️⃣ Criar Repositório no GitHub (1 minuto)
1. Acesse: **https://github.com/new**
2. **Repository name**: `indicador-trend-wyckoff`
3. Deixe **vazio** (não marque README, .gitignore, license)
4. Clique em **"Create repository"**

### 2️⃣ Executar o Script (automatizado)
Execute este comando no PowerShell:

```powershell
cd "c:\Users\Cliente\Desktop\indicador de tendencia"
.\enviar-github.ps1
```

O script vai perguntar:
- Seu usuário do GitHub
- Nome do repositório (ex: indicador-trend-wyckoff)

E vai fazer tudo automaticamente! ✅

---

## 🔑 Se pedir autenticação:

1. Vá em: **https://github.com/settings/tokens**
2. Clique em **"Generate new token"** → **"Generate new token (classic)"**
3. Nome: `meu-token`
4. Marque: **`repo`** (todas as permissões)
5. Clique em **"Generate token"**
6. **COPIE O TOKEN**
7. Quando o Git pedir senha, cole o token (não a senha)

---

## ✅ Pronto!

Depois disso, seu código estará no GitHub! 🎉


