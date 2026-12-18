# Europäische Verteidigungsausgaben – Datenbasierte Analyse

*Entwicklung der Militärausgaben in Europa | 2016–2025*

## Projektübersicht

Dieses Projekt untersucht die Entwicklung der realen Militärausgaben und ihres Anteils am Bruttoinlandsprodukt (BIP) in 15 ausgewählten europäischen Ländern zwischen 2016 und 2025.

Ziel der Analyse ist es, länderspezifische Unterschiede und Veränderungen im Zeitverlauf zu identifizieren und eine datenbasierte Grundlage für sicherheitspolitische Bewertungen zu schaffen.

Ein besonderer Fokus liegt auf Deutschland aufgrund des nationalen Erkenntnisinteresses sowie auf der Ukraine als unmittelbar vom russischen Angriffskrieg betroffenem Land.

## Forschungsfragen

- Wie haben sich die realen Militärausgaben zwischen 2016 und 2025 entwickelt und welche Länder verzeichnen das stärkste prozentuale Wachstum?
- Wie hat sich der Anteil der Militärausgaben am BIP entwickelt und welche Länder verzeichnen den stärksten Anstieg in Prozentpunkten?

## Datengrundlage

| Merkmal | Beschreibung |
| --- | --- |
| Datenquelle | SIPRI Military Expenditure Database |
| Datenversion | 1949–2025, Version 1.2 |
| Untersuchungszeitraum | 2016–2025 |
| Geografischer Umfang | 15 ausgewählte europäische Länder |
| Datenumfang | 150 Länder-Jahr-Beobachtungen |
| Kennzahlen | Reale Militärausgaben in US-Dollar auf Preisbasis 2024 und Militärausgaben als Anteil am BIP |

## Methodik und Technologien

| Technologie | Einsatzbereich |
| --- | --- |
| Excel | Datenaufbereitung und Datenbereinigung |
| SQL (MySQL) | Technische Datenvalidierung und Datenanalyse |
| Python (Pandas, OpenPyXL) | Automatisierter Abgleich mit den SIPRI-Originaldaten |
| Tableau | Datenvisualisierung und Dashboard-Erstellung |

## Datenvalidierung

Der bereinigte Datensatz wurde automatisiert mit den SIPRI-Originaldaten abgeglichen. Dabei wurden sämtliche 300 Kennzahlenwerte unter Berücksichtigung definierter Rundungstoleranzen überprüft.

| Validierungskriterium | Ergebnis |
| --- | ---: |
| Geprüfte Datensätze | 150 |
| Übereinstimmende Militärausgaben | 150 von 150 |
| Übereinstimmende BIP-Anteile | 150 von 150 |
| Auffällige Datensätze | 0 |

Die Datenvalidierung ergab eine vollständige Übereinstimmung innerhalb der definierten Rundungstoleranzen.

## Zentrale Ergebnisse

- Alle 15 untersuchten Länder verzeichnen zwischen 2016 und 2025 einen Anstieg der realen Militärausgaben und ihres Anteils am BIP.
- In elf Ländern haben sich die realen Militärausgaben mehr als verdoppelt.
- Die Ukraine verzeichnet unter den untersuchten Ländern den stärksten Anstieg beider Kennzahlen.

### Deutschland und Ukraine im Vergleich

| Kennzahl | Deutschland | Ukraine |
| --- | ---: | ---: |
| Wachstum der realen Militärausgaben | +118,24 % | +1.500,70 % |
| Veränderung des BIP-Anteils | +1,14 Prozentpunkte | +35,89 Prozentpunkte |

## Dashboard

Das interaktive Tableau-Dashboard visualisiert den geografischen Untersuchungsumfang, die zeitliche Entwicklung der Militärausgaben Deutschlands und der Ukraine sowie die länderspezifischen Unterschiede anhand vergleichender Diagramme.

![Tableau-Dashboard – Europäische Verteidigungsausgaben](02.%20Dashboard.png)

## Limitationen

Die Analyse beschränkt sich auf 15 ausgewählte europäische Länder und zwei finanzielle Kennzahlen. Sie ermöglicht Aussagen über die Entwicklung der Militärausgaben, jedoch keine unmittelbaren Rückschlüsse auf die militärische Leistungsfähigkeit oder die Effizienz der eingesetzten finanziellen Mittel.

## Projektdokumentation
[Ausführliche Projektdokumentation (PDF)](01.%20readme.pdf)

Die ausführliche PDF-Dokumentation enthält die vollständige Methodik, die Ergebnisinterpretation, Handlungsempfehlungen sowie mögliche Weiterentwicklungen der Analyse.

## Quelle

Stockholm International Peace Research Institute (SIPRI)

[SIPRI Military Expenditure Database](https://www.sipri.org/databases/milex)
