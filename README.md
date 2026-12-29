# SearchOnXML

Utilitário desktop em Delphi (VCL) que percorre um arquivo XML, extrai atributos de cada registro e gera um arquivo CSV.

## Como funciona

1. Carrega o XML e percorre os nós filhos da raiz.
2. Em cada um deles, procura os nós `Registry`.
3. Lê os atributos de interesse, remove os caracteres `_` dos valores e grava uma linha no CSV.

Atributos ausentes ficam em branco no resultado.

### Entrada

```xml
<Root>
  <Grupo>
    <Registry>
      <__corretoraid __corretoraid="_123_"/>
      <__agentname __agentname="_Exemplo_"/>
      <__accountmanager_hasposition __accountmanager_hasposition="_1_"/>
    </Registry>
  </Grupo>
</Root>
```

### Saída

```csv
BrokerID,Nome,Custodia,Saldo,Extrato,Notas,Proventos
123,Exemplo,1,,,,
```

## Colunas

| Coluna | Nó e atributo no XML |
|---|---|
| `BrokerID` | `__corretoraid` |
| `Nome` | `__agentname` |
| `Custodia` | `__accountmanager_hasposition` |
| `Saldo` | `__accountmanager_hasbalance` |
| `Extrato` | `__accountmanager_hasextratocc` |
| `Notas` | `__accountmanager_hasnotas` |
| `Proventos` | `__accountmanager_hasproventos` |

## Como usar

Requer Windows e Delphi 10.4.

1. Abra o `SerchOnXMLProject.dproj` no Delphi.
2. Em `SerchOnXML.pas`, ajuste `XMLFilePath` (entrada) e `CSVFilePath` (saída).
3. Compile, execute e clique em **Processar XML**.

## Limitações

- Os caminhos de entrada e saída são fixos no código.
- O `SerchOnXMLProject.dpr` referencia o `SerchOnXML.pas` por um caminho externo à pasta do projeto. Se o Delphi não encontrar a unit, remova-a do projeto e adicione a que está neste repositório.
- Valores que contêm vírgula não são colocados entre aspas no CSV.
