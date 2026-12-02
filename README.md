# The mRNA decay factor CAR-1/LSM14 regulates axon regeneration via mitochondrial calcium dynamics

Scripts and notebooks for the GFP::CAR-1 seCLIP (single-end eCLIP) processing in:

> Tang NH, Kim KW, Xu S, Blazie SM, Yee BA, Yeo GW, Jin Y, Chisholm AD. *Current Biology* 2020;30(5):865-876.e7. https://doi.org/10.1016/j.cub.2019.12.061

Samples: `CZ25180` = GFP::CAR-1(FL), `CZ26430` = GFP::CAR-1(ΔSm) (from the GEO metadata sheet, GSE124714). Each sample is used as the background for the other.

## Contents

| File | Description | Feeds |
|---|---|---|
| `scripts/permanent_data/single_end_clip_fixnames_singlethreaded/ECLIP_single_end_clip_fixnames_singlethreaded_INPUT.yaml` | Input manifest for the single-end eCLIP pipeline (0.2.1, ce10): UMI extraction, adapter trimming, repeat removal, STAR mapping, UMI dedup, CLIPper peaks. The IP fastq is also listed as the "input" because the pipeline needs one; the real background is the other IP (see `normalize/`). | Read counts in STAR Methods (4,022,150 / 5,470,606 usable reads); BAMs and peaks used by all steps below |
| `scripts/permanent_data/normalize/CZ25180_over_CZ26430.yaml`, `CZ26430_over_CZ25180.yaml` | Input manifests for `input_normalize` (inputnorm 0.0.1). They normalize the CLIPper peaks of one IP against the other IP and then compress overlapping peaks. | GEO peak BEDs; Table S1 |
| `scripts/permanent_data/annotation/run_annotator.sh` | Renames chromosomes to Ensembl style (`chr` dropped, `M` changed to `MtDNA`) to make `*.bed.fixed`, then annotates peaks with `annotator` (ce10, WBcel235.80 GTF db). | Gene-level peak lists behind Table S1 (micu-1 peak at IV:13299691-13299814, Fig 5B) |
| `notebooks/permanent_data/normalize/filter_normalizations.ipynb` | Adds `chr` back to the `*.bed.fixed` peaks and writes `*.fixedchrom.unfiltered.bed` (cell 5). Cell 4 also writes peaks filtered at -log10 P >= 3 and log2 FC >= 3. | GEO processed files `CZ25180_over_CZ26430.bed` and `CZ26430_over_CZ25180.bed` (md5 match) |
| `scripts/permanent_data/makebigwigfiles/run_makebigwigfiles.sh` | Makes RPM-normalized strand-specific bigWigs from the deduplicated BAMs. | GEO bigWigs (md5 match); Fig 5B read density tracks |
| `scripts/permanent_data/maketrackhubs/run_maketrackhubs.sh` | Builds a UCSC track hub (ce10) from those bigWigs. | Probably how the Fig 5B tracks were viewed |

## Tools

From the code and logs: eCLIP single-end pipeline 0.2.1 (cwltool 1.0.20180306140409, conda env `eclip-0.2.1`), with umi_tools, cutadapt, STAR (RepBase 18.05 repeat index, then ce10), CLIPper (`--species ce10`); inputnorm 0.0.1 (toil 3.15.0a1; `overlap_peakfi_with_bam_PE.pl`, `peakscompress.pl`); `annotator` (version not recorded) against `Caenorhabditis_elegans.WBcel235.80.gtf.db`; `makebigwigfiles`; `maketrackhubs`. Genome build is ce10.

The paper says "uniquely mapped to C. elegans genome" without naming a build, and does not mention input normalization or the ce10/WBcel235 versions.

## Notes

- The notebook uses a Python 2.7.14 kernel (`Python 2`).
- Notebook outputs were cleared.
- Paths refer to the original storage on the UCSD TSCC cluster (`/home/bay001/...`, `/projects/ps-yeolab*/...`). BAMs, peak files and annotation databases are not included.
- As run, the pipeline manifest and `run_makebigwigfiles.sh` also processed a third sample, `VT1986`, which is not in the paper or GEO (see the first commit). Those entries were removed so the scripts cover only the published samples. `run_maketrackhubs.sh` takes every bigWig in `inputs/`, so the original hub also showed VT1986.
- Table S1 filter, per the STAR Methods: genes with CLIPper peaks more than 2-fold enriched in CAR-1(ΔSm) over CAR-1(FL), with fold enrichment from reads in peaks normalized to total usable reads (1,190 genes). The paper gives no p-value cutoff for the peaks. This is not the log2 FC >= 3 (8-fold) filter in cell 4 of `filter_normalizations.ipynb`. No surviving code makes the Table S1 list. Filtering the annotated `CZ26430_over_CZ25180` peaks at log2 FC >= 1 and -log10 P >= 2 gives 1,188 unique gene IDs (1,193 when multi-gene peaks are split). It includes the micu-1 peak at IV:13299691-13299814 (log2 FC 1.26, -log10 P 2.01), which the paper cites. The final filtering was probably done outside this code.
- Not included because no code was found (likely co-author work): HISAT2/Cufflinks/Cuffdiff analysis (Table S1 column B, 29 overlapping genes), FastQC, and the total read counts (43,905,923 and 64,702,729).

## License

See `LICENSE` (UC Regents, non-commercial academic use).
