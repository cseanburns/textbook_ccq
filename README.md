# textbook_ccq

Textbook Analysis for CCQ Paper

## Methods

Details forthcoming on methods (diachronic comparative content analysis) used to analyze textbook.

### toc.tsv

The `toc.tsv` file contains the following fields:

- entry_id: A unique identifier
- edition_id: Which edition contains the entry
- parent_id: The immediate parent entry
- level: Depth within the hierarchy
- order: The entry's position in the TOC
- heading: The exact heading, transcribed verbatim
- page: The printed page number
- content_type: The type of section
    - chapter: a chapter and its sections
    - appendix: an appendix and its sections
    - glossary
    - bibliography
    - index
    - author_bio

### editions.tsv

The `editions.tsv` file contains the following fields:

- edition_id: Unique identifier
- edition_number: Published edition number (1-5)
- year: Publication year
- title: Title as it appears on the title page
- authors: Author names as printed, separated by semicolons
- publisher: Publisher as printed
- isbn: ISBN-13
- total_pages: total numbered pages in the book
- toc_pages: Pages containting the table of contents
- glossary_pages: Pages containing the glossary
- notes: Relevant bibliographic or transcription notes
