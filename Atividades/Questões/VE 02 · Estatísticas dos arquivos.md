---
lista: "[[02 - Validação de esquemas|Validação de esquemas]]"
resolvida: true
---
## Questão 02 - Estatísticas dos arquivos

### Enunciado

Ler os metadados e apresentar estatísticas dos arquivos.

> [!success]- Resposta
>
> ```python
> remote_metadata = pd.DataFrame(remote_metadata_records)
> remote_metadata["SIZE_MIB"] = remote_metadata["SIZE_BYTES"] / (1024**2)
> display(remote_metadata)
> display(remote_metadata["SIZE_MIB"].describe().to_frame("SIZE_MIB"))
> ```
>
> | Arquivo | Tamanho (MiB) | Linhas |
> |---|---|---|
> | `ca-2021-01.csv` | 55,23 | 334.681 |
> | `ca-2021-02.csv` | 77,55 | 472.856 |
> | Total | 132,78 | 807.537 |
>
> | Estatística | Tamanho (MiB) |
> |---|---|
> | Média | 66,39 |
> | Desvio-padrão | 15,78 |
> | Mínimo | 55,23 |
> | Mediana | 66,39 |
> | Máximo | 77,55 |
