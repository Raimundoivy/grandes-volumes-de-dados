---
lista: "[[02 - Validação de esquemas|Validação de esquemas]]"
resolvida: true
---
## Questão 03 - DataFrameSchema com as regras

### Enunciado

Criar um `DataFrameSchema` com as principais colunas e pelo menos cinco regras.

> [!success]- Resposta
>
> ```python
> STATES_BY_REGION = {
>     "N": ["AC", "AP", "AM", "PA", "RO", "RR", "TO"],
>     "NE": ["AL", "BA", "CE", "MA", "PB", "PE", "PI", "RN", "SE"],
>     "CO": ["DF", "GO", "MT", "MS"],
>     "SE": ["ES", "MG", "RJ", "SP"],
>     "S": ["PR", "RS", "SC"],
> }
> STATE_TO_REGION = {
>     state: region for region, states in STATES_BY_REGION.items() for state in states
> }
> VALID_FUEL_PRODUCTS = [
>     "DIESEL",
>     "DIESEL S10",
>     "ETANOL",
>     "GASOLINA",
>     "GASOLINA ADITIVADA",
>     "GNV",
> ]
> VALID_MEASUREMENT_UNITS = ["R$ / litro", "R$ / m³"]
>
> fuel_price_schema = pa.DataFrameSchema(
>     {
>         "REGION_CODE": pa.Column(str, pa.Check.isin(list(STATES_BY_REGION))),
>         "STATE_CODE": pa.Column(str, pa.Check.isin(list(STATE_TO_REGION))),
>         "MUNICIPALITY_NAME": pa.Column(str, pa.Check.str_length(min_value=1)),
>         "RETAILER_LEGAL_NAME": pa.Column(str, pa.Check.str_length(min_value=1)),
>         "RETAILER_CNPJ": pa.Column(
>             str, pa.Check.str_matches(r"^\d{2}\.\d{3}\.\d{3}/\d{4}-\d{2}$")
>         ),
>         "STREET_NAME": pa.Column(str, pa.Check.str_length(min_value=1)),
>         "STREET_NUMBER": pa.Column(str, nullable=True),
>         "ADDRESS_COMPLEMENT": pa.Column(str, nullable=True),
>         "NEIGHBORHOOD_NAME": pa.Column(str, nullable=True),
>         "POSTAL_CODE": pa.Column(str, pa.Check.str_matches(r"^\d{5}-\d{3}$")),
>         "FUEL_PRODUCT_NAME": pa.Column(str, pa.Check.isin(VALID_FUEL_PRODUCTS)),
>         "PRICE_OBSERVATION_DATE": pa.Column(
>             "datetime64[ns]",
>             pa.Check.in_range(pd.Timestamp("2021-01-01"), pd.Timestamp("2021-12-31")),
>         ),
>         "SALE_PRICE_BRL": pa.Column(float, pa.Check.gt(0)),
>         "PURCHASE_PRICE_BRL": pa.Column(float, pa.Check.ge(0), nullable=True),
>         "MEASUREMENT_UNIT": pa.Column(str, pa.Check.isin(VALID_MEASUREMENT_UNITS)),
>         "BRAND_NAME": pa.Column(str, pa.Check.str_length(min_value=1)),
>     },
>     checks=[
>         pa.Check(
>             lambda data_frame: (
>                 data_frame["STATE_CODE"].map(STATE_TO_REGION)
>                 == data_frame["REGION_CODE"]
>             ),
>             name="STATE_MATCHES_REGION",
>             error="A UF deve pertencer à região informada.",
>         ),
>         pa.Check(
>             lambda data_frame: (
>                 (data_frame["FUEL_PRODUCT_NAME"] == "GNV")
>                 == (data_frame["MEASUREMENT_UNIT"] == "R$ / m³")
>             ),
>             name="PRODUCT_MATCHES_UNIT",
>             error="GNV usa m³; os demais combustíveis usam litro.",
>         ),
>     ],
>     strict=True,
> )
> ```
