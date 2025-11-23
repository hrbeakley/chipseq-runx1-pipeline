#!/usr/bin/env nextflow

process COMPUTEMATRIX {
    label 'process_medium'
    container 'ghcr.io/bf528/deeptools:latest'
    publishDir params.outdir, mode:'copy'
    
    input:
    path(bws)
    path(bed)
    val(window)

    output:
    path("matrix.gz")

    shell:
    """
    computeMatrix scale-regions \
        -S ${bws.join(' ')} \
        -R $bed \
        -b $window \
        -a $window \
        -o "matrix.gz" \
        -p $task.cpus \
    """
    
    stub:
    """
    touch matrix.gz
    """
}