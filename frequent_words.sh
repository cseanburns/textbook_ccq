#!/usr/bin/env bash

# Commands used to identify frequent words in TOCs
 
# most frequent terms in edition 1
awk -F'\t' '$2 == "e01" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '/' ' ' |\
    tr '[:blank:]' '\n' |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    sort | uniq -c | sort -n | awk '$1 >= 5' > e01_frequent_words.txt

# most frequent terms in edition 2
awk -F'\t' '$2 == "e02" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '/' ' ' |\
    tr '[:blank:]' '\n' |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    sort | uniq -c | sort -n | awk '$1 >= 5' > e02_frequent_words.txt

# most frequent terms in edition 3
awk -F'\t' '$2 == "e03" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '/' ' ' |\
    tr '[:blank:]' '\n' |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    sort | uniq -c | sort -n | awk '$1 >= 5' > e03_frequent_words.txt

# most frequent terms in edition 4
awk -F'\t' '$2 == "e04" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '/' ' ' |\
    tr '[:blank:]' '\n' |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    sort | uniq -c | sort -n | awk '$1 >= 5' > e04_frequent_words.txt

# most frequent terms in edition 5
awk -F'\t' '$2 == "e05" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '/' ' ' |\
    tr '[:blank:]' '\n' |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    sort | uniq -c | sort -n | awk '$1 >= 5' > e05_frequent_words.txt

paste e01_frequent_words.txt e02_frequent_words.txt e03_frequent_words.txt e04_frequent_words.txt e05_frequent_words.txt > e01-e05-frequent-words.csv
