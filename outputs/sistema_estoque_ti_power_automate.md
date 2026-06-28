# Sistema simples de estoque de TI no Power Automate

Este modelo e para um controle simples de itens de TI, como notebooks, monitores, mouses, teclados, cabos, headsets, carregadores e adaptadores.

A estrutura usa apenas duas listas no SharePoint:

- `Itens TI`
- `Movimentacoes TI`

O Power Automate atualiza o saldo automaticamente sempre que uma entrada ou saida for registrada.

## 1. Lista: Itens TI

Crie uma lista no SharePoint chamada `Itens TI`.

Voce pode importar o arquivo `itens_ti_sharepoint.csv` ou criar estas colunas:

| Coluna | Tipo | Exemplo |
|---|---|---|
| Codigo | Texto | TI001 |
| Item | Texto | Notebook |
| Categoria | Escolha | Computador, Monitor, Periferico, Cabo, Audio, Acessorio |
| MarcaModelo | Texto | Dell Latitude |
| EstoqueAtual | Numero | 5 |
| EstoqueMinimo | Numero | 2 |
| Localizacao | Texto | Armario TI |
| Status | Escolha | Ativo, Inativo |

Categorias sugeridas:

- Computador
- Monitor
- Periferico
- Cabo
- Audio
- Rede
- Acessorio

## 2. Lista: Movimentacoes TI

Crie uma lista no SharePoint chamada `Movimentacoes TI`.

Voce pode importar o arquivo `movimentacoes_ti_sharepoint.csv` ou criar estas colunas:

| Coluna | Tipo | Exemplo |
|---|---|---|
| Data | Data e hora | Data da movimentacao |
| CodigoItem | Texto | TI001 |
| Tipo | Escolha | Entrada, Saida |
| Quantidade | Numero | 1 |
| Responsavel | Pessoa ou texto | Felipe |
| UsuarioOuSetor | Texto | Financeiro |
| Observacao | Multiplas linhas | Entrega para novo colaborador |

## 3. Fluxo principal: atualizar saldo

Nome sugerido:

`TI - Atualizar estoque`

Gatilho:

`Quando um item for criado` na lista `Movimentacoes TI`.

Passos do fluxo:

1. Buscar o item na lista `Itens TI` usando o campo `CodigoItem`.
2. Verificar se o tipo da movimentacao e `Entrada` ou `Saida`.
3. Se for `Entrada`, somar a quantidade ao estoque atual.
4. Se for `Saida`, subtrair a quantidade do estoque atual.
5. Atualizar o campo `EstoqueAtual` na lista `Itens TI`.
6. Se o novo estoque ficar menor ou igual ao estoque minimo, enviar alerta para o responsavel de TI.

Formula logica:

```text
Entrada: NovoEstoque = EstoqueAtual + Quantidade
Saida:   NovoEstoque = EstoqueAtual - Quantidade
```

Mensagem de alerta sugerida:

```text
Estoque baixo de item de TI

Item: [Item]
Codigo: [Codigo]
Estoque atual: [NovoEstoque]
Estoque minimo: [EstoqueMinimo]
Localizacao: [Localizacao]
```

## 4. Fluxo opcional: relatorio semanal

Nome sugerido:

`TI - Relatorio semanal de estoque baixo`

Gatilho:

`Recorrencia`, uma vez por semana.

Passos:

1. Listar os itens da lista `Itens TI`.
2. Filtrar os itens em que `EstoqueAtual <= EstoqueMinimo`.
3. Criar uma tabela HTML com Codigo, Item, EstoqueAtual, EstoqueMinimo e Localizacao.
4. Enviar por e-mail ou Teams para o responsavel de TI.

## 5. Forma simples de usar

Entrada de item:

- Abra a lista `Movimentacoes TI`.
- Crie um novo registro.
- Informe `Tipo = Entrada`.
- Informe o codigo do item e a quantidade.

Saida de item:

- Abra a lista `Movimentacoes TI`.
- Crie um novo registro.
- Informe `Tipo = Saida`.
- Informe para qual usuario ou setor o item foi entregue.

Consulta de saldo:

- Abra a lista `Itens TI`.
- Veja o campo `EstoqueAtual`.

## 6. Regras simples recomendadas

- Nao altere o `EstoqueAtual` manualmente no dia a dia.
- Registre toda entrada e saida na lista `Movimentacoes TI`.
- Use um codigo unico para cada tipo de item.
- Para itens patrimoniais, como notebook e monitor, controle a quantidade aqui e guarde o numero de serie em uma planilha separada, se necessario.
- Mantenha itens descontinuados como `Inativo` em vez de excluir.

## 7. Exemplo de itens de TI

| Codigo | Item | Categoria |
|---|---|---|
| TI001 | Notebook | Computador |
| TI002 | Monitor | Monitor |
| TI003 | Mouse | Periferico |
| TI004 | Teclado | Periferico |
| TI005 | Cabo HDMI | Cabo |
| TI006 | Headset | Audio |
| TI007 | Carregador USB-C | Acessorio |
| TI008 | Adaptador USB-C para HDMI | Acessorio |
| TI009 | Access Point | Rede |
| TI010 | Patch Cord | Rede |
