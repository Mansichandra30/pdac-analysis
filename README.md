# Single-Cell Transcriptomic Atlas of Pancreatic Ductal Adenocarcinoma

A reproducible Python pipeline for single-cell RNA-seq analysis of PDAC tumour 
microenvironment — from raw 10x Genomics counts to a fully annotated cell atlas 
identifying 25 distinct cell populations across 47,166 cells.

![Python](https://img.shields.io/badge/Python-3.11-blue)
![Scanpy](https://img.shields.io/badge/Scanpy-1.10.4-green)
![AnnData](https://img.shields.io/badge/AnnData-0.11.3-orange)
![License](https://img.shields.io/badge/License-MIT-brightgreen)
---

## 📋 Overview

This project reanalyses the largest publicly available PDAC single-cell dataset 
(GSE155698, Peng et al. 2019) using modern methods to characterise the tumour 
microenvironment. Pancreatic ductal adenocarcinoma has a 12% five-year survival 
rate — one of the worst of any cancer — largely because it is diagnosed late and 
its tumour microenvironment actively suppresses immune responses.

The pipeline processes 18 samples (15 tumour + 3 adjacent normal) through:

1. **Data Loading** — Import 10x Genomics matrices, audit and merge 18 samples
2. **Quality Control** — Scrublet doublet detection, mitochondrial filtering
3. **Normalisation** — CP10K normalisation, log1p, highly variable gene selection
4. **Dimensionality Reduction** — PCA (30 components), UMAP embedding
5. **Clustering** — Leiden algorithm (resolution 0.3) → 27 clusters
6. **Annotation** — Wilcoxon marker genes + CellTypist validation → 25 cell types
7. **TME Analysis** — Composition, immune infiltration, tumour vs normal comparison

  
## Key Results

| Metric | Value |
|--------|-------|
| Raw cells loaded | 58,511 |
| Cells after QC | 47,166 (80.6% retention) |
| Genes analysed | 26,093 |
| Samples | 18 (15 tumour + 3 adjacent normal) |
| Cell types identified | 25 |
| Clustering resolution | Leiden 0.3 |
| Doublet detection | Scrublet (0.7% doublet rate) |

---

## What I Found

- **Malignant ductal cells** form the largest tumour population with multiple 
  transcriptional subtypes (MUC1+, ITGB4+, PSCA+, stressed)
- **Acinar cells** dominate normal pancreas (~30%) but are nearly absent in 
  tumour — reflecting replacement by malignant tissue
- **Heavy myeloid infiltration** — macrophages, monocytes, and neutrophils 
  together represent the dominant immune population in PDAC
- **T cell exhaustion** — exhausted T cells (TIGIT+, CTLA4+) confirmed, 
  consistent with PDAC immune evasion
- **Cancer-associated fibroblasts** consistently present across all tumour 
  samples, confirming desmoplastic stroma
- **Patient heterogeneity** is substantial — ductal tumour proportions range 
  from ~20% to ~70% across patients

---

## Dataset

| Field | Details |
|---|---|
| Accession | GSE155698 |
| Source | NCBI Gene Expression Omnibus |
| Paper | Peng et al. (2019) Cell Reports |
| Cells | 58,511 |
| Samples | 17 PDAC tumour + 3 adjacent normal (20 total)|
| Excluded   | PDAC_TISSUE_14, PDAC_TISSUE_16 — corrupted downloads |
| Species | Human |

See `data/README.md` for download instructions.

## Analysis Pipeline
Raw 10x matrices (GSE155698)
↓
01 — Data loading          18 samples → single AnnData (58,511 cells)
↓
02 — Quality control       Scrublet + mito filter → 47,166 cells
↓
03 — Normalisation         CP10K + log1p + 2,000 HVGs
↓
04 — Clustering            PCA (30 PCs) → UMAP → Leiden (resolution 0.3)
↓
05 — Annotation            Wilcoxon markers + CellTypist validation
↓
06 — TME analysis          Composition, immune infiltration, tumour vs normal

---

## Notebooks

| Notebook | Description | Output |
|----------|-------------|--------|
| `01_data_loading.ipynb` | Load GSE155698, audit samples | `adata_raw.h5ad` |
| `02_quality_control.ipynb` | QC filtering, doublet detection | `adata_qc.h5ad` |
| `03_normalisation.ipynb` | CP10K, log1p, HVG selection | `adata_normalised.h5ad` |
| `04_clustering.ipynb` | PCA, UMAP, Leiden clustering | `adata_clustered.h5ad` |
| `05_annotation.ipynb` | Marker genes, CellTypist | `adata_annotated.h5ad` |
| `06_tme_analysis.ipynb` | TME composition, immune infiltration | Figures |

## Tools & Technologies

| Category | Tools |
|----------|-------|
| Language | Python 3.11 |
| scRNA-seq analysis | Scanpy 1.10.4, AnnData 0.11.3 |
| Doublet detection | Scrublet |
| Cell type annotation | CellTypist (Immune_All_Low model) |
| Pipeline | Nextflow DSL2 |
| Data processing | Pandas, NumPy, SciPy |
| Visualisation | Matplotlib, Seaborn |


## Project Structure

```
pdac-scrna-seq/
├── README.md
├── LICENSE
├── .gitignore
├── requirements.txt
├── environment.yml
├── notebooks/
│   ├── 01_data_loading.ipynb
│   ├── 02_quality_control.ipynb
│   ├── 03_normalisation.ipynb
│   ├── 04_clustering.ipynb
│   ├── 05_annotation.ipynb
│   └── 06_tme_analysis.ipynb
├── pipeline/
│   ├── main.nf
│   ├── nextflow.config
│   ├── Dockerfile
│   ├── envs/
│   └──README.md
├── data/
│   └── README.md
└── results/
    └── figures/

```
## 📊 Pipeline Stages

### 1. Data Loading
Loads 18 samples from GSE155698 into a single AnnData object. 
Two samples (PDAC_TISSUE_14, PDAC_TISSUE_16) excluded due to corrupted downloads.

### 2. Quality Control
Filters cells based on:
- Minimum genes per cell: 200
- Maximum genes per cell: 7,000
- Maximum mitochondrial %: 20% (following Peng et al. 2019)
- Doublet detection: Scrublet per sample (expected rate 6%)

### 3. Normalisation & Feature Selection
- Normalises to 10,000 counts per cell (CP10K)
- log1p transformation
- 2,000 highly variable genes selected (batch-corrected by sample)
- Scaled to zero mean, unit variance

### 4. Dimensionality Reduction & Clustering
- PCA: 50 components computed, 30 selected from elbow plot
- Neighbourhood graph: n_neighbors=15, n_pcs=30
- UMAP embedding (random_state=42)
- Leiden clustering at resolution 0.3 → 27 clusters

### 5. Cell Type Annotation
- Wilcoxon rank-sum test for marker genes per cluster
- Manual annotation using PDAC literature markers
- Validated with CellTypist (Immune_All_Low model)
- 25 final cell types identified

### 6. TME Analysis
- Cell type composition per sample (stacked bar charts)
- Tumour vs normal comparison (horizontal bar chart)
- Immune infiltration heatmap across all 18 samples

---


## 🚀 Quick Start

### Installation


```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/pdac-scrna-seq.git
cd pdac-scrna-seq

# Create conda environment
conda env create -f environment.yml
conda activate pdac-scrna

# Download dataset (see data/README.md for instructions)
```

### Run the analysis

```bash
# Launch Jupyter
jupyter notebook

# Open notebooks/pdac_analysis.ipynb and run all cells
```

## Key Figures

All figures are in `results/figures/`:

- `umap_publication.png` — annotated UMAP with 25 cell types
- `tme_composition_per_sample.png` — cell type composition per patient
- `tme_tumour_vs_normal.png` — tumour vs normal comparison
- `tme_immune_heatmap.png` — immune infiltration across samples
- `umap_dotplot_publication.png` — marker gene dot plot

---

## References

- Peng et al. (2019). Single-Cell RNA-Seq Highlights Intra-Tumoral Heterogeneity and Malignant Progression in Pancreatic Ductal Adenocarcinoma. Cell Reports.
- Wolf FA, Angerer P, Theis FJ. (2018). SCANPY: large-scale single-cell gene expression data analysis. Genome Biology.
- Traag VA, Waltman L, van Eck NJ. (2019). From Louvain to Leiden. Scientific Reports.
- Nextflow: Di Tommaso P, et al. (2017). Nature Biotechnology.

## License

This project is open source and available under the MIT License.

## ⚠️ Disclaimer

This project is for research and educational purposes only. Results reproduce 
and extend Peng et al. (2019) and should be validated by domain experts before 
biological interpretation or clinical application. This is not a clinical tool.**


**Author**: Mansi Chandra  
**Field**: Bioinformatics
