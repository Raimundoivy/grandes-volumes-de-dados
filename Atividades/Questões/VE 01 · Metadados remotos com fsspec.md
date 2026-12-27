---
lista: "[[02 - Validação de esquemas|Validação de esquemas]]"
resolvida: true
---
## Questão 01 - Metadados remotos com fsspec

### Enunciado

Adaptar o código com `fsspec` para ler metadados de um ou mais arquivos na fonte original.

> [!success]- Resposta
>
> ```python
> http_file_system = fsspec.filesystem("http")
>
> remote_metadata_records = []
> for file_name in SOURCE_FILE_ENCODINGS:
>     file_url = f"{ANP_AUTOMOTIVE_FILES_BASE_URL}/{file_name}"
>     remote_info = http_file_system.info(file_url)
>     remote_metadata_records.append(
>         {
>             "FILE_NAME": file_name,
>             "SOURCE_URL": file_url,
>             "SIZE_BYTES": remote_info["size"],
>             "CONTENT_TYPE": remote_info["mimetype"],
>         }
>     )
> ```
>
> | Arquivo | Tamanho (bytes) | Tipo |
> |---|---|---|
> | `ca-2021-01.csv` | 57.911.124 | `text/csv` |
> | `ca-2021-02.csv` | 81.317.769 | `text/csv` |
