# Anleitung zur Verwendung des Templates
- **Typst Version:** 0.15.1
- **Datum:** 10.10.2026

Folgendes ist eine Kurzanleitung um die Studienarbeit bearbeiten zu können.

## Voraussetzungen
- Kein (!) Compiler wie bei LaTex, usw.
- Typst-Editor, wie z.B.:
  - _Visual Studio Code_ (oder eine Alternative) mit der Extension [_Tinymist Typst_](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)
  - [_Typesetter_](https://codeberg.org/haydn/typesetter) für Gnome
  - [_Typst Web_](https://typst.app/)

## Aufbau
- `main.typ`: Hautpseite in welcher Seiten hinzugefügt werden
- `config.typ`: Konfiguration in welcher der Stil und Verzeichnisse eingerichtet sind
- `vars.typ`: Nutzer-individuelle Variablen
- `references.bib`: Quellen im BibTeX-Format
- `abbreviations.typ`: Sammlung von Abkürzungen, welche im Text verwendet werden
- `/frontmatter/*`: Alle dedizierten Seiten vor den Inhalten
- `/section/*`: Alle dedizierten Seiten des Inhalts der Arbeit
- `/backmatter/*`: Alle dedizierten Seiten nach den Inhalten

## Was muss bei der Verwendung individualisiert werden?
Wer das LaTeX-Template kennt, wird sich hier zurecht finden. Effektiverweise muss hier etwas sehr ähnliches gemacht werden.

- Die Variablen in `vars.typ` müssen vollständig auf den Author angepassst werden.
- Gender-Hinweis in `vars.typ` mit `configs.usegendernotice: false` ausschalten falls gegendert werden soll
- Sperrvermerk in `vars.typ` mit `configs.usecompany: true` einschaltenm falls die Arbeit für ein Partnerunternehmen angefertigt wird
- Unterschrift in `/backmatter/affidavit.typ` einfügen
- Solange wie `configs.final: false` ist, wird im Seitenkopf und auf dem Cover ein rotes Änderungsdatum angezeigt. Wenn `configs.final: true` ist, ist das nicht mehr so und die Arbeit ist theoretisch abgabebereit.

## Verwendung
Für Details wird auf die offizielle Dokumentation von Typst, das Forum von Typst sowie Google verwiesen. Das Template bietet jedoch bereits einige der Basics, sodass dieses vielleicht auch erstmal erkundet werden kann.

### Überschriften und Text
Text wird einfach in eine beliebige `.typ` an die richtige Stelle geschrieben. Überschriften werden primär wie bei Markdown mit einem Symbol geschrieben. Anstatt einem `#` wird jedoch ein `=` verwendet:

```
= Überschrift 1
== Überschrift 2
=== Überschrift 3
...
```

### Labels und Querverweise
Elementen eines Dokuments können Labels angehangen werden. Bei einer Überschrift sieht das beispielsweise so aus: `= Einleitung <sec:introduction>`. Auf diese kann im Text mit `@name-des-labels` beliebig verwiesen werden.

### Quellen
Quellen werden wie bei LaTeX auch in der `references.bib` abgelegt. Diese Quellen werden automatisch eingelesen. Der Zitatstil `author-year.csl` formatiert Verweise als Autor-Jahr, zum Beispiel `Meier (2010)`.

In der Regel wird eine Quelle mit `#citeSource(<name-der-quelle>)` als Fußnote zitiert. Eine Seitenangabe lässt sich mit `pages: "42"` ergänzen: `#citeSource(<name-der-quelle>, pages: "42")`. Mit `inline: true` wird das Zitat direkt im Text angezeigt: `#citeSource(<name-der-quelle>, pages: "42", inline: true)`.

### Abkürzungen
Abkürzungen werden in die `/abbreviations.typ` eingepflegt. Dort ist bereits ein Beispiel einprogrammiert. Das Muster sollte selbsterklärend sein. Abkürzungen lassen sich mit `@key-der-abkürzung` oder `#gls("key-der-abkürzung")` verwenden.

### Einfügen von Seiten
Seiten sollten an der richtigen Stelle

### Einfügen von Bildern

Mit `sourceFigure(...)` kann eine Figure um eine Quellenangabe unterhalb des Inhalts ergänzt werden. Dafür am Anfang der jeweiligen Kapiteldatei den Wrapper importieren:

```
#import "../config.typ": sourceFigure
```

Die optionale Quellenangabe wird über `source:` gesetzt. Beispiele finden sich in `sections/fundamentals.typ`; `figure(...)` bleibt die eingebaute Typst-Funktion.

### Erstellen von Tabellen

### Erstellen von Codeblöcken
