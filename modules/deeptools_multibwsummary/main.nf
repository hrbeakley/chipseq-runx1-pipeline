#!/usr/bin/env nextflow

process MULTIBWSUMMARY {
    label 'process_low'
    container 'ghcr.io/bf528/deeptools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(bws)

    output:
    path "bw_all.npz"

    shell:
    """ 
    multiBigwigSummary bins -b ${bws.join(' ')} -o bw_all.npz -p $task.cpus
    """

    stub:
    """
    touch bw_all.npz
    """
}