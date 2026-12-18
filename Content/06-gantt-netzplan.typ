#import "../Template/Lernzettel.typ": *

= Gantt-Diagramm und Netzplan <sec-gantt-netzplan>

Beide Techniken planen Projekte zeitlich. Alle Beispiele in diesem Kapitel nutzen dieselbe Vorgangsliste, damit du siehst, wie Netzplan und Gantt-Diagramm zusammenhängen.

#tabelle(
  stdtable(
    columns: (auto, 1fr, auto, auto),
    header: ([Nr.], [Vorgang], [Dauer (Tage)], [Vorgänger]),
    [A], [Anforderungen aufnehmen], [3], [–],
    [B], [Hardware bestellen], [2], [A],
    [C], [Raum umbauen], [4], [A],
    [D], [Hardware prüfen], [1], [B],
    [E], [Arbeitsplätze einrichten], [3], [C, D],
    [F], [Abnahme], [1], [E],
  ),
  titel: [Vorgangsliste: Einrichtung eines Schulungsraums],
) <tab-vorgaenge>

// --- Daten für Netzplan und Gantt (Ergebnis der Rechnung unten) ---------------
#let vorgaenge = (
  (nr: "A", name: "Anforderungen", d: 3, faz: 0, fez: 3, saz: 0, sez: 3, gp: 0, fp: 0),
  (nr: "B", name: "HW bestellen", d: 2, faz: 3, fez: 5, saz: 4, sez: 6, gp: 1, fp: 0),
  (nr: "C", name: "Raum umbauen", d: 4, faz: 3, fez: 7, saz: 3, sez: 7, gp: 0, fp: 0),
  (nr: "D", name: "HW prüfen", d: 1, faz: 5, fez: 6, saz: 6, sez: 7, gp: 1, fp: 1),
  (nr: "E", name: "Einrichten", d: 3, faz: 7, fez: 10, saz: 7, sez: 10, gp: 0, fp: 0),
  (nr: "F", name: "Abnahme", d: 1, faz: 10, fez: 11, saz: 10, sez: 11, gp: 0, fp: 0),
)
#let kritisch = rgb("#C0392B")

== Netzplan

=== Aufbau eines Vorgangsknotens

#let knoten(v, beispiel: false) = {
  let rand = if beispiel or v.gp != 0 { 0.8pt + primary } else { 1.6pt + kritisch }
  box(
    width: 2.9cm,
    table(
      columns: (1fr, 1fr, 1fr, 1fr),
      stroke: rand,
      inset: 3pt,
      align: center + horizon,
      fill: (x, y) => if y == 1 { primary.lighten(90%) },
      text(size: 8pt, str(v.faz)), table.cell(colspan: 2, text(size: 8pt, str(v.d))), text(size: 8pt, str(v.fez)),
      table.cell(colspan: 4, text(size: 8.5pt, weight: "bold")[#v.nr #h(3pt) #text(weight: "regular", v.name)]),
      text(size: 8pt, str(v.saz)), text(size: 8pt, str(v.gp)), text(size: 8pt, str(v.fp)), text(size: 8pt, str(v.sez)),
    ),
  )
}

#zweispaltig(
  align(center, knoten(
    (nr: "Nr.", name: "Vorgang", d: "Dauer", faz: "FAZ", fez: "FEZ", saz: "SAZ", sez: "SEZ", gp: "GP", fp: "FP"),
    beispiel: true,
  )),
  [
    - oben: #abk("FAZ"), Dauer, #abk("FEZ")
    - Mitte: Nummer und Bezeichnung
    - unten: #abk("SAZ"), #abk("GP"), #abk("FP"), #abk("SEZ")
  ],
)

=== Rechenregeln

#merksatz(title: [Vorwärtsrechnung (FAZ, FEZ), von links nach rechts])[
  - Startvorgang: FAZ = 0
  - FAZ = *größter* FEZ aller Vorgänger
  - FEZ = FAZ + Dauer
  - FEZ des letzten Vorgangs = Projektdauer
]

