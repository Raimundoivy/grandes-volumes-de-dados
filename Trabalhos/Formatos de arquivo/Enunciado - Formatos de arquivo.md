# 1º Trabalho — Pesquisas e Implementações sobre Alguns Tipos de Arquivos Utilizados na Análise de Dados

**Instituto Federal de Educação, Ciência e Tecnologia do Amazonas (IFAM)** — Bacharelado em Ciência da Computação
**Disciplina:** Programação para Análise de Dados
**Título:** Práticas com Formatos de Dados e Manipulação de Arquivos de Grandes Volumes
**Professor:** Marcelo Chamy Machado

## 1. Descrição do Trabalho

Este trabalho visa consolidar o conhecimento sobre serialização, compressão, encoding e arquiteturas de armazenamento (Linha vs. Coluna, Disco vs. Memória). Deve-se realizar uma pesquisa teórica aprofundada e uma implementação prática comparativa utilizando um dataset de grande volume.

## 2. Tipos de Arquivo a Pesquisar

Fazer pesquisa sobre tipos de dados, conforme descritos abaixo:

1. **Baseados em Texto**
   - 1.1 - CSV
   - 1.2 - XML
   - 1.3 - JSON
2. **Baseados em Linha**
   - 2.1 - SequenceFile
   - 2.2 - AVRO
3. **Baseados em Colunas**
   - 3.1 - RC
   - 3.2 - ORC
   - 3.3 - Parquet
   - 3.4 - Carbon Data
4. **Baseados em Memória**
   - 4.1 - Arrow

As pesquisas devem abordar os seguintes tópicos (de todos os tipos):

- **A** - Origem / Histórico
- **B** - Estrutura
- **C** - Encoding
- **D** - Compressão

## 3. Implementação

Fazer a implementação de leituras de todos os tipos de dados, e criação de gráficos com comparações de:

- Como ler somente os metadados.
- Selecionar somente algumas colunas e comparar com o tempo de leitura do dado completo.
- Tempo de escrita vs. tempo de leitura.
- Tamanho em disco (com diferentes compressões: Snappy, Gzip, Zstd) — após salvar arquivos nos diferentes padrões.
- Uso de memória RAM durante o processamento.
- Deve controlar (e imprimir) o tempo total de processamento.

## 4. Critérios de Pontuação e Rubrica

### A: Pesquisa Teórica e Fundamentação

Avaliado: qualidade do conteúdo no Jupyter Notebook.

| Critério | Descrição |
|---|---|
| Origem e Contexto | Explicar o "porquê" da criação do formato e breve histórico (ex: o problema que o Parquet resolveu no Hadoop). |
| Estrutura e Arquitetura | Demonstrar como o dado toca o disco/memória (ex: Row Groups, Footers, Páginas, Memory Layout). |
| Encoding e Compressão | Explicar tecnicamente os mecanismos usados (ex: Dictionary Encoding, Bit Packing, diferença Snappy/Gzip/Zstd). |

### B: Implementação e Análise Prática

Avaliado: código no Jupyter Notebook e gráficos gerados.

| Critério | Descrição |
|---|---|
| Leitura Seletiva (Projection) | Provar com gráficos a diferença de tempo entre ler o arquivo todo vs. ler apenas 1 coluna (nos formatos que suportam isso). |
| Escrita vs. Leitura | Gráfico comparando o tempo de persistir o dataset vs. tempo de carregá-lo. |
| Tamanho em Disco e Compressão | Gráfico comparando o tamanho final do arquivo com diferentes codecs (Snappy, Gzip, Zstd) vs. o arquivo de texto original (CSV). |
| Metadados e RAM | Demonstração de leitura apenas dos metadados e gráfico/dados do uso de memória RAM durante o processo (usando `psutil` ou similar). |

### C: Formatação e Normas

- **Aferição:** o arquivo Jupyter Notebook entregue.
- Entregar no formato Jupyter Notebook (.ipynb) com os resultados das células já executados e visíveis.
- Indicação clara de todas as referências bibliográficas e fontes de pesquisa (links, papers, documentações oficiais utilizadas)

## 5. Resumo das Regras de Entrega

1. **Dataset:** utilizar exclusivamente o dataset consolidado de grandes volumes indicado nos links e escolhido previamente. Indicar link do dataset e características principais (finalidade, volume de dados — linhas x colunas, tipos de dados, período utilizado).
