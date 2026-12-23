# Pipeline de ETL e Limpeza de CSV com Bash

[![English](https://img.shields.io/badge/README-English-0969DA?style=flat-square)](README.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](LICENSE)
![Bash](https://img.shields.io/badge/Linux-Bash-4EAA25?style=flat-square&logo=gnu-bash&logoColor=white)
![ETL](https://img.shields.io/badge/Dados-CSV%20%2F%20ETL-1F6FEB?style=flat-square)

> Pipeline em Linux/Bash para inspeção, normalização segura de vírgula decimal (em CSVs separados por `;`, comuns em exportações do Excel no Brasil/Europa) e agregação em lote com ferramentas Unix nativas (`head`, `tr`, `wc`, `grep`, `cut`, `sed`, `awk`).

## Quick Start (Roda Direto)

```bash
chmod +x csv_summary.sh

# 1. Inspecionar o arquivo de exemplo
./csv_summary.sh sample_data/demo_semicolon.csv --delimiter ';'

# 2. Normalizar vírgulas decimais -> pontos com segurança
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