#merksatz(title: [Rückwärtsrechnung (SAZ, SEZ), von rechts nach links])[
  - Endvorgang: SEZ = FEZ (= Projektdauer)
  - SEZ = *kleinster* SAZ aller Nachfolger
  - SAZ = SEZ − Dauer
]

#merksatz(title: [Puffer und kritischer Weg])[
  - *Gesamtpuffer* GP = SAZ − FAZ (= SEZ − FEZ): so weit darf sich der Vorgang verschieben, ohne dass sich das *Projektende* verschiebt.
  - *Freier Puffer* FP = kleinster FAZ der Nachfolger − FEZ: so weit darf er sich verschieben, ohne dass sich der *nächste Vorgang* verschiebt.
  - *Kritischer Weg*: alle Vorgänge mit GP = 0. Jede Verzögerung dort verlängert das ganze Projekt.
]

=== Rechenbeispiel

#let netzplan = {
  let w = 2.9cm
  let h = 1.75cm
  let pos = (
    A: (0cm, 1.35cm),
    B: (3.5cm, 0cm),
    D: (7cm, 0cm),
    C: (5.25cm, 2.7cm),
    E: (10.5cm, 1.35cm),
    F: (14cm, 1.35cm),
  )
  let kanten = (("A", "B"), ("A", "C"), ("B", "D"), ("C", "E"), ("D", "E"), ("E", "F"))
  let pfeil(von, nach, farbe) = {
    let (x1, y1) = pos.at(von)
    let (x2, y2) = pos.at(nach)
    let s = (x1 + w, y1 + h / 2)
    let e = (x2, y2 + h / 2)
    place(line(start: s, end: e, stroke: 1pt + farbe))
    // Pfeilspitze
    let dx = (e.at(0) - s.at(0)) / 1cm
    let dy = (e.at(1) - s.at(1)) / 1cm
    let l = calc.sqrt(dx * dx + dy * dy)
    let (ux, uy) = (dx / l, dy / l)
    let g = 0.22
    let b = 0.09
    place(polygon(
      fill: farbe,
      e,
      (e.at(0) - (ux * g - uy * b) * 1cm, e.at(1) - (uy * g + ux * b) * 1cm),
      (e.at(0) - (ux * g + uy * b) * 1cm, e.at(1) - (uy * g - ux * b) * 1cm),
    ))
  }
  let gp-von(nr) = vorgaenge.find(v => v.nr == nr).gp
  block(width: 100%, height: 4.6cm, {
    for (von, nach) in kanten {
      let farbe = if gp-von(von) == 0 and gp-von(nach) == 0 { kritisch } else { primary.lighten(30%) }
      pfeil(von, nach, farbe)
    }
    for v in vorgaenge {
      let (x, y) = pos.at(v.nr)
      place(dx: x, dy: y, knoten(v))
    }
  })
}

#abbildung(
  netzplan,
  titel: [Netzplan zur Vorgangsliste, kritischer Weg rot],
) <abb-netzplan>

#beispiel(title: [So entsteht @abb-netzplan])[
  *Vorwärts:* A 0–3. B und C starten bei 3: B 3–5, C 3–7. D 5–6. E wartet auf C *und* D: FAZ = max(7; 6) = 7, also 7–10. F 10–11. *Projektdauer 11 Tage.*

  *Rückwärts:* F: SEZ 11, SAZ 10. E: SEZ 10, SAZ 7. C: SEZ 7, SAZ 3. D: SEZ 7, SAZ 6. B: SEZ = SAZ von D = 6, SAZ 4. A: SEZ = min(SAZ B 4; SAZ C 3) = 3, SAZ 0.

  *Puffer:* B hat GP 1, aber FP 0: Verspätet sich B um einen Tag, rutscht D mit, das Projektende aber nicht. D hat GP 1 und FP 1.

  *Kritischer Weg:* A → C → E → F (GP = 0).
]

