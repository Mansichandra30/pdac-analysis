#!/usr/bin/env nextflow
nextflow.enable.dsl=2

// ============================================
// PDAC scRNA-seq Analysis Pipeline
// Author: Mansi Chandra
// Dataset: GSE155698 (Peng et al. 2019)
// ============================================

log.info """
    ╔═══════════════════════════════════════╗
    ║   PDAC scRNA-seq Analysis Pipeline   ║
    ║   Dataset : GSE155698                 ║
    ║   Samples : ${params.n_samples}       ║
    ╚═══════════════════════════════════════╝
""".stripIndent()

// ============================================
// Parameters — all in nextflow.config
// ============================================
params.data_dir         = "./data"
params.results_dir      = "./results"
params.n_samples        = 18
params.min_genes        = 200
params.max_genes        = 7000
params.max_mito_pct     = 20
params.n_hvgs           = 2000
params.n_pcs            = 30
params.n_neighbors      = 15
params.leiden_resolution= 0.3
params.random_seed      = 42

// ============================================
// Process 1 — Quality Control
// ============================================
process QC_FILTERING {
    tag "QC filtering"
    publishDir "${params.results_dir}", mode: 'copy'

    input:
    path data_dir

    output:
    path "adata_qc.h5ad"
    path "figures/qc_*.png"

    script:
    """
    python scripts/01_qc.py \\
        --data_dir ${data_dir} \\
        --min_genes ${params.min_genes} \\
        --max_genes ${params.max_genes} \\
        --max_mito_pct ${params.max_mito_pct} \\
        --output adata_qc.h5ad
    """
}

// ============================================
// Process 2 — Normalisation & HVG Selection
// ============================================
process NORMALISATION {
    tag "Normalisation"
    publishDir "${params.results_dir}", mode: 'copy'

    input:
    path adata_qc

    output:
    path "adata_normalised.h5ad"
    path "figures/hvg_*.png"

    script:
    """
    python scripts/02_normalisation.py \\
        --input ${adata_qc} \\
        --n_hvgs ${params.n_hvgs} \\
        --random_seed ${params.random_seed} \\
        --output adata_normalised.h5ad
    """
}

// ============================================
// Process 3 — Dimensionality Reduction & Clustering
// ============================================
process CLUSTERING {
    tag "Clustering"
    publishDir "${params.results_dir}", mode: 'copy'

    input:
    path adata_normalised

    output:
    path "adata_clustered.h5ad"
    path "figures/umap_*.png"

    script:
    """
    python scripts/03_clustering.py \\
        --input ${adata_normalised} \\
        --n_pcs ${params.n_pcs} \\
        --n_neighbors ${params.n_neighbors} \\
        --resolution ${params.leiden_resolution} \\
        --random_seed ${params.random_seed} \\
        --output adata_clustered.h5ad
    """
}

// ============================================
// Process 4 — Cell Type Annotation
// ============================================
process ANNOTATION {
    tag "Annotation"
    publishDir "${params.results_dir}", mode: 'copy'

    input:
    path adata_clustered

    output:
    path "adata_annotated.h5ad"
    path "figures/annotation_*.png"

    script:
    """
    python scripts/04_annotation.py \\
        --input ${adata_clustered} \\
        --output adata_annotated.h5ad
    """
}

// ============================================
// Workflow — connect processes
// ============================================
workflow {
    // Define input
    data_dir = Channel.fromPath(params.data_dir)

    // Run pipeline
    qc_out        = QC_FILTERING(data_dir)
    norm_out      = NORMALISATION(qc_out[0])
    cluster_out   = CLUSTERING(norm_out[0])
    annot_out     = ANNOTATION(cluster_out[0])

    // Log completion
    annot_out[0].view { "Pipeline complete — annotated object: $it" }
}