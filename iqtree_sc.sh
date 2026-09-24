#!/bin/bash

# IQ-TREE2 phylogenetic analysis for S. constellatus genomes
# IQ-TREE version: 3.0.1
# Input: Panaroo core genome alignment
# Author: Hasnain Jadoon

# Paths
INPUT=~/sc47_genomes/sc_panaroo_results/core_gene_alignment.aln
OUTPUT_DIR=~/sc47_genomes/sc_iqtree_results

# Create output directory
mkdir -p $OUTPUT_DIR

echo "Starting IQ-TREE2 phylogenetic analysis for S. constellatus..."

iqtree \
    -s $INPUT \
    --prefix $OUTPUT_DIR/sc_core_genome \
    -m GTR+G \
    -B 1000 \
    -T 16 \
    --redo

echo "Phylogenetic analysis complete. Results in: $OUTPUT_DIR"
echo "Tree file: $OUTPUT_DIR/sc_core_genome.treefile"
