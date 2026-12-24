# Bash CSV ETL & Batch Data Processing Pipeline

[![Portuguese](https://img.shields.io/badge/README-Portugu%C3%AAs-009739?style=flat-square)](README.pt-BR.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](LICENSE)
![Bash](https://img.shields.io/badge/Linux-Bash-4EAA25?style=flat-square&logo=gnu-bash&logoColor=white)
![ETL](https://img.shields.io/badge/Data-CSV%20%2F%20ETL-1F6FEB?style=flat-square)

> Linux/Bash CSV inspection and batch processing with standard Unix tools. Optional decimal-comma normalization uses a text heuristic for simple semicolon-delimited files; it is not a general CSV parser.

## Scope and limitations

`csv_summary.sh` is line-oriented, not a CSV parser: line counts are newline counts, and columns are counted from delimiters in the first line. Quoted delimiters and multiline fields are not handled as CSV records.

Normalization replaces digit-comma-digit patterns everywhere, including quoted text. It rejects a comma delimiter and the same input/output file, but overwrites a different existing output file. Review the result and keep a backup; use a CSV-aware tool for complex CSVs.

Run the regression checks with `bash tests/test_csv_summary.sh`. The GitHub Actions workflow runs them on pushes and pull requests.

## Quick Start (Runnable Out of the Box)

```bash
chmod +x csv_summary.sh

# 1. Inspect the included sample CSV
./csv_summary.sh sample_data/demo_semicolon.csv --delimiter ';'

# 2. Heuristically normalize decimal commas -> dots (refuses to run on ',' delimiter)
./csv_summary.sh sample_data/demo_semicolon.csv --delimiter ';' --normalize sample_data/demo_clean.csv
```

### Before → After (`sample_data/demo_semicolon.csv`)

| Before (Brazilian/EU Excel export) | After (`--delimiter ';' --normalize`) |
| :--- | :--- |
| `1;P001;78,5;172,4;74,2;No;120;80` | `1;P001;78.5;172.4;74.2;No;120;80` |
| `2;P002;86,0;165,0;89,5;Yes;145;92` | `2;P002;86.0;165.0;89.5;Yes;145;92` |

> *Safety guard:* Passing `--normalize` with a comma delimiter (`,`) exits with a clear error instead of corrupting CSV columns.

## Recorded Full-Scale Output (`csv_etl_pipeline.ipynb`)

```text
Processed forms: 300
Female: 150 | Male: 150
Diabetes (Yes): 75
Hypertensive (SBP >= 140 or DBP >= 90): 90
Mean HR: 82.58 bpm | Mean Height: 169.89 cm | Mean Weight: 82.46 kg
```

## Repository Structure

```text
bash-csv-etl-pipeline/
├── csv_summary.sh                  # Safe, delimiter-aware Bash CLI
├── sample_data/demo_semicolon.csv  # Runnable sample input
├── csv_etl_pipeline.ipynb          # Reproducible Unix pipelines & recorded outputs
├── LICENSE                         # MIT
├── .gitignore
├── README.md                       # English (default)
└── README.pt-BR.md                 # Portuguese
```

## License & Contact

MIT © Pedro Chavez Campos · [LinkedIn](https://www.linkedin.com/in/pedro-chavez-campos/) · pedrocampos2005@gmail.com  
*Available for internships and remote freelance CSV cleaning / Linux automation work.*
