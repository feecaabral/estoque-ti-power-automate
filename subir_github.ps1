param(
    [Parameter(Mandatory = $true)]
    [string]$RepoUrl
)

$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

function Invoke-Git {
    git @args
    if ($LASTEXITCODE -ne 0) {
        throw "O comando git falhou: git $args"
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git nao encontrado. Instale o Git para Windows antes de continuar."
}

$projectPath = (Get-Location).Path
$parentPath = Split-Path -Parent $projectPath
$env:GIT_CEILING_DIRECTORIES = $parentPath

if (Test-Path ".git") {
    $isRepo = $false
    try {
        Invoke-Git rev-parse --is-inside-work-tree *> $null
        $isRepo = $true
    } catch {
        $isRepo = $false
    }

    if (-not $isRepo) {
        Remove-Item ".git" -Recurse -Force
    }
}

if (-not (Test-Path ".git")) {
    Invoke-Git init -b main
}

Invoke-Git config credential.helper manager
Invoke-Git add README.md .gitignore outputs SUBIR_NO_GITHUB.md subir_github.ps1

$hasCommit = $true
try {
    Invoke-Git rev-parse --verify HEAD *> $null
} catch {
    $hasCommit = $false
}

if ($hasCommit) {
    $changes = git status --porcelain
    if ($changes) {
        Invoke-Git commit -m "Atualizar sistema simples de estoque de TI"
    }
} else {
    Invoke-Git commit -m "Adicionar sistema simples de estoque de TI"
}

Invoke-Git branch -M main

$remoteExists = $false
try {
    Invoke-Git remote get-url origin *> $null
    $remoteExists = $true
} catch {
    $remoteExists = $false
}

if ($remoteExists) {
    Invoke-Git remote set-url origin $RepoUrl
} else {
    Invoke-Git remote add origin $RepoUrl
}

Invoke-Git push -u origin main

Write-Host "Projeto enviado para o GitHub com sucesso."
