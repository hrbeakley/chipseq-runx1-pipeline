#!/usr/bin/env nextflow

process TAGDIR {
    label 'process_low'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(bam)

    output:
    tuple val("${bam.baseName}"), path("${bam.baseName}_tags")

    shell:
    """ 
    makeTagDirectory ${bam.baseName}_tags $bam
    """

    stub:
    """
    mkdir ${bam.baseName}_tags
    """
}


