#import "@preview/codly:2.0.0" as codly
#import "../config.typ": citeSource, sourceFigure

= Theoretische Grundlagen <sec:fundamentals>
Dieses Kapitel beschäftigt sich mit ein paar der Grundlagen von Typst, sowie dem Zitieren, Querverweise sowie Figures.

== Zitieren
Quellen werden wie durch _LaTeX_ gewohnt in eine `.bib` abgelegt. Diese ist bereits angelegt und eingebunden. Ist eine Quelle im _BibTeX_-Format eingefügt, kann sie standardmäßig als Fußnote verwendet werden: #citeSource(<Fuller2011>).

Mit der optionalen Seitenangabe wird der Verweis beispielsweise als `Meier (2010), S. 42` dargestellt: #citeSource(<Meier2010>, pages: "42"). Für ein Inline-Zitat wird `inline: true` gesetzt: #citeSource(<Maslennikov2011>, pages: "12-14", inline: true). Mehrere Verweise sind ebenso möglich: #citeSource(<Hocking2011a>, inline: true).

== Fußnoten
Muss eine Fußnote erstellt werden, so kann dies mit #footnote([Dies ist eine Fußnote mit beliebiegen Inhalten, sowie `Code`, $n$ oder anderem.]) gemacht werden.

== Formeln
Formelm werden mit einer Typst spezifischen Syntax geschrieben (#link("https://typst.app/docs/reference/syntax/#math")[klick mich]). Dabei können Formeln oder Symbole innerhalb eines Satzes, wie beispielsweise $f(x) = m dot x + b$ oder $n$, geschrieben werden. Allerdings ist es auch möglich Formelblöcke einzufügen:

$ f(x) = m dot x + b $

== Abkürzungen und Glossar
Abkürzungen werden in der `abbreviations.typ` eingepflegt. Anschließend können diese mit @ACRO verwendet werden.

== Labels und Querverweise
Querverweise verlinken in einem Text auf Kapitel, Bilder, Tabellen und andere. Damit auf eine Resource oder Kapitel verwiesen werden kann, muss ein Label definiert werden. So kann z.B. auf @sec:fundamentals oder @tab:table verwiesen werden.

== Figures
Inhalte wie Bilder, Tabellen oder Codeblöcke werden in der Regel in einer `#figure(...)` plaziert. Eine `#figure(...)` erlaubt es Titel, Nummerierung und ein Eintragen in entsprechende Verzeichnisse sowie Labels für Querverweise zu verwenden. Mit der Custom-Funktion `#sourceFigure(...)` kann optional eine Quellenangabe ergänzt werden, die unter dem Inhalt und linksbündig wie die Caption erscheint.

=== Bilder

#sourceFigure(
  image("../assets/fhdw.jpg", width: 8cm),
  caption: "Logo der FHDW",
  source: "FHDW"
) <fig:fhdw-logo>

=== Tabellen

#sourceFigure(
  table(
    columns: (1fr, auto, auto),
    inset: 10pt,
    align: horizon,
    table.header(
      [], [*Volume*], [*Parameters*],
    ),
    $ pi h (D^2 - d^2) / 4 $,
    [
      $h$: height \
      $D$: outer radius \
      $d$: inner radius
    ],
    $ sqrt(2) / 12 a^3 $,
    [$a$: edge length]
  ),
  caption: "Das ist eine Tabelle",
  source: "Eigene Darstellung",
) <tab:table>

=== Codeblöcke
Codeblöcke/Listings werden mit dem Paket `codly` geschrieben. `codly` macht es einfacher Code in einem Listing zu schreiben. Mehr dazu #link("https://typst.app/universe/package/codly/")[_hier (click)_].

#sourceFigure(
  codly.new(
    ```cs
    internal sealed class Program
    {
      public static void Main(string[] args)
      {
        Console.WriteLine("Hello world!");
      }
    }
    ```),
  caption: "Hello World in C#",
  source: "Eigener Quellcode",
) <lst:hello-world>
