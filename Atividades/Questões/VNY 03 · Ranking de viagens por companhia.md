---
lista: "[[01 - Registros de viagens de Nova York|Registros de viagens de Nova York]]"
resolvida: true
---
## Questão 03 - Ranking de viagens por companhia

### Enunciado

Gere um ranking de número de viagens realizadas por companhia (do período e por mês).

> [!success]- Resposta
>
> As tabelas `period_company_metrics` e `monthly_company_metrics` e as funções `rank_period` e `rank_months` são as da questão 02.
>
> ```python
> period_trip_ranking = rank_period("TRIP_COUNT")
> period_trip_ranking.write_csv(results_table_folder / "PERIOD-TRIP-RANKING.csv")
> period_trip_ranking
>
> monthly_trip_ranking = rank_months("TRIP_COUNT")
> monthly_trip_ranking.write_csv(results_table_folder / "MONTHLY-TRIP-RANKING.csv")
> monthly_trip_ranking
> ```
>
> Do período, de janeiro a junho de 2024:
>
> | Posição | Companhia | Viagens |
> |---|---|---|
> | 1 | Uber | 89.864.554 |
> | 2 | Lyft | 31.000.114 |
>
> Por mês:
>
> | Mês | Posição | Companhia | Viagens |
> |---|---|---|---|
> | 01/2024 | 1 | Uber | 14.432.755 |
> | 01/2024 | 2 | Lyft | 5.231.175 |
> | 02/2024 | 1 | Uber | 14.409.305 |
> | 02/2024 | 2 | Lyft | 4.949.843 |
> | 03/2024 | 1 | Uber | 15.621.998 |
> | 03/2024 | 2 | Lyft | 5.658.790 |
> | 04/2024 | 1 | Uber | 14.704.197 |
> | 04/2024 | 2 | Lyft | 5.028.841 |
> | 05/2024 | 1 | Uber | 15.538.267 |
> | 05/2024 | 2 | Lyft | 5.166.271 |
> | 06/2024 | 1 | Uber | 15.158.032 |
> | 06/2024 | 2 | Lyft | 4.965.194 |
