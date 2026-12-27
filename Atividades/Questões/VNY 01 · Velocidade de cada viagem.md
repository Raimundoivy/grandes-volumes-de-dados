---
lista: "[[01 - Registros de viagens de Nova York|Registros de viagens de Nova York]]"
resolvida: true
---
## Questão 01 - Velocidade de cada viagem

### Enunciado

Utilizar os campos de pick-up time (data-hora que o passageiro entrou no carro) e drop-off time (data-hora que o passageiro chegou no destino), e utilizando a distância, calcule a velocidade de cada distância.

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
> trip_duration_seconds = (
>     pl.col("dropoff_datetime") - pl.col("pickup_datetime")
> ).dt.total_seconds()
>
> for month in MONTHS_TO_PROCESS:
>     destination_path = processed_data_folder / f"TRIP-SPEEDS-{month}.parquet"
>     (
>         pl.scan_parquet(raw_month_path(month))
>         .filter(trip_duration_seconds > 0)
>         .select(
>             pl.col("hvfhs_license_num").alias("HVFHS_LICENSE_NUMBER"),
>             COMPANY_NAME_EXPRESSION,
>             pl.col("pickup_datetime").alias("PICKUP_DATETIME"),
>             pl.col("dropoff_datetime").alias("DROPOFF_DATETIME"),
>             pl.col("trip_miles").alias("TRIP_DISTANCE_MILES"),
>             trip_duration_seconds.alias("TRIP_DURATION_SECONDS"),
>             (
>                 pl.col("trip_miles")
>                 * MILES_TO_KILOMETERS
>                 * 3600
>                 / trip_duration_seconds
>             ).alias("AVERAGE_SPEED_KMH"),
>         )
>         .sink_parquet(destination_path)
>     )
>     print(f"Processado: {destination_path.name}")
> ```
>
> Primeiras viagens de janeiro de 2024:
>
> | Companhia | Embarque | Desembarque | Distância (mi) | Duração (s) | Velocidade (km/h) |
> |---|---|---|---|---|---|
> | Uber | 2024-01-01 00:28:08 | 2024-01-01 01:05:39 | 2,83 | 2251 | 7,28 |
> | Uber | 2024-01-01 00:12:53 | 2024-01-01 00:20:05 | 1,57 | 432 | 21,06 |
> | Uber | 2024-01-01 00:23:05 | 2024-01-01 00:35:16 | 1,98 | 731 | 15,69 |
> | Uber | 2024-01-01 00:41:04 | 2024-01-01 00:56:34 | 1,99 | 930 | 12,40 |
> | Uber | 2024-01-01 00:57:21 | 2024-01-01 01:10:02 | 2,65 | 761 | 20,17 |
