# Kalkulation

## Zuschlagskalkulation: Selbstkosten

Die Zuschlagskalkulation rechnet die Selbstkosten (SK) eines Produkts aus seinen Einzelkosten und den Zuschlagssätzen aus dem BAB (\[sec-bab\]).

**Schema der Zuschlagskalkulation**

|  | Position | Beispiel Drucker (€) |
| --- | --- | --- |
|  | Materialeinzelkosten (MEK) | 120,00 |
| \+ | Materialgemeinkosten (MGK) | 18,00 |
| = | **Materialkosten** | **138,00** |
|  | Fertigungseinzelkosten (FEK) | 50,00 |
| \+ | Fertigungsgemeinkosten (FGK) | 40,00 |
| = | **Fertigungskosten** | **90,00** |
| = | **Herstellkosten (HK)** (Material- + Fertigungskosten) | **228,00** |
| \+ | Verwaltungsgemeinkosten (VwGK) | 18,24 |
| \+ | Vertriebsgemeinkosten (VtGK) | 10,26 |
| = | **Selbstkosten** | **256,50** |

## Verkaufskalkulation

Von den Selbstkosten geht es weiter zum Angebotspreis. Das Schema musst du in **beide Richtungen** rechnen können.

**Schema der Verkaufskalkulation**

|  | Position | Rechnung | Basis = 100 % |
| --- | --- | --- | --- |
|  | Selbstkosten |  |  |
| \+ | Gewinn | **vom** Hundert | SK |
| = | **Barverkaufspreis (BVP)** |  |  |
| \+ | Kundenskonto | **im** Hundert | ZVP |
| \+ | Vertreterprovision | **im** Hundert | ZVP |
| = | **Zielverkaufspreis (ZVP)** |  |  |
| \+ | Kundenrabatt | **im** Hundert | LVP |
| = | **Listenverkaufspreis (LVP)** (Angebotspreis) |  |  |

> **Merke: Vom Hundert und im Hundert**
>
> **Vom Hundert:** Der Ausgangswert ist 100 %. Gewinn 20 % auf 256,50 € → $256,50 \cdot 0,20 = 51,30$.\
> **Im Hundert:** Der **gesuchte, höhere** Wert ist 100 %. Skonto 2 % + Provision 8 % → der BVP ist 90 % des ZVP: $\text{ZVP } = \frac{\text{ BVP }}{\ 0,90}$.\
> Grund: Skonto und Rabatt zieht der Kunde später **vom höheren Preis** ab.

### Vorwärtskalkulation (von oben nach unten)

> **Beispiel: Drucker: Gewinn 20 %, Skonto 2 %, Provision 8 %, Rabatt 10 %**
>
> 

|  | Position | € |
| --- | --- | --- |
|  | Selbstkosten | 256,50 |
| \+ | Gewinn 20 % (vom Hundert) | 51,30 |
| = | Barverkaufspreis (= 90 %) | 307,80 |
| \+ | Skonto 2 % + Provision 8 % (im Hundert) | 34,20 |
| = | Zielverkaufspreis (= 100 %; 307,80 / 0,90) | 342,00 |
| \+ | Rabatt 10 % (im Hundert; 342 / 0,90 − 342) | 38,00 |
| = | **Listenverkaufspreis** | **380,00** |

### Rückwärtskalkulation (vom Marktpreis nach oben)

Der Markt gibt den Preis vor. Gesucht ist, wie hoch die Selbstkosten (oder sogar die Einzelkosten) **höchstens** sein dürfen. Jetzt rechnet man alles, was vorher „im Hundert“ war, **vom Hundert** ab, und den Gewinn **auf Hundert** heraus.

> **Beispiel: Konkurrenz verkauft für 360 €**
>
> 

|  | Position | € |
| --- | --- | --- |
|  | Listenverkaufspreis | 360,00 |
| − | Rabatt 10 % von 360 | 36,00 |
| = | Zielverkaufspreis | 324,00 |
| − | Skonto + Provision 10 % von 324 | 32,40 |
| = | Barverkaufspreis (= 120 %) | 291,60 |
| − | Gewinn (291,60 / 1,20 · 0,20) | 48,60 |
| = | **maximale Selbstkosten** | **243,00** |

>
> Die tatsächlichen SK von 256,50 € liegen 13,50 € darüber: Der Betrieb muss Kosten senken oder auf Gewinn verzichten.

### Differenzkalkulation (Gewinn bei festem Preis)

Preis **und** Selbstkosten stehen fest; gesucht ist der Gewinn. Von oben vorwärts bis zum BVP, von unten rückwärts bis zum BVP, die Differenz ist der Gewinn.

> **Beispiel: LVP 360 €, SK 256,50 €**
>
> Rückwärts von 360 € bis zum BVP: 291,60 € (wie oben).\
> Gewinn = 291,60 − 256,50 = **35,10 €** $\rightarrow$ $\frac{35,10\ }{\ 256,50\ } \approx 13,7\%$ der Selbstkosten.

## Divisionskalkulation

Für Betriebe mit **einem** Produkt (oder sehr ähnlichen Sorten) braucht man keinen BAB: Man teilt einfach die Kosten durch die Menge.

| Verfahren | Formel |
| --- | --- |
| Einstufig | $\text{Stückkosten } = \frac{\text{ Gesamtkosten }}{\text{ Menge}}$ (Produktion = Absatz) |
| Mehrstufig | $\text{Stückkosten } = \frac{\text{ HK }}{\text{ Produktionsmenge }} + \frac{\text{ VwVtK }}{\text{ Absatzmenge}}$ (Lager baut sich auf oder ab) |
| Äquivalenzziffern | Ähnliche Sorten werden über Ziffern auf eine Einheitssorte umgerechnet. |

> **Beispiel: Einstufig und mehrstufig**
>
> - Einstufig: 500.000 € / 20.000 Stück = **25 €/Stück**.
>
>   - Mehrstufig: HK 400.000 € bei 20.000 Stück Produktion, Verwaltung und Vertrieb 60.000 € bei 15.000 Stück Absatz: $\frac{400.000}{20.000} + \frac{60.000}{15.000} = 20 + 4 = 24$ **€/Stück**.

> **Beispiel: Äquivalenzziffern, Gesamtkosten 83.000 €**
>
> 

| Sorte | Menge | Ziffer | Recheneinheiten | Kosten je Stück | Sortenkosten |
| --- | --- | --- | --- | --- | --- |
| A | 1.000 | 1,0 | 1.000 | 20,00 | 20.000 |
| B | 2.000 | 1,2 | 2.400 | 24,00 | 48.000 |
| C | 500 | 1,5 | 750 | 30,00 | 15.000 |
| **Summe** |  |  | **4.150** |  | **83.000** |

>
> Kosten je Recheneinheit = 83.000 / 4.150 = **20 €**; Stückkosten = 20 € × Äquivalenzziffer.
