#!/usr/bin/env nextflow

process SAMTOOLS_SORT {
    label 'process_low'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(bam)

    output:
    path("${bam.baseName}.sorted.bam")

    shell:
    """ 
    samtools sort -@ $task.cpus $bam > ${bam.baseName}.sorted.bam
    """
    stub:
    """
    touch ${bam.baseName}.stub.sorted.bam
    """
}