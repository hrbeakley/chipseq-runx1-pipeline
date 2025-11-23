#!/usr/bin/env nextflow

process ANNOTATE {
    label 'process_medium'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(peaks)
    path(ref)
    path(gtf)

    output:
    path("annotated_peaks.txt")

    shell:
    """
    annotatePeaks.pl $peaks $ref -gtf $gtf -cpu $task.cpus > "annotated_peaks.txt"
    """

    stub:
    """
    touch annotated_peaks.txt
    """
}



