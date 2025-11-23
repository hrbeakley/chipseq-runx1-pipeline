# BF528 Project 3: ChIPseq

This repo contains a Nextflow workflow and associated modules used to reproduce key components of the RUNX1 ChIP-seq analysis from Barutcu et al. (2016) [1]. The pipeline performs sample QC, reference genome indexing, read alignment, genome track generation, peak calling and filtering, motif discovery, and downstream visualizations. 

Also included is report.ipynb (and its HTML export), which summarizes key results and compares them with findings reported in the original study. 


### Reference

[1] Barutcu, A. R., Hong, D., Lajoie, B. R., McCord, R. P., van Wijnen, A. J., Lian, J. B., Stein, J. L., Dekker, J., Imbalzano, A. N., & Stein, G. S. (2016). RUNX1 contributes to higher-order chromatin organization and gene regulation in breast cancer cells. Biochimica et Biophysica Acta (BBA) – Gene Regulatory Mechanisms, 1859(11), 1389–1397. https://doi.org/10.1016/j.bbagrm.2016.08.003