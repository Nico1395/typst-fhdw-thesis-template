#let vars = (
  type: "Studienarbeit",
  title: "Konzeption und prototypische Realisierung einer
Bachelorthesis mit Typst",
  author: "Markus Rühl",
  student_no: 123456,
  adress: "Musterstraße 1\n33100 Paderborn",
  company: "Rühl's Bestes GmbH & Co. KG", // hat keinen effekt wenn 'configs.usecompany: false'
  course: "Studiengang",
  specialization: "Spezializsierungsbereich",
  date: datetime.today().display("[day].[month].[year]"),
  location: "Paderborn",
  lecturer: "Prof. Dr. Weiß-Alles Besser",
  language: "de",
)

#let configs = (
  // auf 'false' stellen falls gegendert wird, dann verschwindet die hinweis-seite
  usegendernotice: true,

  // auf 'true' stellen falls die arbeit für ein partnerunternehmen gemacht wird
  usecompany: false,

  // bei finaler version auf 'true' stellen um den roten hinweis im seitenkopf zu entfernen
  final: false,
)
