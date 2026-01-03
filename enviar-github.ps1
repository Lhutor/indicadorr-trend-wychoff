# Script para enviar código para GitHub
# Execute este script após criar o repositório no GitHub

Write-Host "=== Enviar Indicador para GitHub ===" -ForegroundColor Cyan
Write-Host ""

# Verificar se estamos na pasta correta
if (-not (Test-Path "TrendIndicator.pine")) {
    Write-Host "ERRO: Execute este script na pasta do indicador!" -ForegroundColor Red
    exit 1
}

# Verificar se git está instalado
try {
    $gitVersion = git --version
    Write-Host "Git encontrado: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERRO: Git não está instalado!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "IMPORTANTE: Você precisa criar o repositório no GitHub primeiro!" -ForegroundColor Yellow
Write-Host "1. Acesse: https://github.com/new" -ForegroundColor Yellow
Write-Host "2. Crie um novo repositório (ex: indicador-trend-wyckoff)" -ForegroundColor Yellow
Write-Host "3. NÃO marque 'Initialize with README'" -ForegroundColor Yellow
Write-Host ""

# Solicitar informações
$githubUser = Read-Host "Digite seu usuário do GitHub"
$repoName = Read-Host "Digite o nome do repositório (ex: indicador-trend-wyckoff)"

if ([string]::IsNullOrWhiteSpace($githubUser) -or [string]::IsNullOrWhiteSpace($repoName)) {
    Write-Host "ERRO: Usuário e nome do repositório são obrigatórios!" -ForegroundColor Red
    exit 1
}

$repoUrl = "https://github.com/$githubUser/$repoName.git"

Write-Host ""
Write-Host "Configurando repositório remoto..." -ForegroundColor Cyan

# Verificar se remote já existe
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    Write-Host "Remote 'origin' já existe: $existingRemote" -ForegroundColor Yellow
    $update = Read-Host "Deseja atualizar para $repoUrl? (s/n)"
    if ($update -eq "s" -or $update -eq "S") {
        git remote set-url origin $repoUrl
        Write-Host "Remote atualizado!" -ForegroundColor Green
    } else {
        Write-Host "Operação cancelada." -ForegroundColor Yellow
        exit 0
    }
} else {
    git remote add origin $repoUrl
    Write-Host "Remote adicionado!" -ForegroundColor Green
}

Write-Host ""
Write-Host "Renomeando branch para 'main'..." -ForegroundColor Cyan
git branch -M main

Write-Host ""
Write-Host "Verificando status..." -ForegroundColor Cyan
git status

Write-Host ""
Write-Host "Enviando código para GitHub..." -ForegroundColor Cyan
Write-Host "NOTA: Você pode ser solicitado a digitar usuário e token de acesso" -ForegroundColor Yellow
Write-Host ""

try {
    git push -u origin main
    Write-Host ""
    Write-Host "=== SUCESSO! ===" -ForegroundColor Green
    Write-Host "Seu código foi enviado para: $repoUrl" -ForegroundColor Green
    Write-Host ""
    Write-Host "Para criar um token de acesso (se necessário):" -ForegroundColor Cyan
    Write-Host "https://github.com/settings/tokens" -ForegroundColor Cyan
} catch {
    Write-Host ""
    Write-Host "ERRO ao enviar código!" -ForegroundColor Red
    Write-Host "Verifique:" -ForegroundColor Yellow
    Write-Host "1. Se o repositório foi criado no GitHub" -ForegroundColor Yellow
    Write-Host "2. Se o nome do usuário e repositório estão corretos" -ForegroundColor Yellow
    Write-Host "3. Se você tem permissões no repositório" -ForegroundColor Yellow
    Write-Host "4. Se você está usando um token de acesso válido" -ForegroundColor Yellow
}


