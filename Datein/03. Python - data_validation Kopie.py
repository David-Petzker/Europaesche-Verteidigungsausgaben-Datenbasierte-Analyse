import pandas as pd
from pathlib import Path

# Projektordner bestimmen
base_path = Path(__file__).resolve().parent

# Dateien automatisch finden
csv_files = list(base_path.glob("*.csv"))
excel_files = list(base_path.glob("*.xlsx"))

if len(csv_files) != 1 or len(excel_files) != 1:
    raise ValueError("Genau eine CSV- und eine Excel-Datei erforderlich.")

# Bereinigten Datensatz einlesen
df_clean = pd.read_csv(csv_files[0], sep=";", decimal=",")

# SIPRI-Originaldatei einlesen
sipri = pd.ExcelFile(excel_files[0])

# Bereinigten Datensatz kontrollieren
print("Bereinigter Datensatz:")
print(df_clean.head())
print(df_clean.shape)

# Tabellenblätter der Originaldatei anzeigen
print("\nSIPRI-Tabellenblätter:")
print(sipri.sheet_names)

# Relevante SIPRI-Tabellenblätter einlesen
df_spending = pd.read_excel(
    sipri, sheet_name="Constant (2024) US$", header=None
)

df_gdp = pd.read_excel(
    sipri, sheet_name="Share of GDP", header=None
)

# Tabellenstruktur überprüfen
print("\nOriginaldaten – Militärausgaben:")
print(df_spending.iloc[:10, :8].to_string())

print("\nOriginaldaten – BIP-Anteile:")
print(df_gdp.iloc[:10, :8].to_string())

# Untersuchungszeitraum und Länder festlegen
years = list(range(2016, 2026))
countries = [
    "Germany", "France", "United Kingdom",
    "Netherlands", "Belgium", "Italy", "Spain",
    "Sweden", "Norway", "Finland", "Denmark",
    "Poland", "Czechia", "Romania", "Ukraine"
]

# Originaldaten in ein vergleichbares Format bringen
def prepare_data(sheet_name, value_name):
    df = pd.read_excel(sipri, sheet_name=sheet_name, header=5)
    df = df.rename(columns={"Country": "country"})
    df["country"] = df["country"].astype(str).str.strip()

    df = df[df["country"].isin(countries)]
    df = df[["country"] + years]

    df = df.melt(
        id_vars="country",
        var_name="year",
        value_name=value_name
    )

    df["year"] = df["year"].astype(int)
    df[value_name] = pd.to_numeric(
        df[value_name], errors="coerce"
    )
    return df

# Referenzwerte aus SIPRI extrahieren
spending = prepare_data(
    "Constant (2024) US$", "spending_original"
)

gdp = prepare_data(
    "Share of GDP", "gdp_original"
)

# BIP-Anteile von Dezimalzahlen in Prozent umrechnen
gdp["gdp_original"] *= 100

# Erwartete Kombinationen aus Land und Jahr
expected = pd.MultiIndex.from_product(
    [countries, years], names=["country", "year"]
).to_frame(index=False)

# Datensätze zusammenführen
comparison = expected.merge(
    df_clean, on=["country", "year"],
    how="outer", validate="one_to_one"
).merge(
    spending, on=["country", "year"],
    how="outer", validate="one_to_one"
).merge(
    gdp, on=["country", "year"],
    how="outer", validate="one_to_one"
)

# Abweichungen berechnen
comparison["spending_diff"] = (
    comparison["spending_usd_million"]
    - comparison["spending_original"]
)

comparison["gdp_diff"] = (
    comparison["gdp_share_pct"]
    - comparison["gdp_original"]
)

# Übereinstimmung inklusive Rundungstoleranz prüfen
comparison["spending_ok"] = (
    comparison["spending_diff"].abs() <= 0.00500001
)

comparison["gdp_ok"] = (
    comparison["gdp_diff"].abs() <= 0.00500001
)

# Fehlerhafte oder fehlende Werte identifizieren
errors = comparison[
    ~(comparison["spending_ok"] & comparison["gdp_ok"])
]

# Validierungsergebnis ausgeben
print("\n--- ERGEBNIS DER DATENVALIDIERUNG ---")
print("Datensätze:", len(comparison))
print("Übereinstimmende Ausgaben:", comparison["spending_ok"].sum())
print("Übereinstimmende BIP-Anteile:", comparison["gdp_ok"].sum())
print("Auffällige Datensätze:", len(errors))

if errors.empty and len(comparison) == 150:
    print("Datenvalidierung erfolgreich.")
else:
    print(errors.to_string(index=False))

  