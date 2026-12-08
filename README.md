# RNA-seq: respuesta de *Arabidopsis thaliana* al estrés salino

Proyecto de ejemplo para el taller **Git y GitHub para biólogos** de BioGenIA. Los datos son ficticios.

## Diseño experimental

- Organismo: *Arabidopsis thaliana* Col-0, plántulas de 14 días
- Condiciones: control y NaCl 150 mM durante 24 h
- Réplicas: 3 biológicas por condición
- Secuenciación: Illumina, paired-end 2 × 150 pb

La información de cada muestra está en `sample-metadata.tsv`.

## Estructura

```
README.md                     este archivo
protocolo_extraccion_rna.md   protocolo de extracción de RNA
parametros.yaml               parámetros del control de calidad y del análisis
sample-metadata.tsv           tabla de muestras
scripts/01_qc.sh              control de calidad con FastQC y MultiQC
scripts/02_recorte.sh         recorte de adaptadores y calidad con fastp
data/raw/                     lecturas crudas (FASTQ)
resultados/                   salidas de los scripts
```

## Cómo correr el análisis

Requiere FastQC, MultiQC y fastp.

```
bash scripts/01_qc.sh
bash scripts/02_recorte.sh
```
## Responsable: BioGenIA

## Datos crudos: Depósito en SRA pendiente 

## Datos

Los FASTQ crudos no se incluyen en este repositorio, se depositarán en SRA.

## Licencia 

MIT. Ver LICENSE.