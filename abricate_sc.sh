#!/bin/bash

# Abricate virulence factor screening for S. constellatus genomes
# Abricate version: 1.0.1
# Database: VFDB
# Author: Hasnain Jadoon

# Paths
GENOME_DIR=~/sc47_genomes/sc_hq_assemblies
OUTPUT_DIR=~/sc47_genomes/sc_abricate_results

# Create output directory
mkdir -p $OUTPUT_DIR

# Screen each genome against VFDB
echo "Screening S. constellatus genomes against VFDB..."
for genome in $GENOME_DIR/*.fna; do

    sample=$(basename $genome .fna)
    echo "Processing: $sample"

    abricate \
        --db vfdb \
        --minid 80 \
        --mincov 80 \
        $genome \
        > $OUTPUT_DIR/${sample}_vfdb.txt

done

# Summarize results
echo "Generating summary matrix..."
abricate --summary $OUTPUT_DIR/*_vfdb.txt \
    > $OUTPUT_DIR/sc_vfdb_summary_matrix.txt

echo "Virulence factor screening complete. Results in: $OUTPUT_DIR"
echo "Summary matrix: $OUTPUT_DIR/sc_vfdb_summary_matrix.txt"
