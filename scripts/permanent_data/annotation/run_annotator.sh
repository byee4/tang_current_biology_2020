#!/usr/bin/env annotator

sed -e 's/chr//g' inputs/CZ25180_over_CZ26430.bed > inputs/CZ25180_over_CZ26430.bed.fixed;
sed -i -e 's/M/MtDNA/g' inputs/CZ25180_over_CZ26430.bed.fixed;
sed -e 's/chr//g' inputs/CZ26430_over_CZ25180.bed > inputs/CZ26430_over_CZ25180.bed.fixed;
sed -i -e 's/M/MtDNA/g' inputs/CZ26430_over_CZ25180.bed.fixed;

annotator \
--input inputs/CZ25180_over_CZ26430.bed.fixed \
--output outputs/CZ25180_over_CZ26430.bed.annotated \
--species ce10 \
--gtfdb inputs/Caenorhabditis_elegans.WBcel235.80.gtf.db &

annotator \
--input inputs/CZ26430_over_CZ25180.bed.fixed \
--output outputs/CZ26430_over_CZ25180.bed.annotated \
--species ce10 \
--gtfdb inputs/Caenorhabditis_elegans.WBcel235.80.gtf.db &


