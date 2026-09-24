#!/bin/bash

# NCBI datasets download for S. constellatus genomes
# datasets version: 18.32.0
# Author: Hasnain Jadoon

# Paths
OUTPUT_DIR=~/sc47_genomes/sc_download
ACCESSION_FILE=~/sc47_genomes/accessions_55.txt

# Create output directory
mkdir -p $OUTPUT_DIR

# Step 1 — Download genomes
echo "Downloading S. constellatus genomes from NCBI..."
datasets download genome \
    accession \
    --inputfile $ACCESSION_FILE \
    --include genome \
    --filename $OUTPUT_DIR/sc_genomes.zip

# Step 2 — Unzip
echo "Unzipping genomes..."
unzip $OUTPUT_DIR/sc_genomes.zip \
    -d $OUTPUT_DIR/sc_unpacked

# Step 3 — Copy all .fna files to one folder
echo "Organizing genome files..."
mkdir -p $OUTPUT_DIR/sc_fna_files
find $OUTPUT_DIR/sc_unpacked \
    -name "*.fna" \
    -exec cp {} $OUTPUT_DIR/sc_fna_files/ \;

# Step 4 — Count downloaded genomes
echo "Total genomes downloaded:"
ls $OUTPUT_DIR/sc_fna_files/*.fna | wc -l

echo "Download complete. Genomes in: $OUTPUT_DIR/sc_fna_files"
