#!/usr/bin/env nextflow

process TRIM {
    label 'process_medium'
    container 'ghcr.io/bf528/trimmomatic:latest'
    publishDir params.outdir, mode: 'copy'

    
    input:
    tuple val(sample_id), path(read)
    path(adapters)

    output:
    tuple val(sample_id), path("*_trimmed.fastq.gz"), emit: trimmed_reads
    tuple val(sample_id), path("*.log"), emit: log

    shell:
    """
    trimmomatic SE -threads ${task.cpus} \
    ${read} ${sample_id}_trimmed.fastq.gz \
    ILLUMINACLIP:$adapters:2:30:10:2:True LEADING:3 TRAILING:3 \
    2> ${sample_id}_trimmomatic.log
    """

    stub:
    """
    touch ${sample_id}_stub_trim.log
    touch ${sample_id}_stub_trimmed.fastq.gz
    """
}
