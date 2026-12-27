# Ambiente

Um ambiente só, com Python 3.13 e `uv`, serve a todos os notebooks da disciplina. Na raiz do repositório, um comando instala tudo:

```bash
bash Ambiente/instalar.sh
```

O script instala o `uv`, se faltar, e põe o Python, as bibliotecas e o Java no `.venv` desta pasta, fora do git. Ele não pede senha de administrador e roda no Linux ou no WSL.

Os notebooks usam caminhos relativos, então cada um roda a partir da pasta `Código/` em que está:

```bash
export UV_PROJECT="$PWD/Ambiente"
cd Atividades/Código
uv run jupyter execute "Viagens - Download.ipynb" --inplace
uv run jupyter execute "Viagens - Análise.ipynb" --inplace
uv run jupyter execute "Combustíveis - Validação do esquema.ipynb" --inplace
```

Em `Trabalhos/Formatos de arquivo/Código`, a ordem é `Combustíveis - Download.ipynb`, `Combustíveis - Consolidação.ipynb`, um notebook por formato e, por último, `Comparação dos formatos.ipynb`.

`XML.ipynb`, `Avro.ipynb`, `SequenceFile.ipynb` e `RC.ipynb` usam o Spark 4.3.0, que roda com o Java 25 instalado pelo script.

Os dados baixados ficam em pastas `Dados/`, que o `.gitignore` exclui.
