#import "../Template/Lernzettel.typ": *

= Deckungsbeitragsrechnung <sec-db>

Die Vollkostenrechnung verteilt *alle* Kosten auf die Produkte. Für kurzfristige Entscheidungen ist das irreführend, denn die Fixkosten fallen ohnehin an. Die Teilkostenrechnung fragt daher nur: Was bleibt von jedem Stück übrig, um die Fixkosten zu decken?

#merksatz(title: [Grundformeln])[
  $ "DB je Stück" = "Preis" - "variable Stückkosten" $
  $ "Gewinn" = "DB je Stück" dot "Menge" - "Fixkosten" $
  $ "Break-even-Menge" = "Fixkosten" / "DB je Stück" $
]

#beispiel(title: [Grundaufgabe])[
  Preis 80 €, variable Stückkosten 50 €, Fixkosten 60.000 €.
  - DB je Stück = 80 − 50 = *30 €*
  - #abk("BEP") = 60.000 / 30 = *2.000 Stück*
  - Bei 3.000 Stück: Gewinn = 30 · 3.000 − 60.000 = *30.000 €*
]

== Break-even-Point zeichnerisch

Zwei Geraden in ein Diagramm (x = Menge, y = €):
- *Erlösgerade* $E = p dot x$ beginnt im Ursprung.
- *Kostengerade* $K = K_f + k_v dot x$ beginnt bei den Fixkosten auf der y-Achse.
Der Schnittpunkt ist der Break-even-Point. Links davon Verlustzone, rechts Gewinnzone.

== Fixe und variable Kosten aus zwei Punkten

#beispiel(title: [Zwei Kostenpunkte])[
  Bei 1.000 Stück 110.000 € Gesamtkosten, bei 3.000 Stück 210.000 €.
  - $k_v = (210.000 - 110.000) / (3.000 - 1.000) = 100.000 / 2.000 = 50$ *€/Stück*
  - $K_f = 110.000 - 50 dot 1.000 = 60.000$ *€*
]

== Zusatzauftrag

#merksatz[
  Bei *freier Kapazität* lohnt sich ein Zusatzauftrag, wenn der Preis *über den variablen Stückkosten* liegt (DB > 0). Die Fixkosten sind schon gedeckt und ändern sich nicht.
]

#beispiel[
  Kunde bietet 60 € für 500 Stück, $k_v$ = 50 €. DB = 10 € · 500 = *+5.000 €* → annehmen, obwohl 60 € unter den Vollkosten liegen.
]

== Produktionsprogramm

#zweispaltig(
  konzeptkarte(title: [Freie Kapazität])[
    Alle Produkte mit *positivem DB* herstellen, und zwar so viel, wie sich absetzen lässt.
  ],
  konzeptkarte(title: [Engpass])[
    Rangfolge nach *relativem DB*: \
    $"rel. DB" = "DB je Stück" / "Engpasszeit je Stück"$ \
    Kapazität in dieser Reihenfolge auffüllen.
  ],
)

#beispiel(title: [Engpass von 4.000 Maschinenminuten, Fixkosten 30.000 €])[
  #stdtable(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, auto),
    header: ([Produkt], [DB/Stück], [Minuten/Stück], [rel. DB], [Rang], [max. Absatz], [Menge]),
    [A], [40 €], [4], [10 €/min], [3], [500], [350],
    [B], [30 €], [2], [15 €/min], [1], [800], [800],
    [C], [12 €], [1], [12 €/min], [2], [1.000], [1.000],
  )
  - B: 800 · 2 = 1.600 min → Rest 2.400 min
  - C: 1.000 · 1 = 1.000 min → Rest 1.400 min
  - A: 1.400 / 4 = 350 Stück
  DB gesamt = 800 · 30 + 1.000 · 12 + 350 · 40 = 24.000 + 12.000 + 14.000 = 50.000 € → *Gewinn = 50.000 − 30.000 = 20.000 €*.
]

#warnbox(title: [Klassische Falle])[
  Nach dem *absoluten* DB wäre A mit 40 € der Spitzenreiter. Im Engpass zählt aber, wie viel DB eine *Minute* bringt, und da liegt A hinten.
]
