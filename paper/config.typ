#import "vars.typ": vars, configs
#import "@preview/glossarium:0.5.9": make-glossary, register-glossary, print-glossary, gls, glspl
#import "@preview/codly:2.0.0" as codly
#import "abbreviations.typ": abbreviations as abbr

#let sourceFigure(body, source: none, ..args) = {
  let gap = 0.65em
  let figure-body = if source == none {
    body
  } else {
    stack(
      spacing: gap,
      body,
      align(left)[#text(size: 11pt)[Quelle: #source]],
    )
  }
  figure(figure-body, gap: gap, ..args)
}

#let formatFigureCaption(it) = {
  set align(left)
  set text(size: 11pt)
  text(weight: "bold")[#it.supplement #it.counter.display(it.numbering)#it.separator]
  it.body
}

#let settings(body) = {
  set document(title: "Wissenschaftliche Arbeit", author: "")
  set page(
    paper: "a4",
    margin: (left: 4cm, right: 2cm, top: 3.2cm, bottom: 2.5cm),
    number-align: right,
    header-ascent: 0.7cm, // 3.5cm - 1cm = 2.5cm wie laut formatvorlage gewünscht
    header: context {
      let page-no = here().page()
      let selector-chapter = heading.where(level: 1)
      let on-page = query(selector-chapter).filter(
        h => h.location().page() == page-no
      )
      let before = query(selector-chapter.before(here()))
      let chapter = if on-page.len() > 0 {
        on-page.first()
      } else if before.len() > 0 {
        before.last()
      } else {
        none
      }

      stack(
        spacing: 5pt,
        grid(
          columns: (1fr, auto),
          align: (left, right),

          if (configs.final == false) {
            text(red, size: 11pt, [Stand: #datetime.today().display("[day].[month].[year]") (in Bearbeitung)])
          },

          if chapter != none {
            text(size: 11pt, chapter.body)
          }
        ),
        line(length: 100%, stroke: 0.6pt),
      )
    },
  )

  // für die alte LaTeX-font kann 'font: "New Computer Modern"' eingefügt werden
  set text(size: 12pt, lang: "de")
  set par(justify: true, leading: 0.8em, spacing: 1.8em)
  set heading(numbering: "1.1")
  set footnote(numbering: "1")
  set cite(style: "chicago-shortened-notes")

  show heading.where(level: 1): it => {
    set block(above: 2em, below: 1.4em)
    set text(size: 16pt, weight: "bold")
    it
  }

  show heading.where(level: 2): it => {
    set block(above: 1.8em, below: 1.4em)
    set text(size: 14pt, weight: "bold")
    it
  }

  show heading.where(level: 3): it => {
    set block(above: 1.8em, below: 1.4em)
    set text(size: 12pt, weight: "bold")
    it
  }

  // formatierung von bildern
  show figure.where(kind: image): it => {
    set figure.caption(position: top)
    show figure.caption: it2 => {
      // set block(width: 100%)  // damit das bild zentriert wird, gleichzeitig aber die caption linksbündig sein kann
      formatFigureCaption(it2)
    }
    it
  } 

  // formatierung von tabellen
  show figure.where(kind: table): it => {
    set figure.caption(position: top)
    show figure.caption: it2 => {
      formatFigureCaption(it2)
    }
    it
  } 

  // formatierung von raws (code) mit codly
  show raw: set text(font: "JetBrains Mono", size: 9pt)
  show figure.where(kind: raw): it => {
    set figure.caption(position: top)
    show figure.caption: it2 => {
      formatFigureCaption(it2)
    }
    it
  } 
  show: codly.theme("clean")

  // glossar mit glossarium
  show: make-glossary
  register-glossary(abbr)

  body
}

// fassade für das hinzufügen von kapitel, die in einer eigenen datei liegen
#let includeSection(path) = {
  include path
  pagebreak()
}

#let cover() = {
  set page(numbering: none, margin: (left: 2cm, right: 2cm, top: 2.5cm, bottom: 2.5cm), header: none)
  set text(size: 13pt, lang: "de")
  set par(justify: false, leading: 0.8em)

  align(center)[
    #image("assets/fhdw.jpg", width: 20%)
    #v(0.7cm)

    #text(weight: 700, size: 22pt)[#vars.type]
    #v(0.5cm)

    #text(weight: 500, size: 18pt)[#vars.title]
    #v(1.5cm)

    #text(weight: "bold")[Prüfer(in):] \
    #vars.lecturer
    #v(1.5cm)

    #text(weight: "bold")[Verfasser(in):] \
    #vars.author \
    #vars.student_no
    #v(0.3cm)
    #vars.adress
    #v(0.7cm)
    #vars.course \
    #vars.specialization
    #v(1.5cm)

    #text(weight: "bold")[Eingereicht am:] \
    #if (configs.final) {
      vars.date
    } else {
      text(red)[#vars.date (in Bearbeitung)]
    }
  ]

  pagebreak()
}

#let tableofcontents() = {
  heading("Inhaltsverzeichnis")

  show outline.entry.where(level: 1): it => {
    set block(spacing: 1em, above: 1.4em)
    set text(weight: "bold")
    it
  }

  show outline.entry.where(
    level: 2,
  ): set block(spacing: 0.8em)

  show outline.entry.where(
    level: 3,
  ): set block(spacing: 0.8em)

  outline(title: none, depth: 3, indent: 1.8em)
  pagebreak()
}

#let abbreviations() = {
  heading("Abkürzungsverzeichnis")
  print-glossary(
    abbr,
    deduplicate-back-references: true
  )

  pagebreak()
}

#let illustrations() = {
  heading("Abbildungsverzeichnis")
  outline(target: figure.where(kind: image), title: none)
  pagebreak()
}

#let tables() = {
  heading("Tabellenverzeichnis")
  outline(target: figure.where(kind: table), title: none)
  pagebreak()
}

#let listings() = {
  heading("Listingverzeichnis")
  outline(target: figure.where(kind: raw), title: none)
  pagebreak()
}

#let references() = {
  bibliography("references.bib", style: "apa", title: "Quellenverzeichnis")
  pagebreak()
}
