# Como Enviar para o GitHub

## Passo a Passo

### 1. Criar o Repositório no GitHub

1. Acesse: https://github.com/new
2. Preencha:
   - **Repository name**: `indicador-trend-wyckoff` (ou outro nome de sua escolha)
   - **Description**: "Indicador Trend + Wyckoff Accumulation para TradingView"
   - Deixe como **Public** ou **Private** (sua escolha)
   - **NÃO** marque "Initialize this repository with a README" (já temos um)
3. Clique em **"Create repository"**

### 2. Conectar e Enviar o Código

Após criar o repositório, o GitHub mostrará instruções. Execute estes comandos no PowerShell:

```powershell
# Certifique-se de estar na pasta do projeto
cd "c:\Users\Cliente\Desktop\indicador de tendencia"

# Adicione o repositório remoto (SUBSTITUA 'seu-usuario' pelo seu usuário do GitHub)
git remote add origin https://github.com/SEU-USUARIO/indicador-trend-wyckoff.git

# Renomeie a branch para 'main' (se necessário)
git branch -M main

# Envie o código
git push -u origin main
```

### 3. Autenticação

Quando executar `git push`, você pode ser solicitado a:
- **Digitar seu usuário do GitHub**
- **Digitar um token de acesso pessoal** (não a senha)

#### Se precisar criar um token:
1. Vá em: https://github.com/settings/tokens
2. Clique em **"Generate new token"** → **"Generate new token (classic)"**
3. Dê um nome e selecione escopo: **`repo`** (permissões completas do repositório)
4. Clique em **"Generate token"**
5. **COPIE O TOKEN** (só aparece uma vez!)
6. Use este token como senha quando o Git pedir

### 4. Verificar

Após o push, acesse seu repositório no GitHub e verifique se os arquivos aparecem!

---

## Comandos Úteis para o Futuro

```powershell
# Ver status
git status

# Adicionar mudanças
git add .

# Fazer commit
git commit -m "Descrição das mudanças"

# Enviar para GitHub
git push
```


