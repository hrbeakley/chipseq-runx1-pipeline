include { FASTQC } from './modules/fastqc'
include { TRIM } from './modules/trimmomatic'
include { BOWTIE2_BUILD } from './modules/bowtie2_build'
include { BOWTIE2_ALIGN } from './modules/bowtie2_align'
include { SAMTOOLS_SORT } from './modules/samtools_sort'
include { SAMTOOLS_FLAGSTAT } from './modules/samtools_flagstat'
include { SAMTOOLS_IDX } from '././modules/samtools_idx'
include { MULTIQC } from './modules/multiqc'
include { BAMCOVERAGE } from './modules/deeptools_bamcoverage'
include { MULTIBWSUMMARY } from './modules/deeptools_multibwsummary'
include { PLOTCORRELATION } from './modules/deeptools_plotcorrelation'
include { TAGDIR } from './modules/homer_maketagdir'
include { FINDPEAKS } from './modules/homer_findpeaks'
include { POS2BED } from './modules/homer_pos2bed'
include { BEDTOOLS_INTERSECT } from './modules/bedtools_intersect'
include { BEDTOOLS_REMOVE } from './modules/bedtools_remove'
include { ANNOTATE } from './modules/homer_annotatepeaks'
include { COMPUTEMATRIX } from './modules/deeptools_computematrix'
include { PLOTPROFILE } from './modules/deeptools_plotprofile'
include { FIND_MOTIFS_GENOME } from './modules/homer_findmotifsgenome'

workflow {
    Channel.fromPath(params.samplesheet)
    | splitCsv( header: true )
    | map{ row -> tuple(row.name, file(row.path)) }
    | set { read_ch }

    TRIM(read_ch, params.adapter_fa)

    FASTQC(read_ch)

    BOWTIE2_BUILD(params.genome)

    BOWTIE2_ALIGN(TRIM.out.trimmed_reads, BOWTIE2_BUILD.out)
    
    SAMTOOLS_SORT(BOWTIE2_ALIGN.out)

    SAMTOOLS_IDX(SAMTOOLS_SORT.out)

    SAMTOOLS_FLAGSTAT(BOWTIE2_ALIGN.out)

    BAMCOVERAGE(SAMTOOLS_IDX.out)

    fastqc_zips_only = FASTQC.out.zip.map { name, zip -> zip }
    trim_logs_only = TRIM.out.log.map { id, log -> log }

    multiqc_ch = fastqc_zips_only
            .mix( trim_logs_only )
            .mix( SAMTOOLS_FLAGSTAT.out )
            .collect()
    MULTIQC(multiqc_ch)

    MULTIBWSUMMARY(BAMCOVERAGE.out.collect())

    PLOTCORRELATION(MULTIBWSUMMARY.out, params.corrtype)

    TAGDIR(BOWTIE2_ALIGN.out)

    peaks_ch = TAGDIR.out
        .map { name, path -> tuple(name.split('_')[1], path) }
        .groupTuple(sort: { v -> v.toString().split('/')[-1] })

    FINDPEAKS(peaks_ch)

    POS2BED(FINDPEAKS.out)

    BEDTOOLS_INTERSECT(POS2BED.out.collect())

    BEDTOOLS_REMOVE(BEDTOOLS_INTERSECT.out, params.blacklist)

    ANNOTATE(BEDTOOLS_REMOVE.out, params.genome, params.gtf)

    ip_ch = BAMCOVERAGE.out.filter { it.toString().split('/')[-1].startsWith('IP') }

    COMPUTEMATRIX(ip_ch.collect(), params.ucsc_genes, params.window)

    PLOTPROFILE(COMPUTEMATRIX.out)

    FIND_MOTIFS_GENOME(BEDTOOLS_REMOVE.out,params.genome)
}