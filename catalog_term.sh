#!/usr/bin/env bash
 
#-----------#
# Appearance of catalog* in the TOCs
#-----------#

## 1st edition
echo "catalog* appears this many times in the 1st edition:\n"
awk -F'\t' '$2 == "e01" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    tr '[:blank:]' '\n' |\
    grep "catalog*" | wc -l

## 2nd edition
echo "catalog* appears this many times in the 2nd edition:\n"
awk -F'\t' '$2 == "e02" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    tr '[:blank:]' '\n' |\
    grep "catalog*" | wc -l

## 3rd edition
echo "catalog* appears this many times in the 3rd edition:\n"
awk -F'\t' '$2 == "e03" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    tr '[:blank:]' '\n' |\
    grep "catalog*" | wc -l

## 4th edition
echo "catalog* appears this many times in the 4th edition:\n"
awk -F'\t' '$2 == "e04" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    tr '[:blank:]' '\n' |\
    grep "catalog*" | wc -l

## 5th edition
echo "catalog* appears this many times in the 5th edition:\n"
awk -F'\t' '$2 == "e05" && $8 == "chapter" { print $6 }' toc_clean.tsv |\
    tr '[:upper:]' '[:lower:]' |\
    tr -d '[:punct:]' |\
    tr '[:blank:]' '\n' |\
    grep "catalog*" | wc -l
