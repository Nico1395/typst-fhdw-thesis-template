#import "config.typ": settings, cover
#import "@preview/glossarium:0.5.9": make-glossary, register-glossary, print-glossary, gls, glspl
#import "backmatter/abbreviations.typ": abbreviations

#show: doc => settings(doc)



// frontmatter
#cover()
#pagebreak()
#set page(numbering: "i", number-align: center)
#set heading(numbering: none)
#counter(page).update(1)

#include "backmatter/non-disclosure.typ"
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
#set page(numbering: "1", number-align: center)
#counter(page).update(1)
#set heading(numbering: "1.1")

#include "sections/introduction.typ"
#pagebreak()



// backmatter
#set heading(numbering: none)

#include "frontmatter/addendum.typ"
#pagebreak()

#bibliography("references.bib", style: "apa", title: "Quellenverzeichnis")
#pagebreak()

#include "frontmatter/affidavit.typ"
