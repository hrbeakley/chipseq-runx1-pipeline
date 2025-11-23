#!/usr/bin/env nextflow

process BEDTOOLS_REMOVE {
    label 'process_low'
    container 'ghcr.io/bf528/bedtools:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    path(repr)
    path(blacklist)

    output:
    path("repr_peaks_filtered.bed")

    shell:
    """
    bedtools subtract -a $repr -b $blacklist -A > "repr_peaks_filtered.bed"
    """

    stub:
    """
    touch repr_peaks_filtered.bed
    """
}