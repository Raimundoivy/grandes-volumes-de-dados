---
lista: "[[02 - Validação de esquemas|Validação de esquemas]]"
resolvida: true
---
## Questão 04 - Validação e relatórios de erro

### Enunciado

Validar pelo menos 500.000 linhas e gerar relatórios de erro.

> [!success]- Resposta
>
> ```python
> try:
>     fuel_price_schema.validate(sample, lazy=True)
>     failure_cases = pd.DataFrame(
>         columns=[
>             "schema_context",
>             "column",
>             "check",
>             "check_number",
>             "failure_case",
>             "index",
>         ]
>     )
> except pa.errors.SchemaErrors as schema_errors:
>     failure_cases = schema_errors.failure_cases
>
> failure_cases.to_csv(reports_folder / "VALIDATION-FAILURES.csv", index=False)
> print(f"Linhas validadas: {len(sample):,}")
> print(f"Falhas: {len(failure_cases):,}")
> display(failure_cases.head(20))
> ```
>
> | Medida | Resultado |
> |---|---|
> | Linhas validadas | 807.537 |
> | Falhas | 0 |
>
> O relatório `VALIDATION-FAILURES.csv` sai só com o cabeçalho, porque nenhuma linha violou o esquema.
