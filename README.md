
# Global Energy Data Analysis

## Overview
This project analyzes global energy production and consumption trends using multi-decade datasets across 100+ countries.  
The analysis covers coal, oil, and gas consumption/production along with GDP and population metrics.

The goal is to identify trends in global energy demand, production-consumption gaps, per-capita usage, and GDP correlation, providing actionable insights for energy research and consulting.

## Dataset
- File: `energy_data_cleaned.csv`
- Records: 100K+ entries across 100+ countries
- Columns include: `country, year, population, gdp, coal_consumption, coal_production, gas_consumption, gas_production, oil_consumption, oil_production`
- Source: [Your dataset source or “cleaned from OWID/EIA datasets”]

## Tools & Technologies
- **SQL & MySQL**: Database creation, ETL pipelines, advanced queries
- **Python (Pandas, Matplotlib)**: Data visualization and automated reporting
- **CSV**: Cleaned data for analysis

## Project Structure
```

Global-Energy-Analysis/
│
├── README.md
├── energy\_data\_cleaned.csv
├── SQL\_queries.sql
├── Python\_visualizations.ipynb
├── reports/
│   ├── global\_energy\_trend.png
│   └── global\_energy\_trend.csv

````

## Key Features
- Developed a SQL-based data warehouse integrating global energy, GDP, and population data.
- Wrote 25+ SQL queries to analyze consumption, production, per-capita usage, and GDP correlation.
- Generated 10+ Python visualizations for year-over-year trends, per-capita energy usage, and top energy producers.
- Delivered insights on rising energy demand in emerging markets (India, China) and geopolitical dependence.
- Example analysis:
  - Top 5 coal-consuming countries in 2022
  - Year-over-year growth in India’s coal consumption
  - Global oil and gas production vs consumption
  - Energy dependence ratios for coal, gas, and oil
  - Coal share in total energy mix across countries

## Usage

### Clone Repository
```bash
git clone https://github.com/yourusername/Global-Energy-Analysis.git
````

### Set Up Database

Open MySQL and create the database:

```sql
SOURCE SQL_queries.sql;
```

### Run Python Visualizations

Open Jupyter Notebook and run:

```bash
Jupyter Notebook Python_visualizations.ipynb
```

All visualizations will be saved in the `reports/` folder as PNG and CSV files.

## Reports

All generated charts and CSV outputs are in the `reports/` folder.
Example:

* `global_energy_trend.png`: Year-over-year global energy consumption
* `global_energy_trend.csv`: Corresponding numeric data

## Author

**Janavi Singh**
Final-year B.Tech CSE | Data Analytics & Visualization
GitHub: \https://github.com/JanaviSingh | LinkedIn: \https://www.linkedin.com/in/janavi-singh/


