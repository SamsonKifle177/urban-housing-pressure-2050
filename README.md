# Cities Under Pressure: Forecasting Urban Housing Demand to 2050

## Overview

This project estimates future urban housing pressure across major cities using city population projections, land area, built-up area, and housing demand assumptions.

The goal is to identify which cities may require the most new housing by 2050 and translate the analysis into planning and investment recommendations.

## Business Problem

Rapid urban population growth can increase pressure on housing supply, infrastructure, land use, and affordability.

Urban planners, policymakers, housing agencies, infrastructure teams, development organizations, and real estate analysts need tools to identify where future housing demand may be highest.

This project creates a city-level analytical framework to estimate future housing pressure through 2050.

## Key Questions

1. Which cities are projected to add the most population by 2050?
2. Which cities may require the most new housing units?
3. Which cities have the highest future housing pressure?
4. Which countries contain multiple high-pressure cities?
5. How do population growth, density, and built-up area pressure relate to future housing demand?
6. What planning recommendations can be made based on projected housing pressure?

## Data Sources

- United Nations World Urbanization Prospects city population data
- City-level population, land area, and built-up area indicators
- Optional future upgrade: World Bank country context indicators
- Optional future upgrade: Global Human Settlement Layer geospatial data

## Tools Used

- Python
- pandas
- NumPy
- matplotlib
- SQLite
- SQL
- Power BI
- Git / GitHub

## Project Workflow

1. Collected UN city population projection data.
2. Loaded and inspected the Excel data source.
3. Cleaned city-level columns and standardized names.
4. Converted numeric fields such as population, land area, built-up area, latitude, and longitude.
5. Created a clean city-year dataset.
6. Compared 2025 population with 2050 projected population.
7. Calculated projected population added from 2025 to 2050.
8. Estimated housing units needed by 2050 using an average household size assumption.
9. Created 2050 population density and built-up density metrics.
10. Built a custom Future Housing Pressure Score.
11. Performed exploratory analysis in Python.
12. Loaded the processed data into SQLite.
13. Wrote SQL queries for rankings, high-pressure cities, density, and housing demand.
14. Built a Power BI dashboard with executive, city-level, driver, and recommendation pages.

## Dataset Coverage

The cleaned city dataset includes:

- Years: 1975 to 2050
- Time periods: 16
- Cities: 100
- Countries: 52

## Housing Demand Estimate

For the MVP version, housing units needed were estimated using this assumption:

```text
Average household size = 3.5 people per housing unit
```

The housing demand formula is:

```text
Estimated Housing Units Needed =
Projected Population Added from 2025 to 2050 / Average Household Size
```

This is a planning estimate, not an official housing forecast.

## Future Housing Pressure Score

The custom Future Housing Pressure Score compares cities across multiple dimensions of future housing pressure.

The score combines:

- Estimated housing units needed by 2050
- Population growth percentage from 2025 to 2050
- 2050 population density
- 2050 built-up density

Each metric was normalized and combined into a 0-100 score.

The weighting used was:

```text
Future Housing Pressure Score =
0.40 * estimated_housing_units_needed_scaled
+ 0.25 * population_growth_pct_scaled
+ 0.20 * population_density_2050_scaled
+ 0.15 * built_up_density_2050_scaled
```

This is a custom analytical index, not an official UN metric.

## Main KPIs

- Future Housing Pressure Score
- Future Housing Pressure Category
- Projected Population Added, 2025-2050
- Estimated Housing Units Needed by 2050
- Population Growth Percentage, 2025-2050
- 2050 Population Density
- 2050 Built-Up Density
- City and Country Rankings

## Dashboard Preview

### Executive Overview

![Executive Overview](dashboard/screenshots/executive_overview.png)

### City Deep Dive

![City Deep Dive](dashboard/screenshots/city_deep_dive.png)

### Housing Demand Drivers

![Housing Demand Drivers](dashboard/screenshots/housing_demand_drivers.png)

### Planning Recommendations

![Planning Recommendations](dashboard/screenshots/planning_recommendations.png)

## Key Insights

- Cities with the highest Future Housing Pressure Scores are not always the same as cities with the largest absolute housing unit needs.
- Some cities rank highly because they are projected to add large numbers of residents.
- Other cities rank highly because growth is occurring alongside high density or built-up area pressure.
- Housing pressure should be interpreted using both absolute demand and relative pressure indicators.
- The analysis supports long-term housing delivery planning, infrastructure coordination, and urban development prioritization.

## Business Recommendations

1. Prioritize housing delivery planning in cities with the highest Future Housing Pressure Scores.
2. Separate cities with large absolute housing demand from cities with high density pressure.
3. Use housing unit estimates to set long-term annual delivery targets.
4. In fast-growing cities, coordinate housing policy with infrastructure, transportation, utilities, and land-use planning.
5. In high-density cities, evaluate vertical housing, redevelopment, and transit-oriented development strategies.
6. Use this dashboard as an early-warning tool, not as a final policy diagnosis.

## Repository Structure

```text
urban-housing-pressure-2050/
│
├── README.md
├── requirements.txt
├── data/
│   ├── raw/
│   ├── interim/
│   └── processed/
├── notebooks/
│   ├── 01_data_collection.ipynb
│   ├── 02_feature_engineering.ipynb
│   ├── 03_exploratory_analysis.ipynb
│   └── 04_sql_database_setup.ipynb
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_load_data.sql
│   ├── 03_analysis_queries.sql
│   └── 04_dashboard_marts.sql
├── src/
├── dashboard/
│   ├── powerbi/
│   └── screenshots/
├── reports/
└── images/
```

## How to Run This Project

1. Clone the repository.
2. Create a virtual environment.
3. Install dependencies.

```bash
pip install -r requirements.txt
```

4. Place the UN city population file in:

```text
data/raw/un_wup_city_population.xlsx
```

5. Run the notebooks in order:

```text
01_data_collection.ipynb
02_feature_engineering.ipynb
03_exploratory_analysis.ipynb
04_sql_database_setup.ipynb
```

6. Open the Power BI dashboard or review the dashboard screenshots.

## Limitations

- Housing unit estimates depend on the average household size assumption.
- City population projections are not the same as official housing demand forecasts.
- The project does not include household income, rent prices, construction capacity, mortgage conditions, zoning rules, land ownership, infrastructure quality, or informal housing.
- Built-up area is not the same as legally developable residential land.
- City boundaries and built-up area definitions may vary by dataset.
- The Future Housing Pressure Score is a custom planning index and should be used as a screening tool.

## Future Improvements

- Add country-level context from World Bank indicators.
- Add city-level housing price or rent data where available.
- Include construction permits and housing supply indicators.
- Add climate risk and flood exposure.
- Add public transport accessibility.
- Create a Streamlit scenario simulator for household size and housing delivery assumptions.
- Add geospatial maps using GeoPandas or Folium.
- Cluster cities into future housing pressure profiles.

## Author

Created as a data analytics / junior data science portfolio project focused on urbanization, population growth, housing demand, and future housing pressure.
