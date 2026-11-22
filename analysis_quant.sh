#!/usr/bin/env bash

TOC_FILE="toc_clean.tsv"

get_total_sections() {
	local total_sections
	for i in {1..5} ; do
		total_sections=$(grep -c "e0${i}" "$TOC_FILE")
		printf "Edition %d contains %d sections\n" "$i" "$total_sections"
	done
}

get_total_chapters() {
	ed_1=$(awk -F'\t' '/e01/ && $4 == 1 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_2=$(awk -F'\t' '/e02/ && $4 == 1 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_3=$(awk -F'\t' '/e03/ && $4 == 1 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_4=$(awk -F'\t' '/e04/ && $4 == 1 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_5=$(awk -F'\t' '/e05/ && $4 == 1 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	printf "Edition one has %d chapters\n" "$ed_1"
	printf "Edition two has %d chapters\n" "$ed_2"
	printf "Edition three has %d chapters\n" "$ed_3"
	printf "Edition four has %d chapters\n" "$ed_4"
	printf "Edition five has %d chapters\n" "$ed_5"
}

get_total_appendices() {
	ed_1=$(awk -F'\t' '/e01/ && $4 == 1 && $8 == "appendix"' "$TOC_FILE" | wc -l)
	ed_2=$(awk -F'\t' '/e02/ && $4 == 1 && $8 == "appendix"' "$TOC_FILE" | wc -l)
	ed_3=$(awk -F'\t' '/e03/ && $4 == 1 && $8 == "appendix"' "$TOC_FILE" | wc -l)
	ed_4=$(awk -F'\t' '/e04/ && $4 == 1 && $8 == "appendix"' "$TOC_FILE" | wc -l)
	ed_5=$(awk -F'\t' '/e05/ && $4 == 1 && $8 == "appendix"' "$TOC_FILE" | wc -l)
	printf "Edition one has %d appendices\n" "$ed_1"
	printf "Edition two has %d appendices\n" "$ed_2"
	printf "Edition three has %d appendices\n" "$ed_3"
	printf "Edition four has %d appendices\n" "$ed_4"
	printf "Edition five has %d appendices\n" "$ed_5"
}

get_total_second_levels() {
	ed_1=$(awk -F'\t' '/e01/ && $4 == 2 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_2=$(awk -F'\t' '/e02/ && $4 == 2 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_3=$(awk -F'\t' '/e03/ && $4 == 2 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_4=$(awk -F'\t' '/e04/ && $4 == 2 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_5=$(awk -F'\t' '/e05/ && $4 == 2 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	printf "Edition one has %d second level sections\n" "$ed_1"
	printf "Edition two has %d second level sections\n" "$ed_2"
	printf "Edition three has %d second level sections\n" "$ed_3"
	printf "Edition four has %d second level sections\n" "$ed_4"
	printf "Edition five has %d second level sections\n" "$ed_5"
}

get_total_third_levels() {
	ed_1=$(awk -F'\t' '/e01/ && $4 == 3 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_2=$(awk -F'\t' '/e02/ && $4 == 3 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_3=$(awk -F'\t' '/e03/ && $4 == 3 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_4=$(awk -F'\t' '/e04/ && $4 == 3 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_5=$(awk -F'\t' '/e05/ && $4 == 3 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	printf "Edition one has %d third level sections\n" "$ed_1"
	printf "Edition two has %d third level sections\n" "$ed_2"
	printf "Edition three has %d third level sections\n" "$ed_3"
	printf "Edition four has %d third level sections\n" "$ed_4"
	printf "Edition five has %d third level sections\n" "$ed_5"
}

get_total_fourth_levels() {
	ed_1=$(awk -F'\t' '/e01/ && $4 == 4 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_2=$(awk -F'\t' '/e02/ && $4 == 4 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_3=$(awk -F'\t' '/e03/ && $4 == 4 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_4=$(awk -F'\t' '/e04/ && $4 == 4 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_5=$(awk -F'\t' '/e05/ && $4 == 4 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	printf "Edition one has %d fourth level sections\n" "$ed_1"
	printf "Edition two has %d fourth level sections\n" "$ed_2"
	printf "Edition three has %d fourth level sections\n" "$ed_3"
	printf "Edition four has %d fourth level sections\n" "$ed_4"
	printf "Edition five has %d fourth level sections\n" "$ed_5"
}

get_total_fifth_levels() {
	ed_1=$(awk -F'\t' '/e01/ && $4 == 5 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_2=$(awk -F'\t' '/e02/ && $4 == 5 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_3=$(awk -F'\t' '/e03/ && $4 == 5 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_4=$(awk -F'\t' '/e04/ && $4 == 5 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	ed_5=$(awk -F'\t' '/e05/ && $4 == 5 && $8 == "chapter"' "$TOC_FILE" | wc -l)
	printf "Edition one has %d fifth level sections\n" "$ed_1"
	printf "Edition two has %d fifth level sections\n" "$ed_2"
	printf "Edition three has %d fifth level sections\n" "$ed_3"
	printf "Edition four has %d fifth level sections\n" "$ed_4"
	printf "Edition five has %d fifth level sections\n" "$ed_5"
}

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_sections

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_chapters

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_appendices

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_second_levels

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_third_levels

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_fourth_levels

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
get_total_fifth_levels

printf "%*s\n" 40 '' | tr ' ' '-'	# print horizontal divider line
