#!/usr/bin/env nextflow

process POS2BED {
    label 'process_single'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    path(txt)

    output:
    path("${txt.baseName}.bed")

    shell:
    """
    pos2bed.pl $txt > ${txt.baseName}.bed
    """

    stub:
    """
    touch ${txt.baseName}.bed
    """
}


