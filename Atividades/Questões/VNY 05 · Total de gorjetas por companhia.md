---
lista: "[[01 - Registros de viagens de Nova York|Registros de viagens de Nova York]]"
resolvida: true
---
## Questão 05 - Total de gorjetas por companhia

### Enunciado

Gere o valor total de gorjetas recebidas por companhia.

> [!success]- Resposta
>
> A tabela `period_company_metrics` e a função `rank_period` são as da questão 02.
>
> ```python
> company_tip_totals = rank_period("TOTAL_TIPS_USD").with_columns(
>     pl.col("TOTAL_TIPS_USD").round(2)
> )
> company_tip_totals.write_csv(results_table_folder / "PERIOD-TIP-TOTALS.csv")
> company_tip_totals
> ```
>
> | Posição | Companhia | Gorjetas (US\$) |
> |---|---|---|
> | 1 | Uber | 100.725.038,94 |
> | 2 | Lyft | 38.773.313,05 |
