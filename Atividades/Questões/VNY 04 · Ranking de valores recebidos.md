---
lista: "[[01 - Registros de viagens de Nova York|Registros de viagens de Nova York]]"
resolvida: true
---
## Questão 04 - Ranking de valores recebidos

### Enunciado

Gere um ranking de valores recebidos, do período e por mês.

> [!success]- Resposta
>
> Valor recebido é a tarifa-base (`base_passenger_fare`), sem pedágios, gorjetas, impostos e taxas. As tabelas `period_company_metrics` e `monthly_company_metrics` e as funções `rank_period` e `rank_months` são as da questão 02.
>
> ```python
> period_fare_ranking = rank_period("TOTAL_BASE_PASSENGER_FARE_USD").with_columns(
>     pl.col("TOTAL_BASE_PASSENGER_FARE_USD").round(2)
> )
> period_fare_ranking.write_csv(results_table_folder / "PERIOD-FARE-RANKING.csv")
> period_fare_ranking
>
> monthly_fare_ranking = rank_months("TOTAL_BASE_PASSENGER_FARE_USD").with_columns(
>     pl.col("TOTAL_BASE_PASSENGER_FARE_USD").round(2)
> )
> monthly_fare_ranking.write_csv(results_table_folder / "MONTHLY-FARE-RANKING.csv")
> monthly_fare_ranking
> ```
>
> Do período, de janeiro a junho de 2024:
>
> | Posição | Companhia | Valor (US\$) |
> |---|---|---|
> | 1 | Uber | 2.325.007.763,02 |
> | 2 | Lyft | 776.411.434,90 |
>
> Por mês:
>
> | Mês | Posição | Companhia | Valor (US\$) |
> |---|---|---|---|
> | 01/2024 | 1 | Uber | 351.282.845,87 |
> | 01/2024 | 2 | Lyft | 119.850.087,62 |
> | 02/2024 | 1 | Uber | 353.573.628,07 |
> | 02/2024 | 2 | Lyft | 116.245.984,67 |
> | 03/2024 | 1 | Uber | 403.016.613,40 |
> | 03/2024 | 2 | Lyft | 140.660.667,37 |
> | 04/2024 | 1 | Uber | 382.586.701,82 |
> | 04/2024 | 2 | Lyft | 128.355.238,50 |
> | 05/2024 | 1 | Uber | 424.312.170,09 |
> | 05/2024 | 2 | Lyft | 138.165.645,22 |
> | 06/2024 | 1 | Uber | 410.235.803,77 |
> | 06/2024 | 2 | Lyft | 133.133.811,52 |
