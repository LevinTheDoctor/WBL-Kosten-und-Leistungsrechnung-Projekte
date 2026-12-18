#import "../Template/Lernzettel.typ": *

= Ablauforganisation <sec-ablauf>

Die Ablauforganisation ordnet Arbeitsabläufe nach *Raum, Zeit, Sachmitteln und Personen*. Die Aufbauorganisation legt fest, *wer* zuständig ist; die Ablauforganisation, *wie und wann* gearbeitet wird.

== Ziele

#konzeptkarte(title: [Hauptziel: Wirtschaftlichkeit])[
  Unterziele:
  - hohe Kapazitätsauslastung
  - weniger Leer- und Wartezeiten
  - kurze Durchlaufzeiten und Termintreue
  - weniger Komplexität, klare Zuständigkeiten
]

== Vorgehen bei einer Reorganisation

#process(
  [*Warum?* Anlass und Ziel klären (z. B. Beschwerden über lange Lieferzeiten).],
  [*Ist-Aufnahme:* erfassen, wie der Ablauf heute wirklich läuft.],
  [*Ist-Analyse:* Schwachstellen finden (Doppelarbeit, Wartezeiten, Medienbrüche).],
  [*Soll-Konzept:* den verbesserten Ablauf entwerfen.],
  [*Realisierung* und anschließend *Kontrolle*, ob die Ziele erreicht wurden.],
)

== Methoden der Ist-Aufnahme

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr),
    header: ([Methode], [Vorteil], [Nachteil]),
    [Interview], [Man kann nachfragen und Hintergründe klären], [Zeitaufwendig, Antworten evtl. geschönt],
    [Fragebogen], [Schnell, viele Personen, gut vergleichbar], [Keine Rückfragen, oft geringer Rücklauf],
    [Beobachtung], [Zeigt den echten Ablauf], [Zeitaufwendig, Beobachtete verhalten sich anders],
    [Selbstaufschreibung], [Wenig Aufwand für Vorgesetzte], [Ungenau, manipulierbar],
    [Dokumentenanalyse], [Schnell, stört niemanden], [Unterlagen oft veraltet oder unvollständig],
  ),
  titel: [Methoden der Ist-Aufnahme],
)

#infobox(title: [So kommt es in der Klausur])[
  Eine Situation wird beschrieben, du wählst die passende Methode und begründest sie (Buch S. 136). Faustregeln:
  - *viele Personen*, vergleichbare Antworten → Fragebogen
  - *komplexer Ablauf*, Hintergründe wichtig → Interview
  - *tatsächlicher Ablauf* oder Zeiten messen → Beobachtung
  - *vorhandene Unterlagen* (Organigramm, Formulare) → Dokumentenanalyse
  - Tätigkeiten über *längere Zeit* erfassen → Selbstaufschreibung
]

== Darstellungstechniken: welches Diagramm wofür?

#tabelle(
  stdtable(
    columns: (auto, 1fr, 1fr),
    header: ([Darstellung], [Zeigt], [Typisches Beispiel]),
    [Arbeitsablaufkarte], [Einzelne Arbeitsschritte mit Bearbeitung, Transport, Prüfung, Liegezeit und Wegen], [Ablauf einer Bestellung im Lager],
    [Flussdiagramm (PAP)], [Logische Reihenfolge mit *Verzweigungen* (ja/nein)], [Prüfung eines Kreditantrags],
    [Balken-/Gantt-Diagramm], [*Zeitlicher* Ablauf und Dauer von Vorgängen], [Urlaubsplan, Projektplan, Maschinenbelegung],
    [Netzplan], [*Abhängigkeiten*, Puffer und kritischer Weg], [Umzug, Bau eines Schulungsraums],
  ),
  titel: [Darstellungstechniken im Vergleich],
)

#merksatz[
  *Entscheidungen* im Ablauf → Flussdiagramm. *Zeit* auf einen Blick → Gantt. *Abhängigkeiten und Puffer* rechnen → Netzplan.
]
