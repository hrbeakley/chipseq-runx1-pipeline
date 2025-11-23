#!/usr/bin/env nextflow

process FINDPEAKS {
    label 'process_single'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    tuple val(rep), path(tags)

    output:
    path("${rep}_peaks.txt")

    shell:
    def ip    = tags.find { it.name.startsWith('IP_') }
    def input = tags.find { it.name.startsWith('INPUT_') }
    """ 
    findPeaks $ip -style factor -o ${rep}_peaks.txt -i $input
    """

    stub:
    """
    touch ${rep}_peaks.txt
    """
}


