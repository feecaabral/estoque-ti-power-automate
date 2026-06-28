# Sistema simples de estoque de TI

Modelo simples de controle de estoque de itens de TI usando SharePoint Lists e Power Automate.

O objetivo e controlar itens como notebooks, monitores, mouses, teclados, cabos, headsets, carregadores, adaptadores e equipamentos de rede de forma leve, sem um sistema complexo.

## Estrutura

O sistema usa duas listas principais no SharePoint:

- `Itens TI`: cadastro dos itens e saldo atual.
- `Movimentacoes TI`: registro de entradas e saidas.

Arquivos de apoio:

- `outputs/itens_ti_sharepoint.csv`: modelo para importar a lista de itens.
- `outputs/movimentacoes_ti_sharepoint.csv`: modelo para importar a lista de movimentacoes.
- `outputs/sistema_estoque_ti_power_automate.md`: guia de montagem dos fluxos no Power Automate.

## Funcionamento

1. O responsavel registra uma entrada ou saida na lista `Movimentacoes TI`.
2. Um fluxo do Power Automate busca o item correspondente na lista `Itens TI`.
3. O fluxo soma ou subtrai a quantidade informada.
4. O campo `EstoqueAtual` e atualizado automaticamente.
5. Se o saldo ficar menor ou igual ao estoque minimo, o responsavel de TI recebe um alerta.

## Listas

### Itens TI

Campos principais:

- `Codigo`
- `Item`
- `Categoria`
- `MarcaModelo`
- `EstoqueAtual`
- `EstoqueMinimo`
- `Localizacao`
- `Status`

### Movimentacoes TI

Campos principais:

- `Data`
- `CodigoItem`
- `Tipo`
- `Quantidade`
- `Responsavel`
- `UsuarioOuSetor`
- `Observacao`

## Fluxos sugeridos

### TI - Atualizar estoque

Fluxo principal, executado quando uma nova movimentacao e criada.

Regras:

- Entrada: `NovoEstoque = EstoqueAtual + Quantidade`
- Saida: `NovoEstoque = EstoqueAtual - Quantidade`

### TI - Relatorio semanal de estoque baixo

Fluxo opcional para enviar semanalmente uma lista dos itens com estoque abaixo do minimo.

## Como usar

1. Crie as listas no SharePoint.
2. Importe os arquivos CSV da pasta `outputs`.
3. Crie o fluxo principal no Power Automate seguindo o guia.
4. Registre entradas e saidas pela lista `Movimentacoes TI`.
5. Consulte o saldo atualizado na lista `Itens TI`.

## Observacoes

- Nao altere o campo `EstoqueAtual` manualmente no dia a dia.
- Toda entrada e saida deve ser registrada em `Movimentacoes TI`.
- Para notebooks e monitores com numero de serie, use este modelo para quantidade geral e mantenha o controle detalhado em uma lista separada se necessario.
