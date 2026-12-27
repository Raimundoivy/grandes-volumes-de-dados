---
lista: "[[01 - Registros de viagens de Nova York|Registros de viagens de Nova York]]"
resolvida: true
---
## Questão 02 - Ranking de distâncias por companhia

### Enunciado

Gere um ranking de distâncias percorridas por companhia (do período e por mês).

> [!success]- Resposta
>
> ```python
> def raw_month_path(month: str) -> Path:
>     return raw_data_folder / f"fhvhv_tripdata_{month}.parquet"
>
>
> COMPANY_NAME_EXPRESSION = (
>     pl.col("hvfhs_license_num")
>     .replace_strict(COMPANY_NAME_BY_LICENSE)
>     .alias("COMPANY_NAME")
> )
>
> monthly_company_metrics = (
>     pl.scan_parquet(
>         [raw_month_path(month) for month in MONTHS_TO_PROCESS],
>         include_file_paths="SOURCE_PATH",
>     )
>     .group_by("SOURCE_PATH", "hvfhs_license_num")
>     .agg(
>         pl.len().alias("TRIP_COUNT"),
>         pl.col("trip_miles").sum().alias("TOTAL_DISTANCE_MILES"),
>         pl.col("base_passenger_fare").sum().alias("TOTAL_BASE_PASSENGER_FARE_USD"),
>         pl.col("tips").sum().alias("TOTAL_TIPS_USD"),
>     )
>     .with_columns(
>         COMPANY_NAME_EXPRESSION,
>         pl.col("SOURCE_PATH")
>         .str.extract(r"(\d{4}-\d{2})\.parquet$")
>         .alias("TRIP_MONTH"),
>     )
>     .sort("TRIP_MONTH", "COMPANY_NAME")
>     .collect(engine="streaming")
> )
>
> period_company_metrics = monthly_company_metrics.group_by("COMPANY_NAME").agg(
>     pl.col("TRIP_COUNT", "^TOTAL_.*$").sum()
> )
>
> def rank_period(metric: str) -> pl.DataFrame:
>     return (
>         period_company_metrics.select("COMPANY_NAME", metric)
>         .sort([metric, "COMPANY_NAME"], descending=[True, False])
>         .with_row_index("RANK", offset=1)
>     )
>
>
> def rank_months(metric: str) -> pl.DataFrame:
>     return (
>         monthly_company_metrics.select("TRIP_MONTH", "COMPANY_NAME", metric)
>         .with_columns(
>             pl.col(metric)
>             .rank("ordinal", descending=True)
>             .over("TRIP_MONTH")
>             .alias("RANK")
>         )
>         .select("RANK", "TRIP_MONTH", "COMPANY_NAME", metric)
>         .sort(["TRIP_MONTH", "RANK", "COMPANY_NAME"])
>     )
>
>
> period_distance_ranking = rank_period("TOTAL_DISTANCE_MILES").with_columns(
>     pl.col("TOTAL_DISTANCE_MILES").round(3)
> )
> period_distance_ranking.write_csv(results_table_folder / "PERIOD-DISTANCE-RANKING.csv")
> period_distance_ranking
>
> monthly_distance_ranking = rank_months("TOTAL_DISTANCE_MILES").with_columns(
>     pl.col("TOTAL_DISTANCE_MILES").round(3)
> )
> monthly_distance_ranking.write_csv(
>     results_table_folder / "MONTHLY-DISTANCE-RANKING.csv"
> )
> monthly_distance_ranking
> ```
>
> Do período, de janeiro a junho de 2024:
>
> | Posição | Companhia | Distância (mi) |
> |---|---|---|
> | 1 | Uber | 450.267.799,64 |
> | 2 | Lyft | 155.720.241,17 |
>
> Por mês:
>
> | Mês | Posição | Companhia | Distância (mi) |
> |---|---|---|---|
> | 01/2024 | 1 | Uber | 70.710.607,48 |
> | 01/2024 | 2 | Lyft | 24.435.018,91 |
> | 02/2024 | 1 | Uber | 71.613.466,12 |
> | 02/2024 | 2 | Lyft | 23.836.995,99 |
> | 03/2024 | 1 | Uber | 77.211.271,19 |
> | 03/2024 | 2 | Lyft | 28.139.264,38 |
> | 04/2024 | 1 | Uber | 73.340.608,82 |
> | 04/2024 | 2 | Lyft | 26.070.283,66 |
> | 05/2024 | 1 | Uber | 79.045.388,72 |
> | 05/2024 | 2 | Lyft | 27.488.077,25 |
> | 06/2024 | 1 | Uber | 78.346.457,31 |
> | 06/2024 | 2 | Lyft | 25.750.600,99 |
