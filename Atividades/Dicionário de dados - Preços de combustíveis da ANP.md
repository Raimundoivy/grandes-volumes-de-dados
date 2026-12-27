# Dicionário de Dados

## Série Histórica de Preços de Combustíveis da ANP

**Instituição:** Instituto Federal de Educação, Ciência e Tecnologia do Amazonas (IFAM)  
**Curso:** Bacharelado em Ciência da Computação  
**Disciplina:** Programação para Análise de Dados  
**Professor:** Marcelo Chamy Machado  
**Formato original:** CSV

O documento descreve os arquivos CSV semestrais da ANP e sua consolidação em Parquet. Distingue campos originais, campos derivados e problemas de qualidade.

## 1. Visão Geral do Dataset

A série registra preços praticados por revendedores brasileiros. Cada linha identifica estabelecimento, localização, produto, data, unidade, preço de venda e, quando disponível, preço de compra. O corpus reúne combustíveis automotivos e GLP P13.

A consolidação preserva os arquivos originais, renomeia 16 colunas, converte data e preços, adiciona `FUEL_MARKET_SEGMENT` e une as duas séries. Dados mensais e semanais foram excluídos por repetirem períodos semestrais.

### 1.1 Metadados dos Arquivos e do Corpus

| Atributo | Valor |
|---|---|
| Dataset | Série Histórica de Preços de Combustíveis |
| Produtor | Agência Nacional do Petróleo, Gás Natural e Biocombustíveis (ANP) |
| Fonte pública | [Dados Abertos ANP - Série Histórica de Preços de Combustíveis](https://www.gov.br/anp/pt-br/centrais-de-conteudo/dados-abertos/serie-historica-de-precos-de-combustiveis) |
| Formato original | CSV |
| Delimitador | Ponto e vírgula (`;`) |
| Representação decimal original | Vírgula decimal |
| Encoding de leitura | UTF-8 |
| Granularidade | Uma observação de preço por revendedor, produto e data de coleta |
| Séries incluídas | Combustíveis automotivos e GLP P13 |
| Arquivos semestrais locais incluídos | 90 |
| Período observado | 10/05/2004 a 30/06/2026 |
| Linhas consolidadas | 31.810.202 |
| Colunas originais | 16 |
| Colunas consolidadas | 17, incluindo `FUEL_MARKET_SEGMENT`, derivada pelo projeto |
| Formato analítico | Apache Parquet |
| Arquivo analítico | `Trabalhos/Formatos de arquivo/Dados/PROCESSED/FUEL-PRICES.parquet` |
| Engine usada na consolidação e aferição | Polars |
| Última verificação | 26/12/2026 |

### 1.2 Cabeçalho Original e Nomes Canônicos

| Cabeçalho original da ANP | Nome canônico |
|---|---|
| `Regiao - Sigla` | `BRAZILIAN_REGION_CODE` |
| `Estado - Sigla` | `STATE_CODE` |
| `Municipio` | `MUNICIPALITY_NAME` |
| `Revenda` | `RETAILER_NAME` |
| `CNPJ da Revenda` | `RETAILER_TAX_ID` |
| `Nome da Rua` | `STREET_NAME` |
| `Numero Rua` | `STREET_NUMBER` |
| `Complemento` | `ADDRESS_COMPLEMENT` |
| `Bairro` | `NEIGHBORHOOD_NAME` |
| `Cep` | `POSTAL_CODE` |
| `Produto` | `FUEL_PRODUCT_NAME` |
| `Data da Coleta` | `PRICE_OBSERVATION_DATE` |
| `Valor de Venda` | `SALE_PRICE_BRL` |
| `Valor de Compra` | `PURCHASE_PRICE_BRL` |
| `Unidade de Medida` | `PRICE_UNIT` |
| `Bandeira` | `DISTRIBUTOR_BRAND_NAME` |
| Não existe na fonte; derivada do diretório de origem | `FUEL_MARKET_SEGMENT` |

## 2. Schema e Dicionário de Colunas

A tabela segue os campos exigidos para uma origem não Parquet. “Nulo?” registra o corpus observado, não a validade semântica.

| Nome da coluna | Tipo Python | Nulo? | Domínio observado ou esperado | Descrição | Observações |
|---|---|---|---|---|---|
| `BRAZILIAN_REGION_CODE` | `str` | Sim | Observado: `N`, `NE`, `CO`, `SE`, `S`; esperado: uma das cinco regiões brasileiras | Sigla da região brasileira do revendedor | 9.114 nulos observados. Deve ser coerente com `STATE_CODE`. |
| `STATE_CODE` | `str` | Sim | As 27 siglas oficiais das unidades federativas | Sigla da unidade federativa do revendedor | 9.114 nulos observados e 27 valores não nulos distintos. |
| `MUNICIPALITY_NAME` | `str` | Sim | Nome de município; 895 valores não nulos distintos | Município do revendedor | 9.114 nulos. Preservar grafia e acentuação originais. |
| `RETAILER_NAME` | `str` | Sim | Razão social ou nome cadastral; 80.710 valores não nulos distintos | Estabelecimento revendedor | 9.114 nulos. Não usar isoladamente como chave. |
| `RETAILER_TAX_ID` | `str` | Sim | CNPJ, usualmente `NN.NNN.NNN/NNNN-NN` | CNPJ do revendedor | 9.114 nulos. Manter como texto. |
| `STREET_NAME` | `str` | Sim | Logradouro; 54.623 valores não nulos distintos | Logradouro do revendedor | 9.114 nulos. Pode conter abreviações históricas. |
| `STREET_NUMBER` | `str` | Sim | Número, texto descritivo ou marcador de ausência | Número ou identificação do imóvel | 21.906 nulos observados. É texto porque pode conter caracteres não numéricos. |
| `ADDRESS_COMPLEMENT` | `str` | Sim | Texto livre | Complemento do endereço | 23.803.992 nulos; nulidade esperada. |
| `NEIGHBORHOOD_NAME` | `str` | Sim | Nome textual de bairro; 20.740 valores não nulos distintos observados | Bairro do revendedor | 87.380 nulos observados. |
| `POSTAL_CODE` | `str` | Sim | CEP com oito dígitos após normalização | CEP do revendedor | 9.114 nulos. Manter como texto. |
| `FUEL_PRODUCT_NAME` | `str` | Sim | `GASOLINA`, `ETANOL`, `GLP`, `DIESEL`, `DIESEL S10`, `GASOLINA ADITIVADA`, `GNV`, `DIESEL S50` | Produto avaliado | 9.114 nulos. |
| `PRICE_OBSERVATION_DATE` | `datetime.date` | Sim | 10/05/2004 a 30/06/2026 no corpus atual | Data em que o preço foi coletado | 9.114 nulos observados. O valor original usa o formato `DD/MM/AAAA`. |
| `SALE_PRICE_BRL` | `float` | Sim | R$ 0,59 a R$ 170,00; esperado: positivo e finito | Preço de venda na unidade indicada | 9.114 nulos. Comparar outliers por produto e unidade. |
| `PURCHASE_PRICE_BRL` | `float` | Sim | R$ 0,3257 a R$ 94,50; esperado: nulo ou positivo e finito | Preço de compra | 19.575.897 nulos; nulidade histórica permitida. |
| `PRICE_UNIT` | `str` | Sim | `R$ / litro`, `R$ / 13 kg`, `R$ / m³`, `R$ / m3` | Unidade do preço | 9.114 nulos. As grafias de metro cúbico são equivalentes. |
| `DISTRIBUTOR_BRAND_NAME` | `str` | Sim | Bandeira ou `BRANCA`; 280 valores não nulos distintos | Bandeira do revendedor | 9.114 nulos. Domínio variável no tempo. |
| `FUEL_MARKET_SEGMENT` | `str` | Não | `Automotivos` ou `GLP` | Segmento do arquivo de origem | Campo derivado: 25.464.213 linhas de automotivos e 6.345.989 de GLP. |

## 3. Tabelas de Referência Auxiliares

Não há tabela externa obrigatória. A relação UF-região auxilia a validação geográfica.

### 3.1 Relação entre Unidade Federativa e Região

| Região | Sigla da região | Unidades federativas |
|---|---|---|
| Norte | `N` | `AC`, `AP`, `AM`, `PA`, `RO`, `RR`, `TO` |
| Nordeste | `NE` | `AL`, `BA`, `CE`, `MA`, `PB`, `PE`, `PI`, `RN`, `SE` |
| Centro-Oeste | `CO` | `DF`, `GO`, `MS`, `MT` |
| Sudeste | `SE` | `ES`, `MG`, `RJ`, `SP` |
| Sul | `S` | `PR`, `RS`, `SC` |

Essa relação valida `STATE_CODE` e `BRAZILIAN_REGION_CODE`. Validar municípios exige uma referência oficial e tratamento de nomes.

### 3.2 Relação entre Produto e Unidade

| Produto ou grupo | Unidade esperada |
|---|---|
| GLP | `R$ / 13 kg` |
| GNV | `R$ / m³` ou variante histórica `R$ / m3` |
| Gasolinas, etanol e diesel | `R$ / litro` |

A relação foi confirmada nas 31.810.202 linhas, considerando equivalentes `R$ / m3` e `R$ / m³`. Não é apresentada como regra oficial da ANP.

## 4. Regras de Negócio e Validações

As regras abaixo orientam validações Pandera. Cada violação deve registrar regra, contagem e exemplos com `lazy=True`.

| ID | Classificação | Regra | Expressão ou critério | Tratamento |
|---|---|---|---|---|
| `RN-01` | Estrutural | Colunas obrigatórias | As 17 colunas canônicas devem existir no corpus consolidado | Erro de schema |
| `RN-02` | Estrutural | Tipo da data | `PRICE_OBSERVATION_DATE` deve ser convertível para `datetime.date` | Erro de schema |
| `RN-03` | Estrutural | Tipos dos preços | `SALE_PRICE_BRL` e `PURCHASE_PRICE_BRL` devem ser numéricos quando informados | Erro de schema |
| `RN-04` | Domínio | Unidade federativa válida | `STATE_CODE` deve pertencer ao conjunto das 27 siglas oficiais | Erro quando não nulo |
| `RN-05` | Relação | Região coerente com UF | O par (`BRAZILIAN_REGION_CODE`, `STATE_CODE`) deve existir na tabela da Seção 3.1 | Erro quando ambos estão informados |
| `RN-06` | Domínio | Segmento conhecido | `FUEL_MARKET_SEGMENT` deve pertencer a `{Automotivos, GLP}` | Erro |
| `RN-07` | Relação | Unidade coerente com produto | GLP usa `R$ / 13 kg`, GNV usa metro cúbico e os demais combustíveis usam litro | Erro ou alerta após confirmação no corpus |
| `RN-08` | Faixa | Preço de venda positivo | `SALE_PRICE_BRL > 0` quando informado | Erro; nulos devem ser relatados separadamente |
| `RN-09` | Faixa | Preço de compra positivo | `PURCHASE_PRICE_BRL > 0` quando informado | Erro para valor não positivo; nulo permitido |
| `RN-10` | Formato | CNPJ estrutural | `RETAILER_TAX_ID`, após remoção da pontuação e espaços, deve conter 14 dígitos | Erro quando informado; validação dos dígitos verificadores pode ser uma regra adicional |
| `RN-11` | Formato | CEP estrutural | `POSTAL_CODE`, após remoção da pontuação, deve conter oito dígitos | Erro quando informado |
| `RN-12` | Completude | Identificação da observação | Produto, data, preço de venda, unidade, UF, município e revendedor não deveriam ser nulos em uma observação utilizável | Erro de completude; as linhas observadas devem permanecer no relatório de baseline |
| `RN-13` | Padronização | Grafia da unidade de GNV | `R$ / m3` e `R$ / m³` representam o mesmo conceito | Alerta no baseline; normalização somente no ETL |
| `RN-14` | Qualidade | Coerência entre compra e venda | Quando ambos os preços existem, `PURCHASE_PRICE_BRL > SALE_PRICE_BRL` deve ser contado e investigado | Alerta, pois promoções, erros ou diferenças de período podem explicar o caso |
| `RN-15` | Temporal | Data dentro da cobertura | A data deve estar entre a menor e a maior data declaradas para a versão do corpus | Erro para esta versão; atualizar os limites quando novos arquivos forem incorporados |
| `RN-16` | Unicidade analítica | Duplicidade potencial | Repetições da combinação de revendedor, produto, data e preço devem ser quantificadas | Alerta; a fonte não fornece identificador único de observação |

### 4.1 Esboço de Implementação em Pandera

O schema usa nomes canônicos, permite os nulos previstos e acumula falhas com `lazy=True`.

```python
import pandera.pandas as pa
from pandera.pandas import Check, Column, DataFrameSchema

state_codes = {
    "AC", "AL", "AP", "AM", "BA", "CE", "DF", "ES", "GO",
    "MA", "MT", "MS", "MG", "PA", "PB", "PR", "PE", "PI",
    "RJ", "RN", "RS", "RO", "RR", "SC", "SP", "SE", "TO",
}

schema = DataFrameSchema(
    {
        "STATE_CODE": Column(str, Check.isin(state_codes), nullable=False),
        "FUEL_PRODUCT_NAME": Column(str, nullable=False),
        "PRICE_OBSERVATION_DATE": Column(pa.Date, nullable=False),
        "SALE_PRICE_BRL": Column(float, Check.greater_than(0), nullable=False),
        "PURCHASE_PRICE_BRL": Column(
            float,
            Check.greater_than(0),
            nullable=True,
        ),
        "PRICE_UNIT": Column(str, nullable=False),
        "FUEL_MARKET_SEGMENT": Column(
            str,
            Check.isin({"Automotivos", "GLP"}),
            nullable=False,
        ),
    },
    strict=False,
    coerce=True,
)

validated_data_frame = schema.validate(data_frame, lazy=True)
```

Regras entre colunas e formatos exigem `Check` de DataFrame ou funções vetorizadas.

## 5. Referências

- Agência Nacional do Petróleo, Gás Natural e Biocombustíveis. [Série Histórica de Preços de Combustíveis](https://www.gov.br/anp/pt-br/centrais-de-conteudo/dados-abertos/serie-historica-de-precos-de-combustiveis). Acesso em 23 jul. 2026.
- Pandera. [Documentação oficial](https://pandera.readthedocs.io/en/). Acesso em 23 jul. 2026.
