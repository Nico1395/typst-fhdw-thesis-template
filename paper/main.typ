#import "config.typ": settings, cover

#show: doc => settings(doc)

#cover()
#pagebreak()

#set page(numbering: "i", number-align: center)
#counter(page).update(1)
#include "sections/inhaltsverzeichnis.typ"
#pagebreak()
#include "sections/abbildungsverzeichnis.typ"
#pagebreak()
#include "sections/tabellenverzeichnis.typ"
#pagebreak()
#include "sections/abkuerzungsverzeichnis.typ"
#pagebreak()

#set page(numbering: "1", number-align: center)
#counter(page).update(1)
#include "sections/textteil.typ"
#pagebreak()
#include "sections/anhang.typ"
#pagebreak()
#include "sections/quellenverzeichnis.typ"
#pagebreak()
#include "sections/ehrenwoertliche-erklaerung.typ"
