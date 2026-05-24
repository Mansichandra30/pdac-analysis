# Data

The raw data files are not included in this repository due to their large size.

## Dataset

| Field | Details |
|---|---|
| Name | Single-cell RNA-seq of pancreatic ductal adenocarcinoma |
| Accession | GSE155698 |
| Source | NCBI Gene Expression Omnibus (GEO) |
| URL | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE155698 |
| Paper | Peng et al. (2019) Cell Reports |
| Cells | 57,530 |
| Samples | 24 PDAC tumour + 11 normal pancreas |
| Species | Human (Homo sapiens) |
| Format | 10x Genomics Matrix Market (.mtx) |

## How to Download

1. Go to https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE155698
2. Scroll to the bottom of the page to the **Supplementary Files** section
3. Download the following files for at least one tumour sample and one normal sample:
   - `matrix.mtx.gz` — gene expression count matrix
   - `barcodes.tsv.gz` — cell barcodes
   - `features.tsv.gz` — gene names

4. Place the files in this `data/` directory with the following structure:

```
data/
├── tumour/
│   ├── matrix.mtx.gz
│   ├── barcodes.tsv.gz
│   └── features.tsv.gz
└── normal/
    ├── matrix.mtx.gz
    ├── barcodes.tsv.gz
    └── features.tsv.gz
```

## Important Notes

- Gene IDs are in Ensembl format (e.g. ENSG00000141510) and require conversion to gene symbols
- Gene symbol conversion is handled automatically in the analysis notebook using the MyGene library
- Full dataset download is approximately 2-4 GB
- For initial testing, downloading 1 tumour + 1 normal sample is sufficient
