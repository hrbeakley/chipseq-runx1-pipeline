#!/usr/bin/env nextflow

process BAMCOVERAGE {
    label 'process_medium'
    container 'ghcr.io/bf528/deeptools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    tuple path(bam), path(bai)

    output:
    path "${bam.baseName}.bw"

    shell:
    """ 
    bamCoverage -b $bam -o ${bam.baseName}.bw -p ${task.cpus}
    """

    stub:
    """
    touch ${bam.baseName}.bw
    """
}