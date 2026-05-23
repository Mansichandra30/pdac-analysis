# Single-Cell Transcriptomic Atlas of Pancreatic Ductal Adenocarcinoma

Project Goal: 

Pancreatic ductal adenocarcinoma has a 12% five-year survival rate one of the worst of any cancer largely because it's diagnosed late and its tumour microenvironment actively suppresses immune responses. Traditional bulk RNA sequencing can't resolve the cellular heterogeneity driving this complexity. I chose scRNA-seq because it profiles each cell individually, allowing us to identify rare malignant populations, characterise immunosuppressive cell types, and understand the transcriptional programmes underlying PDAC's therapy resistance. This project reanalyses the largest publicly available PDAC single-cell dataset using modern methods including doublet detection and Leiden clustering to produce a fully annotated tumour cell atlas.

> An end-to-end scRNA-seq pipeline mapping cell type heterogeneity in pancreatic cancer from raw counts to annotated cell atlas, with cloud-native Nextflow + AWS Batch architecture.

![Python](https://img.shields.io/badge/Python-3.11-blue)
![Scanpy](https://img.shields.io/badge/Scanpy-1.9.8-green)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange)

---

> **Note:** This project is actively being built over 8 weeks. README will be updated as each analysis phase is completed.

---

## Project Overview

Pancreatic ductal adenocarcinoma (PDAC) is one of the most lethal cancers, with a 5-year survival rate below 12%. A major challenge is its highly heterogeneous tumour microenvironment different cell types interact to drive tumour growth, immune evasion, and therapy resistance.

This project applies single-cell RNA sequencing (scRNA-seq) analysis to the publicly available PDAC dataset (GSE155698, Peng et al. 2019) to:

- Identify and annotate distinct cell populations in the tumour microenvironment
- Compare malignant ductal cells against normal pancreatic ductal cells
- Characterise immune cell infiltration patterns in PDAC
- Deploy the analysis as a reproducible cloud-native pipeline using Nextflow and AWS Batch

## Dataset

| Field | Details |
|---|---|
| Accession | GSE155698 |
| Source | NCBI Gene Expression Omnibus |
| Paper | Peng et al. (2019) Cell Reports |
| Cells | 57,530 |
| Samples | 24 PDAC tumour + 11 normal pancreas |
| Species | Human |

See `data/README.md` for download instructions.

## Tools & Technologies

| Category | Tools |
|---|---|
| Language | Python 3.11 |
| scRNA-seq Analysis | Scanpy, AnnData |
| Doublet Detection | Scrublet |
| Pipeline Orchestration | Nextflow |
| Cloud Storage | AWS S3 |
| Cloud Compute | AWS Batch |
| Gene ID Conversion | MyGene |
| Data Processing | Pandas, NumPy, SciPy |
| Visualisation | Matplotlib, Seaborn |
| IDE | VS Code + Jupyter Notebooks |

## Project Structure

```
pdac-scrna-seq/
├── README.md
├── LICENSE
├── .gitignore
├── requirements.txt
├── environment.yml
├── notebooks/
│   └── pdac_analysis.ipynb
├── pipeline/
│   ├── main.nf
│   ├── nextflow.config
│   └── conf/
│       └── aws.config
├── data/
│   └── README.md
└── results/
    └── README.md
```

## How to Run

### Prerequisites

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

## References

- Peng et al. (2019). Single-Cell RNA-Seq Highlights Intra-Tumoral Heterogeneity and Malignant Progression in Pancreatic Ductal Adenocarcinoma. Cell Reports.
- Wolf FA, Angerer P, Theis FJ. (2018). SCANPY: large-scale single-cell gene expression data analysis. Genome Biology.
- Traag VA, Waltman L, van Eck NJ. (2019). From Louvain to Leiden. Scientific Reports.
- Nextflow: Di Tommaso P, et al. (2017). Nature Biotechnology.

## License

This project is open source and available under the MIT License.
