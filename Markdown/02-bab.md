# Betriebsabrechnungsbogen (BAB)

Einzelkosten lassen sich einem Produkt direkt zuordnen (Fertigungsmaterial, Fertigungslöhne). Gemeinkosten nicht: Miete, Strom oder Gehälter der Verwaltung fallen für alle Produkte gemeinsam an. Der Betriebsabrechnungsbogen (BAB) verteilt diese Gemeinkosten auf die Kostenstellen und liefert die **Zuschlagssätze**, mit denen man sie später auf die Produkte aufschlägt.

## BAB I: Gemeinkosten verteilen

1. Gemeinkostenarten zeilenweise eintragen, die Kostenstellen Material, Fertigung, Verwaltung und Vertrieb als Spalten.
2. Jede Kostenart mit ihrem Schlüssel verteilen: Strom nach kWh, Miete nach m², Gehälter nach Gehaltsliste, Abschreibung direkt.
3. Spalten aufsummieren: Das sind die MGK, FGK, VwGK und VtGK.
4. Zuschlagssätze berechnen.

> **Beispiel: BAB I**
>
> 

| Kostenart | Schlüssel | Gesamt | Material | Fertigung | Verwaltung | Vertrieb |
| --- | --- | --- | --- | --- | --- | --- |
| Gehälter | Liste | 40.000 | 6.000 | 20.000 | 9.000 | 5.000 |
| Strom | 1: 6: 2: 1 | 10.000 | 1.000 | 6.000 | 2.000 | 1.000 |
| Miete | m² 200: 500: 200: 100 | 20.000 | 4.000 | 10.000 | 4.000 | 2.000 |
| Abschreibung | direkt | 15.000 | 1.000 | 12.000 | 1.000 | 1.000 |
| **Summe** |  | **85.000** | **12.000** | **48.000** | **16.000** | **9.000** |

>
> Einzelkosten: Fertigungsmaterial (FM) 80.000 €, Fertigungslöhne (FL) 60.000 €.

> **Merke: Zuschlagssätze**
>
> ``` math
> \text{ MGK-Zuschlag } = \frac{\text{ MGK }}{\text{ Fertigungsmaterial }} \cdot 100 = \frac{12.000}{80.000} = 15\%
> ```
> ``` math
> \text{ FGK-Zuschlag } = \frac{\text{ FGK }}{\text{ Fertigungslöhne }} \cdot 100 = \frac{48.000}{60.000} = 80\%
> ```
> ``` math
> \text{ Herstellkosten } = 80.000 + 12.000 + 60.000 + 48.000 = 200.000
> ```
> ``` math
> \text{ VwGK-Zuschlag } = \frac{16.000}{200.000} = 8\%\qquad\text{VtGK-Zuschlag } = \frac{9.000}{200.000} = 4,5\%
> ```

> **Achtung: Basis merken**
>
> MGK auf das **Material**, FGK auf die **Löhne**, VwGK und VtGK beide auf die **Herstellkosten**. Wer die Basis verwechselt, hat jeden folgenden Wert falsch.

## BAB II: Normalkosten und Über-/Unterdeckung

Für die Kalkulation während des Jahres nimmt man nicht die schwankenden Istzuschläge, sondern feste **Normalzuschlagssätze** (Durchschnitt der Vorjahre). Am Periodenende vergleicht man:

infobox(title: \[Kostenüberdeckung\])\[ Normalkosten **\>** Istkosten.\
Es wurde mehr verrechnet als tatsächlich anfiel. Das verbessert das Betriebsergebnis. \]

infobox(title: \[Kostenunterdeckung\])\[ Normalkosten **\<** Istkosten.\
Es wurde zu wenig verrechnet. Das verschlechtert das Betriebsergebnis. \]

> **Beispiel: BAB II mit den Werten von oben**
>
> Normalzuschläge: MGK 14 %, FGK 85 %, VwGK 8 %, VtGK 5 %.
>
> 

| Kostenstelle | Normalkosten | Istkosten | Über-/Unterdeckung |
| --- | --- | --- | --- |
| MGK (14 % von 80.000) | 11.200 | 12.000 | −800 (Unter) |
| FGK (85 % von 60.000) | 51.000 | 48.000 | +3.000 (Über) |
| = Herstellkosten | 202.200 | 200.000 |  |
| VwGK (8 % von 202.200) | 16.176 | 16.000 | +176 (Über) |
| VtGK (5 % von 202.200) | 10.110 | 9.000 | +1.110 (Über) |
| **Selbstkosten** | **228.486** | **225.000** | **+3.486 (Über)** |

>
> Umsatzerlöse 250.000 €:
>
> - Umsatzergebnis = 250.000 − 228.486 (Normal-SK) = 21.514 €
>
> - **Betriebsergebnis** = Umsatzergebnis + Überdeckung = 21.514 + 3.486 = **25.000 €**\
>   (Probe: Umsatz − Ist-SK = 250.000 − 225.000 = 25.000 € ✓)

> **Merke**
>
> **Betriebsergebnis = Umsatzergebnis + Überdeckung** bzw. **− Unterdeckung**.
