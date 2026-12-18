#import "../Template/Lernzettel.typ": *

= Personalkostensatz <sec-personalkostensatz>

Ein IT-Betrieb muss wissen, was eine Arbeitsstunde eines Mitarbeiters wirklich kostet, damit er sie dem Kunden richtig in Rechnung stellt. Das Bruttogehalt allein reicht dafür nicht: Der #abk("AG") zahlt Sozialabgaben und Umlagen obendrauf, dazu kommen Gemeinkosten, und nicht jede bezahlte Stunde ist eine verkaufbare Stunde.

== Zwei Blickwinkel auf dasselbe Gehalt

#zweispaltig(
  konzeptkarte(title: [Arbeitnehmersicht])[
    Bruttogehalt (+ vermögenswirksame Leistungen) \
    − Lohnsteuer, Solidaritätszuschlag, Kirchensteuer \
    − AN-Anteile #abk("SV"): KV, PV, RV, AV \
    \= *Nettogehalt* \
    − VL-Sparrate \
    \= *Überweisungsbetrag*
  ],
  konzeptkarte(title: [Arbeitgebersicht])[
    Bruttogehalt \
    \+ AG-Anteile SV: KV, PV, RV, AV \
    \+ Insolvenzgeldumlage \
    \+ Umlage U1 (Krankheit) und U2 (Mutterschaft) \
    \+ Beitrag Berufsgenossenschaft \
    \= *Personalkosten des AG*
  ],
)

#infobox(title: [Sätze nachschlagen])[
  Die genauen Prozentsätze für 2026 stehen im Arbeitsblatt _Sozialversicherungsdaten 2026_. In der Klausur werden sie normalerweise vorgegeben; wichtig ist, dass du weißt, *welche* Posten der AG trägt.
]

== Vom Gehalt zum Stundensatz

#process(
  [Personalkosten des AG pro Monat bestimmen (Brutto + AG-Anteile + Umlagen + BG).],
  [Gemeinkostenzuschlag aufschlagen (z. B. 50 % für Büro, Software, Verwaltung).],
  [Produktive Stunden pro Monat bestimmen: Arbeitstage abzüglich Urlaub, Krankheit, Schulung, interne Arbeit; z. B. 16 Tage × 7,5 h = 120 h.],
  [*Stundensatz = Gesamtkosten / produktive Stunden.*],
)

#beispiel(title: [Stundensatz (mit vereinfachten Beispielsätzen)])[
  #stdtable(
    columns: (1fr, auto),
    header: ([Posten], [€ / Monat]),
    [Bruttogehalt], [3.500,00],
    [\+ AG-Anteile SV (vereinfacht 21 %)], [735,00],
    [\+ Umlagen U1, U2, Insolvenzgeld, BG (vereinfacht 3 %)], [105,00],
    [\= Personalkosten des AG], [*4.340,00*],
    [\+ Gemeinkostenzuschlag 50 %], [2.170,00],
    [\= Gesamtkosten], [*6.510,00*],
    [÷ produktive Stunden (16 Tage × 7,5 h)], [120 h],
    [\= *Stundensatz*], [*54,25 €/h*],
  )
]

#warnbox(title: [Typischer Fehler])[
  Durch die *bezahlten* Stunden (z. B. 21 Tage × 8 h) teilen. Richtig ist die Zahl der *produktiven*, also dem Kunden berechenbaren Stunden. Sonst ist der Stundensatz zu niedrig und der Betrieb macht Verlust.
]
