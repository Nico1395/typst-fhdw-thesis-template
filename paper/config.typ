// variables
#let thesis = (
  type: "Studienarbeit",
  title: "Konzeption und prototypische Realisierung einer
Bachelorthesis mit Typst",
  author: "Markus Rühl",
  student_no: 123456,
  adress: "Musterstraße 1\n33100 Paderborn",
  company: "Rühl's Bestes GmbH & Co. KG",
  course: "Studiengang",
  specialization: "Spezializsierungsbereich",
  date: datetime.today().display("[day].[month].[year]"),
  location: "Paderborn",
  lecturer: "Prof. Dr. Weiß-Alles Besser",
  final: false, // bei finaler version auf 'true' stellen um den roten hinweis im seitenkopf zu entfernen
)

// general settings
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

          if (thesis.final == false) {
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
  set par(justify: true, leading: 0.5em)
  set heading(numbering: "1.1")
  set footnote(numbering: "1")
  set cite(style: "chicago-shortened-notes")

  show heading.where(level: 1): it => {
    set block(above: 2em, below: 1em)
    set text(size: 16pt, weight: "bold")
    it
  }

  show heading.where(level: 2): it => {
    set block(above: 1.8em, below: 1em)
    set text(size: 14pt, weight: "bold")
    it
  }

  show heading.where(level: 3): it => {
    set block(above: 1.8em, below: 1em)
    set text(size: 12pt, weight: "bold")
    it
  }

  body
}

// cover page
#let cover() = {
  set page(numbering: none, margin: (left: 2cm, right: 2cm, top: 2.5cm, bottom: 2.5cm), header: none)
  // für die alte LaTeX-font kann 'font: "New Computer Modern"' eingefügt werden
  set text(size: 13pt, lang: "de")
  set par(justify: false, leading: 0.8em)

  align(center)[
    #image("assets/fhdw.jpg", width: 20%)
    #v(0.7cm)

    #text(weight: 700, size: 22pt)[#thesis.type]
    #v(0.5cm)

    #text(weight: 500, size: 18pt)[#thesis.title]
    #v(1.5cm)

    #text(weight: "bold")[Prüfer(in):]
    #v(0cm)
    #thesis.lecturer
    #v(1.5cm)

    #text(weight: "bold")[Verfasser(in):]
    #v(0cm)
    #thesis.author #linebreak()
    #thesis.student_no
    #v(0.3cm)
    #thesis.adress
    #v(0.7cm)
    #thesis.course #linebreak()
    #thesis.specialization
    #v(1.5cm)

    #text(weight: "bold")[Eingereicht am:]
    #v(0cm)
    #if (thesis.final) {
      thesis.date
    } else {
      text(red)[#thesis.date (in Bearbeitung)]
    }
  ]
}

// facade for adding a section on a new page
#let includeSection(path) = {
  include path
  pagebreak()
}