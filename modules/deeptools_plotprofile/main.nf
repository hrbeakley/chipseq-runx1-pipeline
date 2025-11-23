#!/usr/bin/env nextflow

process PLOTPROFILE {
    label 'process_single'
    container 'ghcr.io/bf528/deeptools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(mat)

    output:
    path("IP_signal_coverage.png")
    
    shell:
    """
    plotProfile -m $mat -o "IP_signal_coverage.png"
    """
    stub:
    """
    touch IP_signal_coverage.png
    """
}