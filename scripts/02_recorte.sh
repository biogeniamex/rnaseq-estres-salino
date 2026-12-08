#!/usr/bin/env bash
# Recorte de adaptadores y bases de baja calidad con fastp
set -euo pipefail

# Lee los parámetros de parametros.yaml
param() { awk -v k="$1:" '$1 == k {print $2}' parametros.yaml; }
CALIDAD=$(param calidad_minima)
LONGITUD=$(param longitud_minima)
ADAPTADOR=$(param adaptador)

mkdir -p resultados/recortado

for r1 in data/raw/*_R1.fastq.gz; do
  muestra=$(basename "$r1" _R1.fastq.gz)
  fastp \
    -i "$r1" -I "data/raw/${muestra}_R2.fastq.gz" \
    -o "resultados/recortado/${muestra}_R1.fastq.gz" \
    -O "resultados/recortado/${muestra}_R2.fastq.gz" \
    --qualified_quality_phred "$CALIDAD" \
    --length_required "$LONGITUD" \
    --adapter_sequence "$ADAPTADOR" \
    --html "resultados/recortado/${muestra}_fastp.html" \
    --json "resultados/recortado/${muestra}_fastp.json"
done
