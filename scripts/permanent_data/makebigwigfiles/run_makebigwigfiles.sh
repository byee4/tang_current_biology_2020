#!/bin/bash

makebigwigfiles \
--bam inputs/CAR1.CZ25180_IP.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.bam \
--bw_pos outputs/CAR1.CZ25180_IP.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.norm.pos.bw \
--bw_neg outputs/CAR1.CZ25180_IP.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.norm.neg.bw \
--genome /projects/ps-yeolab/genomes/ce10/ce10.chrom.sizes \
--direction f

makebigwigfiles \
--bam inputs/CAR1.CZ26430_IP.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.bam \
--bw_pos outputs/CAR1.CZ26430_IP.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.norm.pos.bw \
--bw_neg outputs/CAR1.CZ26430_IP.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.norm.neg.bw \
--genome /projects/ps-yeolab/genomes/ce10/ce10.chrom.sizes \
--direction f