#warnbox(title: [Typische Fehler])[
  - Vorwärts den *kleinsten* statt den größten FEZ der Vorgänger nehmen.
  - Rückwärts den *größten* statt den kleinsten SAZ der Nachfolger nehmen.
  - GP und FP verwechseln: GP schaut aufs Projektende, FP nur auf den direkten Nachfolger.
]

== Balken- bzw. Gantt-Diagramm

Jeder Vorgang ist ein Balken auf einer Zeitachse. Die Länge zeigt die Dauer, die Lage den Zeitraum. So zeichnest du es aus einer Vorgangsliste:

#process(
  [Zeitachse mit so vielen Einheiten wie die Projektdauer anlegen.],
  [Vorgänge ohne Vorgänger bei 0 starten.],
  [Jeden weiteren Vorgang beginnen, wenn *alle* Vorgänger fertig sind (das ist der FAZ).],
  [Puffer als hellen Balken hinter den Vorgang zeichnen, Meilensteine als Raute.],
)

#let gantt = {
  let tage = 11
  let zellen = ()
  for v in vorgaenge {
    zellen.push(table.cell(align: left)[*#v.nr* #v.name])
    for t in range(tage) {
      let farbe = if t >= v.faz and t < v.fez {
        if v.gp == 0 { kritisch } else { accent }
      } else if t >= v.fez and t < v.fez + v.gp {
        accent.lighten(75%)
      } else { none }
      zellen.push(table.cell(fill: farbe)[])
    }
  }
  table(
    columns: (3.4cm,) + (1fr,) * tage,
    stroke: (x, y) => (
      left: if x > 0 { 0.4pt + luma(200) },
      bottom: 0.4pt + luma(200),
    ),
    inset: (x: 3pt, y: 5pt),
    align: center + horizon,
    table.header([*Vorgang*], ..range(1, tage + 1).map(t => text(size: 8pt)[#t])),
    ..zellen,
  )
}

#abbildung(
  gantt,
  titel: [Gantt-Diagramm zur Vorgangsliste (Tage 1–11)],
) <abb-gantt>

#text(size: 0.85em)[Rot: kritischer Vorgang · Orange: Vorgang mit Puffer · hell: Gesamtpuffer]

#procon(
  pro: (
    [Übersichtlich und leicht lesbar],
    [Dauer und Zeitraum sofort erkennbar],
    [Gut für Soll-Ist-Vergleich (Ist-Balken unter den Soll-Balken)],
  ),
  con: (
    [Abhängigkeiten schlecht erkennbar],
    [Puffer und kritischer Weg nicht direkt ablesbar],
    [Bei vielen Vorgängen schnell unübersichtlich],
  ),
)

=== Weitere Aufgabentypen

#konzeptkarte(title: [Was in der Klausur noch kommen kann])[
  - *Soll-Ist-Vergleich:* unter jeden Soll-Balken den Ist-Balken zeichnen und ablesen, welcher Vorgang sich verzögert und ob das Projektende betroffen ist (nur, wenn die Verzögerung größer als der Gesamtpuffer ist).
  - *Maschinenbelegungsplan:* Je Maschine eine Zeile; Aufträge so einplanen, dass keine Maschine zur selben Zeit doppelt belegt ist und die Reihenfolge der Arbeitsgänge eingehalten wird.
  - *Urlaubsplan:* je Mitarbeiter eine Zeile, Überschneidungen und Mindestbesetzung prüfen.
]

#aufgabe(title: [Verzögerung beurteilen])[
  Vorgang D aus @tab-vorgaenge dauert 3 statt 1 Tag. Verschiebt sich das Projektende?

  _Lösung:_ D hat GP = 1. Zwei Tage mehr übersteigen den Puffer um 1 Tag: D endet an Tag 8, E beginnt erst an Tag 8 und endet an Tag 11, F endet an Tag 12. Das Projekt dauert *12 statt 11 Tage*. Der kritische Weg ist jetzt A → B → D → E → F (3 + 2 + 3 + 3 + 1 = 12); C hat dafür einen Tag Puffer.
]
