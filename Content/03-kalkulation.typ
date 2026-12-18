#import "../Template/Lernzettel.typ": *

= Kalkulation <sec-kalkulation>

== Zuschlagskalkulation: Selbstkosten

Die Zuschlagskalkulation rechnet die #abk("SK") eines Produkts aus seinen Einzelkosten und den Zuschlagssätzen aus dem BAB (@sec-bab).

#tabelle(
  stdtable(
    columns: (auto, 1fr, auto),
    header: ([], [Position], [Beispiel Drucker (€)]),
    [], [#abk("MEK")], [120,00],
    [\+], [#abk("MGK") (15 % der MEK)], [18,00],
    [\=], [*Materialkosten*], [*138,00*],
    [], [#abk("FEK") (Fertigungslöhne)], [50,00],
    [\+], [#abk("FGK") (80 % der FEK)], [40,00],
    [\=], [*Fertigungskosten*], [*90,00*],
    [\=], [*#abk("HK")* (Material- + Fertigungskosten)], [*228,00*],
    [\+], [#abk("VwGK") (8 % der HK)], [18,24],
    [\+], [#abk("VtGK") (4,5 % der HK)], [10,26],
    [\=], [*Selbstkosten*], [*256,50*],
  ),
  titel: [Schema der Zuschlagskalkulation],
)

== Verkaufskalkulation

Von den Selbstkosten geht es weiter zum Angebotspreis. Das Schema musst du in *beide Richtungen* rechnen können.

#tabelle(
  stdtable(
    columns: (auto, 1fr, auto, auto),
    header: ([], [Position], [Rechnung], [Basis = 100 %]),
    [], [Selbstkosten], [], [],
    [\+], [Gewinn], [*vom* Hundert], [SK],
    [\=], [*#abk("BVP")*], [], [],
    [\+], [Kundenskonto], [*im* Hundert], [ZVP],
    [\+], [Vertreterprovision], [*im* Hundert], [ZVP],
    [\=], [*#abk("ZVP")*], [], [],
    [\+], [Kundenrabatt], [*im* Hundert], [LVP],
    [\=], [*#abk("LVP")* (Angebotspreis)], [], [],
  ),
  titel: [Schema der Verkaufskalkulation],
)

#merksatz(title: [Vom Hundert und im Hundert])[
  *Vom Hundert:* Der Ausgangswert ist 100 %. Gewinn 20 % auf 256,50 € → $256","50 dot 0","20 = 51","30$. \
  *Im Hundert:* Der *gesuchte, höhere* Wert ist 100 %. Skonto 2 % + Provision 8 % → der BVP ist 90 % des ZVP: $"ZVP" = "BVP" / "0,90"$. \
  Grund: Skonto und Rabatt zieht der Kunde später *vom höheren Preis* ab.
]

=== Vorwärtskalkulation (von oben nach unten)

#beispiel(title: [Drucker: Gewinn 20 %, Skonto 2 %, Provision 8 %, Rabatt 10 %])[
  #stdtable(
    columns: (auto, 1fr, auto),
    header: ([], [Position], [€]),
    [], [Selbstkosten], [256,50],
    [\+], [Gewinn 20 % (vom Hundert)], [51,30],
    [\=], [Barverkaufspreis (= 90 %)], [307,80],
    [\+], [Skonto 2 % + Provision 8 % (im Hundert)], [34,20],
    [\=], [Zielverkaufspreis (= 100 %; 307,80 / 0,90)], [342,00],
    [\+], [Rabatt 10 % (im Hundert; 342 / 0,90 − 342)], [38,00],
    [\=], [*Listenverkaufspreis*], [*380,00*],
  )
]

=== Rückwärtskalkulation (vom Marktpreis nach oben)

Der Markt gibt den Preis vor. Gesucht ist, wie hoch die Selbstkosten (oder sogar die Einzelkosten) *höchstens* sein dürfen. Jetzt rechnet man alles, was vorher „im Hundert“ war, *vom Hundert* ab, und den Gewinn *auf Hundert* heraus.

#beispiel(title: [Konkurrenz verkauft für 360 €])[
  #stdtable(
    columns: (auto, 1fr, auto),
    header: ([], [Position], [€]),
    [], [Listenverkaufspreis], [360,00],
    [−], [Rabatt 10 % von 360], [36,00],
    [\=], [Zielverkaufspreis], [324,00],
    [−], [Skonto + Provision 10 % von 324], [32,40],
    [\=], [Barverkaufspreis (= 120 %)], [291,60],
    [−], [Gewinn (291,60 / 1,20 · 0,20)], [48,60],
    [\=], [*maximale Selbstkosten*], [*243,00*],
  )
  Die tatsächlichen SK von 256,50 € liegen 13,50 € darüber: Der Betrieb muss Kosten senken oder auf Gewinn verzichten.
]

=== Differenzkalkulation (Gewinn bei festem Preis)

Preis *und* Selbstkosten stehen fest; gesucht ist der Gewinn. Von oben vorwärts bis zum BVP, von unten rückwärts bis zum BVP, die Differenz ist der Gewinn.

#beispiel(title: [LVP 360 €, SK 256,50 €])[
  Rückwärts von 360 € bis zum BVP: 291,60 € (wie oben). \
  Gewinn = 291,60 − 256,50 = *35,10 €* $arrow.r$ $"35,10" / "256,50" approx 13","7 %$ der Selbstkosten.
]

== Divisionskalkulation

Für Betriebe mit *einem* Produkt (oder sehr ähnlichen Sorten) braucht man keinen BAB: Man teilt einfach die Kosten durch die Menge.

#stdtable(
  columns: (auto, 1fr),
  header: ([Verfahren], [Formel]),
  [Einstufig], [$"Stückkosten" = "Gesamtkosten" / "Menge"$ (Produktion = Absatz)],
  [Mehrstufig], [$"Stückkosten" = "HK" / "Produktionsmenge" + "VwVtK" / "Absatzmenge"$ (Lager baut sich auf oder ab)],
  [Äquivalenzziffern], [Ähnliche Sorten werden über Ziffern auf eine Einheitssorte umgerechnet.],
)

#beispiel(title: [Einstufig und mehrstufig])[
  - Einstufig: 500.000 € / 20.000 Stück = *25 €/Stück*.
  - Mehrstufig: HK 400.000 € bei 20.000 Stück Produktion, Verwaltung und Vertrieb 60.000 € bei 15.000 Stück Absatz: $400.000 / 20.000 + 60.000 / 15.000 = 20 + 4 = 24$ *€/Stück*.
]

#beispiel(title: [Äquivalenzziffern, Gesamtkosten 83.000 €])[
  #stdtable(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    header: ([Sorte], [Menge], [Ziffer], [Recheneinheiten], [Kosten je Stück], [Sortenkosten]),
    [A], [1.000], [1,0], [1.000], [20,00], [20.000],
    [B], [2.000], [1,2], [2.400], [24,00], [48.000],
    [C], [500], [1,5], [750], [30,00], [15.000],
    [*Summe*], [], [], [*4.150*], [], [*83.000*],
  )
  Kosten je Recheneinheit = 83.000 / 4.150 = *20 €*; Stückkosten = 20 € × Äquivalenzziffer.
]
