#let vars = (
  type: "Studienarbeit",
  title: "Konzeption und prototypische Realisierung einer
Bachelorthesis mit Typst",
  author: "Markus Rühl",
  student_no: 123456,
  adress: "Musterstraße 1\n33100 Paderborn",
  company: "Rühl's Bestes GmbH & Co. KG", // has no effect when 'configs.usecompany: false'
  course: "Studiengang",
  specialization: "Spezializsierungsbereich",
  date: datetime.today().display("[day].[month].[year]"),
  location: "Paderborn",
  lecturer: "Prof. Dr. Weiß-Alles Besser",
  language: "de",
)

#let configs = (
  // set to 'false' if gender-neutral language is used; this removes the notice page
  usegendernotice: true,

  // set to 'true' if the thesis is written for a partner company
  usecompany: false,

  // set to 'true' in the final version to remove the red notice in the page header
  final: false,
)
