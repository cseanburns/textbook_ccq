#!/usr/bin/env bash
  
TOC_FILE="toc_clean.tsv"

compare_chapters() {
	local tmpdir
	tmpdir=$(mktemp -d)

	for n in 01 02 03 04 05; do
		awk -F'\t' -v ed="e$n" \
			'$2 == ed && $4 == 1 && $8 == "chapter" { print $6 }' "$TOC_FILE" > "$tmpdir/edition_$n.txt"
		done

	vimdiff "$tmpdir"/edition_*.txt

	rm -rf -- "$tmpdir"
}

compare_chapters

