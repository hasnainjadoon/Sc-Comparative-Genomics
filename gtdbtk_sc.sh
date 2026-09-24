#!/bin/bash

# GTDB-Tk taxonomic classification for S. constellatus genomes
# Database: R220
# Author: Hasnain Jadoon

# Paths
GENOME_DIR=~/sc47_genomes/sc_hq_assemblies
OUTPUT_DIR=~/sc47_genomes/sc_gtdbtk_results
GTDBTK_DB=/path/to/gtdbtk_r220_data

# Create output directory
mkdir -p $OUTPUT_DIR

# Run GTDB-Tk
echo "Running GTDB-Tk classification for S. constellatus genomes..."
gtdbtk classify_wf \
    --genome_dir $GENOME_DIR \
    --out_dir $OUTPUT_DIR \
    --extension fna \
    --cpus 16 \
    --database_version R220

echo "GTDB-Tk classification complete. Results in: $OUTPUT_DIR"
