// =============================================================================
// Lernzettel – Einstiegspunkt
// =============================================================================
// Kompilieren:  typst compile main.typ lernzettel.pdf
// Live-Vorschau: typst watch main.typ lernzettel.pdf
//
// Hier wird nur konfiguriert und eingebunden. Die Bausteine liegen unter
// Template/, die Farben unter Config/Styles.typ, die Kapitel unter Content/.

#import "Template/Lernzettel.typ": *
#import "Config/Author.typ": author, date
#import "Config/Topic.typ": description, subject, subtitel, titel

#show: lernzettel.with(
  // --- Deckblatt ---------------------------------------------------------------
  titel: titel,
  subtitel: subtitel,
  subject: subject,
  description: description,
  autor: author,
  datum: date,

  // --- Seitenlayout (frei einstellbar) ------------------------------------------
  papier: "a4", // "a4", "a5", "us-letter", ...
  raender: (top: 2cm, bottom: 2cm, left: 2cm, right: 2cm),
  schriftgroesse: 11pt,
  spalten: 1, // 2 = zweispaltiger Fließtext
  blocksatz: false,

  // --- Struktur ------------------------------------------------------------------
  // Jedes Verzeichnis lässt sich einzeln abschalten; Abbildungs- und
  // Tabellenverzeichnis erscheinen ohnehin nur, wenn es etwas zu listen gibt.
  deckblatt: true,
  inhaltsverzeichnis-anzeigen: true,

  // --- Zitieren --------------------------------------------------------------------
  zitierweise: "chicago", // "chicago" = Fußnoten, "harvard"/"apa" = im Text

  // --- Abkürzungen ------------------------------------------------------------------
  // Im Text mit #abk("KI") verwenden. Die erste Verwendung schreibt die Langform
  // aus; das Abkürzungsverzeichnis listet nur, was auch benutzt wurde.
  abkuerzungen: (
    "KLR": "Kosten- und Leistungsrechnung",
    "BAB": "Betriebsabrechnungsbogen",
    "MEK": "Materialeinzelkosten",
    "MGK": "Materialgemeinkosten",
    "FEK": "Fertigungseinzelkosten",
    "FGK": "Fertigungsgemeinkosten",
    "HK": "Herstellkosten",
    "VwGK": "Verwaltungsgemeinkosten",
    "VtGK": "Vertriebsgemeinkosten",
    "SK": "Selbstkosten",
    "BVP": "Barverkaufspreis",
    "ZVP": "Zielverkaufspreis",
    "LVP": "Listenverkaufspreis",
    "DB": "Deckungsbeitrag",
    "BEP": "Break-even-Point",
    "SV": "Sozialversicherung",
    "AG": "Arbeitgeber",
    "FAZ": "Frühester Anfangszeitpunkt",
    "FEZ": "Frühester Endzeitpunkt",
    "SAZ": "Spätester Anfangszeitpunkt",
    "SEZ": "Spätester Endzeitpunkt",
    "GP": "Gesamtpuffer",
    "FP": "Freier Puffer",
  ),
)

// --- Kapitel ---------------------------------------------------------------------------
#include "Content/00-ueberblick.typ"
#include "Content/01-personalkostensatz.typ"
#include "Content/02-bab.typ"
#include "Content/03-kalkulation.typ"
#include "Content/04-deckungsbeitrag.typ"
#include "Content/05-ablauforganisation.typ"
#include "Content/06-gantt-netzplan.typ"

// --- Literaturverzeichnis ---------------------------------------------------------------
// Erst einschalten, wenn in Bibliography/literatur.bib Quellen stehen:
// #literaturverzeichnis(datei: "/Bibliography/literatur.bib")
