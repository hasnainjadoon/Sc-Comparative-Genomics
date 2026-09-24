#!/bin/bash

# Prokka annotation for S. constellatus high quality genomes
# Prokka version: 1.14.6
# Author: Hasnain Jadoon

# Paths
GENOME_DIR=~/sc47_genomes/sc_hq_assemblies
OUTPUT_DIR=~/sc47_genomes/sc_prokka_results

# Create output directory
mkdir -p $OUTPUT_DIR

# Annotate each genome
for genome in $GENOME_DIR/*.fna; do

    sample=$(basename $genome .fna)
    echo "Annotating: $sample"

    prokka \
        --outdir $OUTPUT_DIR/$sample \
        --prefix $sample \
        --genus Streptococcus \
        --species constellatus \
        --kingdom Bacteria \
        --cpus 8 \
        --force \
        $genome

    echo "Done: $sample"

done

echo "All Sc genomes annotated. Results in: $OUTPUT_DIR"
