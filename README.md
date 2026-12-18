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
- component_type: The type of section
    - chapter: a chapter and its sections
    - appendix: an appendix and its sections
    - glossary
    - bibliography
    - index
    - author_bio
