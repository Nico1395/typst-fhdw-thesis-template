#import "config.typ": settings, cover

#show: doc => settings(doc)



// frontmatter
#cover()
#pagebreak()
#set page(numbering: "i", number-align: center)
#set heading(numbering: none)
#counter(page).update(1)

= Inhaltsverzeichnis
#outline(title: none, depth: 3)
#pagebreak()

= Abbildungsverzeichnis
#outline(target: figure.where(kind: image), title: none)
#pagebreak()

= Tabellenverzeichnis
#outline(target: figure.where(kind: table), title: none)
#pagebreak()

= Abkürzungsverzeichnis
#table(
  columns: (3cm, 1fr),
  stroke: none,
  [*Abkürzung*], [*Bedeutung*],
  [FHDW], [Fachhochschule der Wirtschaft],
  [XYZ], [Beispiel – vor Abgabe ersetzen oder entfernen],
)
#pagebreak()



// chapters
#set page(numbering: "1", number-align: center)
#counter(page).update(1)
#set heading(numbering: "1.1")

#include "sections/textteil.typ"
#pagebreak()



// backmatter
#set heading(numbering: none)

#include "sections/addendum.typ"
#pagebreak()

#bibliography("references.bib", style: "apa", title: "Literaturverzeichnis")
#pagebreak()

#include "sections/affidavit.typ"
