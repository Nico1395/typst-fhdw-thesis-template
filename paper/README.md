# Template Usage Guide
- **Typst Version:** 0.15.1
- **Datum:** 10.10.2026

The following is a brief guide for working on the student thesis.

## Requirements
- No (!), separate compiler is needed, unlike with LaTeX.
- A Typst editor, such as:
  - _Visual Studio Code_ (or an alternative) with the [_Tinymist Typst_](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension
  - [_Typesetter_](https://codeberg.org/haydn/typesetter) for GNOME
  - [_Typst Web_](https://typst.app/)

## Structure
- `main.typ`: Main page in which pages are added
- `config.typ`: Configuration in which the style and lists are set up
- `vars.typ`: User-specific variables
- `references.bib`: Sources in BibTeX format
- `abbreviations.typ`: Collection of abbreviations used in the text
- `/frontmatter/*`: All dedicated pages before the main content
- `/section/*`: All dedicated pages of the thesis content
- `/backmatter/*`: All dedicated pages after the main content

## What needs to be customized when using the template?
Anyone familiar with the LaTeX template should find their way around here. In effect, something very similar needs to be done.

- The variables in `vars.typ` must be fully customized for the author.
- Disable the gender notice in `vars.typ` with `configs.usegendernotice: false` if gender-neutral language is used.
- Enable the non-disclosure notice in `vars.typ` with `configs.usecompany: true` if the thesis is written for a partner company.
- Insert your signature in `/backmatter/affidavit.typ`.
- As long as `configs.final: false`, a red revision date is displayed in the page header and on the cover. When `configs.final: true`, this is removed and the thesis is theoretically ready for submission.

## Usage
For details, refer to the official Typst documentation, the Typst forum, and Google. However, the template already provides some of the basics, so it can be explored first.

### Headings and Text
Text is simply written into any `.typ` file at the appropriate position. Headings are mainly written with a symbol, as in Markdown. Instead of `#`, however, `=` is used:

```
= Heading 1
== Heading 2
=== Heading 3
etc...
```