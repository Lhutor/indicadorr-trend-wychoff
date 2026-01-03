# 🔑 Criar Token de Acesso GitHub

O GitHub precisa de um **Personal Access Token** para autenticação.

## 📝 Passo a Passo (2 minutos)

### 1. Criar o Token

1. Acesse: **https://github.com/settings/tokens**
2. Clique em **"Generate new token"** → **"Generate new token (classic)"**
3. Preencha:
   - **Note**: `Meu Token Local` (qualquer nome)
   - **Expiration**: Escolha um período (90 dias, 1 ano, etc.)
   - **Select scopes**: Marque **`repo`** (isso dá acesso completo aos repositórios)
4. Role a página e clique em **"Generate token"**

### 2. COPIAR O TOKEN ⚠️ IMPORTANTE

- **COPIE O TOKEN IMEDIATAMENTE** (ele só aparece uma vez!)
- Formato: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
- Salve em um local seguro

### 3. Usar o Token

Quando o Git pedir **senha**, use o **TOKEN** (não sua senha do GitHub).

---

## 🚀 Depois de criar o token

Execute novamente:

```powershell
cd "c:\Users\Cliente\Desktop\indicador de tendencia"
git push -u origin main
```

Quando pedir:
- **Username**: `Lhutor`
- **Password**: Cole o token que você copiou (não a senha)

---

## ✅ Alternativa: GitHub CLI

Se preferir, pode instalar GitHub CLI:

```powershell
# Instalar (se não tiver)
winget install --id GitHub.cli

# Autenticar
gh auth login

# Depois fazer push normalmente
git push -u origin main
```


