# Pipeline de ETL e Limpeza de CSV com Bash

[![English](https://img.shields.io/badge/README-English-0969DA?style=flat-square)](README.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](LICENSE)
![Bash](https://img.shields.io/badge/Linux-Bash-4EAA25?style=flat-square&logo=gnu-bash&logoColor=white)
![ETL](https://img.shields.io/badge/Dados-CSV%20%2F%20ETL-1F6FEB?style=flat-square)

> Inspeção de CSV e processamento em lote com Linux/Bash e ferramentas Unix. A normalização opcional de vírgula decimal usa uma heurística de texto para arquivos simples separados por ponto e vírgula; não é um parser CSV geral.

## Escopo e limitações

`csv_summary.sh` processa linhas, não registros CSV: conta quebras de linha e estima colunas pelos delimitadores da primeira linha. Delimitadores entre aspas e campos com múltiplas linhas não são tratados como registros CSV.

A normalização substitui padrões dígito-vírgula-dígito em qualquer lugar, inclusive em texto entre aspas. Ela recusa delimitador vírgula e a mesma entrada/saída, mas sobrescreve outro arquivo de saída existente. Revise o resultado e mantenha uma cópia; use uma ferramenta que entenda CSV para arquivos complexos.

Execute as verificações com `bash tests/test_csv_summary.sh`. O workflow do GitHub Actions as executa em pushes e pull requests.

## Quick Start (Roda Direto)

```bash
chmod +x csv_summary.sh

# 1. Inspecionar o arquivo de exemplo
./csv_summary.sh sample_data/demo_semicolon.csv --delimiter ';'

# 2. Normalizar vírgulas decimais -> pontos com heurística de texto
./csv_summary.sh sample_data/demo_semicolon.csv --delimiter ';' --normalize sample_data/demo_clean.csv
```

> *Proteção:* O script recusa rodar `--normalize` em CSVs separados por vírgula (`,`) para evitar corromper delimitadores.

## Resultados Registrados (`csv_etl_pipeline.ipynb`)

```text
Formulários processados: 300
Feminino: 150 | Masculino: 150
Diabetes (Sim): 75
Hipertensos (PAS >= 140 ou PAD >= 90): 90
FC média: 82.58 bpm | Altura média: 169.89 cm | Peso médio: 82.46 kg
```

## Arquivos

- `csv_summary.sh` — CLI Bash reutilizável com proteção de delimitador.
- `sample_data/demo_semicolon.csv` — amostra pronta para teste imediato.
- `csv_etl_pipeline.ipynb` — pipelines Unix reproduzíveis e saídas registradas.

## Licença e Contato

MIT © Pedro Chavez Campos · [LinkedIn](https://www.linkedin.com/in/pedro-chavez-campos/) · pedrocampos2005@gmail.com
