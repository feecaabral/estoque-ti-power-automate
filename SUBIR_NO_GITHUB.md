# Como subir este projeto no GitHub

## Opcao mais simples

1. Crie um repositorio vazio no GitHub.
2. Copie a URL HTTPS do repositorio.
   - Exemplo: `https://github.com/seu-usuario/estoque-ti-power-automate.git`
3. Abra o PowerShell nesta pasta do projeto.
4. Rode o comando abaixo, trocando a URL pela do seu repositorio:

```powershell
.\subir_github.ps1 -RepoUrl "https://github.com/seu-usuario/estoque-ti-power-automate.git"
```

## O que o script faz

- Cria o repositorio Git local.
- Adiciona os arquivos do projeto.
- Cria o commit inicial.
- Configura a branch `main`.
- Conecta ao repositorio do GitHub.
- Envia os arquivos para o GitHub.

## Se pedir login

O GitHub pode pedir autenticacao. Use sua conta do GitHub ou um token de acesso pessoal, dependendo de como seu Git estiver configurado.

## Nome sugerido para o repositorio

`estoque-ti-power-automate`
