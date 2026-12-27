# 03 - Dicionário de dados

## Descrição

Criar documento contendo a análise e o dicionário de dados do dataset utilizado nos trabalhos: a Série Histórica de Preços de Combustíveis da ANP, consolidada no trabalho Formatos de arquivo.

Aprofundar o uso do framework `pandera` e indicar verificações úteis para validar o esquema, os tipos e os domínios das colunas, conforme as "Regras de Negócio" do documento de exemplo.

## Requisitos do Documento

### 1. Dicionário de Dados do Dataset

Como a origem não está em formato Parquet, incluir:

- Nome da coluna
- Tipo de dados Python
- Nulo (S/N)
- Domínio esperado
- Descrição
- Observações

### Observação

A Seção 3 - Tabelas de Referência Auxiliares é necessária somente quando um `join` for necessário para interpretar uma coluna codificada.

As regras da Seção 4 - Regras de Negócio e Validações fundamentam o esquema `pandera`.

## Referências fornecidas

- [pandera documentation](https://pandera.readthedocs.io/en/)
- Exemplo de dicionário de dados do dataset NYC TLC, fornecido pelo professor.

> [!success]- Resposta
>
> [[Dicionário de dados - Preços de combustíveis da ANP]]
