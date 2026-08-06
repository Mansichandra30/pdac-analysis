# Pipeline — PDAC scRNA-seq Nextflow Workflow

This directory contains the Nextflow DSL2 pipeline that wraps the full 
scRNA-seq analysis into a single reproducible workflow.

## Overview
raw data (GSE155698)
↓
QC_FILTERING
↓
NORMALISATION
↓
CLUSTERING
↓
ANNOTATION
↓
results/adata_annotated.h5ad

## Requirements

- Nextflow >= 23.0
- Java >= 11
- Python 3.11 with dependencies in `requirements.txt`
- Docker (optional, for containerised runs)

## Usage

**Local run:**
```bash
nextflow run main.nf -profile local
```

**HPC (SLURM):**
```bash
nextflow run main.nf -profile hpc
```

**AWS Batch:**
```bash
nextflow run main.nf -profile aws
```

## Parameters

| Parameter | Default | Description |
|-----------|---------|-------------|
| `min_genes` | 200 | Minimum genes per cell |
| `max_genes` | 7000 | Maximum genes per cell |
| `max_mito_pct` | 20 | Maximum mitochondrial % |
| `n_hvgs` | 2000 | Number of highly variable genes |
| `n_pcs` | 30 | PCs for neighbourhood graph |
| `leiden_resolution` | 0.3 | Leiden clustering resolution |
| `random_seed` | 42 | Random seed for reproducibility |

## Output

| File | Description |
|------|-------------|
| `adata_qc.h5ad` | QC-filtered AnnData |
| `adata_normalised.h5ad` | Normalised + HVG-selected |
| `adata_clustered.h5ad` | UMAP + Leiden clusters |
| `adata_annotated.h5ad` | Cell type annotated |
| `reports/pipeline_report.html` | Execution report |
| `reports/timeline.html` | Timeline report |

## Notes

This pipeline is designed to run on Linux/HPC/AWS. 
Windows users should use WSL2 or run on a cloud instance.
