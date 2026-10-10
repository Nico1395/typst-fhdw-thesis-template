#import "config.typ": settings, cover, includeSection
#import "@preview/glossarium:0.5.9": make-glossary, register-glossary, print-glossary, gls, glspl
#import "frontmatter/abbreviations.typ": abbreviations

#show: doc => settings(doc)



// frontmatter
// - cover
// - gender notice (if needed)
// - non-disclosure (if needed)
// - table of contents
// - abbreviations
// - images/illustrations
// - tables

#cover()
#pagebreak()
#set page(numbering: "i", number-align: right)
#set heading(numbering: none)
#counter(page).update(1)

#include "frontmatter/gender-notice.typ" // auskommentieren oder löschen falls gegendert wird
#pagebreak()

#include "frontmatter/non-disclosure.typ" // auskommentieren oder löschen falls nicht benötigt
#pagebreak()

= Inhaltsverzeichnis
#outline(title: none, depth: 3)
#pagebreak()

= Abkürzungsverzeichnis
#show: make-glossary
#register-glossary(abbreviations)
#print-glossary(
  abbreviations,
  deduplicate-back-references: true
)
#pagebreak()

= Abbildungsverzeichnis
#outline(target: figure.where(kind: image), title: none)
#pagebreak()

= Tabellenverzeichnis
#outline(target: figure.where(kind: table), title: none)
#pagebreak()



// sections
#set page(numbering: "1", number-align: right)
#counter(page).update(1)
#set heading(numbering: "1.1")

#includeSection("sections/introduction.typ")
#includeSection("sections/fundamentals.typ")
#includeSection("sections/summary.typ")



// backmatter
// - addendum
// - references
// - affidavit

#set heading(numbering: none)

#include "backmatter/addendum.typ"
#pagebreak()

#bibliography("references.bib", style: "apa", title: "Quellenverzeichnis")
#pagebreak()

#include "backmatter/affidavit.typ"
