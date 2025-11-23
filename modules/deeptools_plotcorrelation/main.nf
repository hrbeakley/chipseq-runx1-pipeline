#!/usr/bin/env nextflow

process PLOTCORRELATION {
    label 'process_single'
    container 'ghcr.io/bf528/deeptools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(npz)
    val(corrtype)

    output:
    path("heatmap_pearsonCorr_readCounts.png")

    shell:
    """ 
    plotCorrelation -in $npz -c $corrtype -p heatmap -o heatmap_pearsonCorr_readCounts.png
    """

    stub:
    """
    touch heatmap_pearsonCorr_readCounts.png
    """
}






