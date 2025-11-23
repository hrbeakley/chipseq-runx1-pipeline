#!/usr/bin/env nextflow

process SAMTOOLS_IDX {
    label 'process_medium'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(bam)

    output:
    tuple path(bam), path("${bam}.bai")

    shell:
    """ 
    samtools index -@ $task.cpus $bam
    """

    stub:
    """
    touch ${bam}.bai
    """
}