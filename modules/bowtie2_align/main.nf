#!/usr/bin/env nextflow

process BOWTIE2_ALIGN {
    label 'process_high'
    container 'ghcr.io/bf528/bowtie2:latest'

    input:
    tuple val(name), path(read)
    tuple val(consensus), path(index)

    output:
    path("${name}.bam")

    shell:
    """ 
    bowtie2 -p ${task.cpus - 1} -x bowtie2_index/${consensus} -U $read | samtools view -bS - > ${name}.bam
    """
    stub:
    """
    touch ${name}.bam
    """
}