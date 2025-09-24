import pandas as pd

# Load dataset
df = pd.read_csv("energy_data.csv")

# Sort by country and year
df = df.sort_values(by=["country", "year"])

# Define numeric columns
numeric_cols = ["population", "gdp", 
                "coal_consumption", "coal_production",
                "gas_consumption", "gas_production",
                "oil_consumption", "oil_production"]

# Ensure numeric columns are actually numeric
for col in numeric_cols:
    df[col] = pd.to_numeric(df[col], errors='coerce')

# Interpolate numeric columns per country
for col in numeric_cols:
    df[col] = df.groupby("country")[col].transform(lambda x: x.interpolate(method='linear'))

# Fill start/end NaNs using bfill/ffill
for col in numeric_cols:
    df[col] = df.groupby("country")[col].transform(lambda x: x.bfill().ffill())

# Set zeros for energy columns if still NaN (assuming country doesn't produce/use them)
energy_cols = ["coal_consumption", "coal_production",
               "gas_consumption", "gas_production",
               "oil_consumption", "oil_production"]

df[energy_cols] = df[energy_cols].fillna(0)

# Optional: drop rows with missing country or year (cannot proceed without them)
df = df.dropna(subset=["country", "year"])

# Save cleaned CSV
df.to_csv("energy_data_cleaned.csv", index=False)

print("✅ Dataset cleaned and saved as 'energy_data_cleaned.csv'")
