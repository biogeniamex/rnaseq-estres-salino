#!/usr/bin/env bash
# Control de calidad de las lecturas crudas con FastQC y resumen con MultiQC
set -euo pipefail

mkdir -p resultados/qc_crudo

fastqc data/raw/*.fastq.gz --outdir resultados/qc_crudo --threads 4
multiqc resultados/qc_crudo --outdir resultados/qc_crudo
