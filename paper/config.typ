// Zentrale Layout- und Deckblattfunktionen.
// Schriften müssen lokal installiert sein. Alternative: FONT in settings ändern.
#let settings(body) = {
  set document(title: "Wissenschaftliche Arbeit", author: "")
  set page(
    paper: "a4",
    margin: (left: 4cm, right: 2cm, top: 2.5cm, bottom: 2.5cm),
    numbering: none,
    number-align: center,
  )
  set text(size: 12pt, lang: "de")
  set par(justify: true, leading: 0.5em)  // 0.5em zusätzliches Leading entspricht bei 12 pt ungefähr 1,5-zeiligem Satz.
  set heading(numbering: "1.1")
  set footnote(numbering: "1")
  show heading.where(level: 1): it => {
    set block(above: 1.2em, below: 0.6em)
    set text(size: 12pt, weight: "bold")
    it
  }
  show heading.where(level: 2): it => {
    set block(above: 1em, below: 0.5em)
    set text(size: 12pt, weight: "bold")
    it
  }
  show heading.where(level: 3): it => {
    set block(above: 0.8em, below: 0.4em)
    set text(size: 12pt, weight: "bold")
    it
  }
  body
}

#let cover() = {
  // Das Musterdeckblatt ist eine eigene Gestaltung; keine Seitenzahl.
  set page(numbering: none, margin: (left: 2cm, right: 2cm, top: 2.5cm, bottom: 2.5cm))
  set text(font: "Inter", size: 11pt, lang: "de")
  set par(justify: false, leading: 0.2em)
  align(center)[
    #text(weight: "bold", size: 14pt)[Fachhochschule der Wirtschaft]
    #linebreak()
    #text(weight: "bold", size: 14pt)[FHDW]
    #v(0.55cm)
    #text(weight: "bold", size: 13pt)[Standort der FHDW]
    #v(1.3cm)
    #text(weight: "bold", size: 13pt)[Studienarbeit / Praxisarbeit / Bachelorthesis / Masterthesis]
    #v(1.1cm)
    #text(size: 16pt)[Titel der Arbeit]
    #v(1.1cm)
    #text(weight: "bold")[Prüfer:]
    #v(0.35cm)
    [Name Erstprüfer / Prüfer]
    #v(1.1cm)
    #text(weight: "bold")[Verfasser:]
    #v(0.45cm)
    [Vorname Nachname] #linebreak()
    [Straße und Hausnummer] #linebreak()
    [PLZ Ort] #linebreak()
    [Matrikelnummer: Matrikelnummer]
    #v(1.1cm)
    [Studiengang: Studiengang] #linebreak()
    [Spezialisierungsbereich: Spezialisierung]
    #v(1.5cm)
    #text(weight: "bold")[Abgabetermin:] #linebreak()
    [TT.MM.JJJJ]
  ]
}
