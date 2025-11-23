#!/usr/bin/env nextflow

process SAMTOOLS_FLAGSTAT {
    label 'process_single'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(bam)

    output:
    path("${bam.baseName}_flagstat.txt")

    shell:
    """ 
    samtools flagstat $bam > ${bam.baseName}_flagstat.txt
    """

    stub:
    """
    touch ${bam.baseName}_flagstat.txt
    """
}