# Methodology

## Project

Cities Under Pressure: Forecasting Urban Housing Demand to 2050

## Objective

The objective of this project is to estimate future urban housing pressure across major cities using city population projections, land area, built-up area, and housing demand assumptions.

The project identifies which cities may require the most new housing by 2050 and translates the results into planning recommendations.

## Analytical Question

The main question is:

Which cities are projected to face the highest future housing pressure by 2050, and what factors explain that pressure?

## Data Source

The project uses United Nations World Urbanization Prospects city population data.

The dataset includes:

- City name
- Country
- Country code
- Year
- Population
- Latitude and longitude
- Land area
- Built-up area

## Data Collection Process

The source Excel file was manually downloaded and saved into the project folder:

```text
data/raw/un_wup_city_population.xlsx
```

The data was loaded into Python using pandas.

The main data sheet used was:

```text
Data
```

## Data Cleaning Process

The cleaning process included:

1. Loading the UN city population Excel file.
2. Inspecting available sheets and columns.
3. Standardizing column names.
4. Keeping useful city, country, coordinate, population, land area, and built-up area columns.
5. Renaming columns for clarity.
6. Converting numeric fields to numeric data types.
7. Checking year coverage, city coverage, and country coverage.
8. Saving a cleaned city-year dataset.

The cleaned city dataset includes:

- Years: 1975 to 2050
- Time periods: 16
- Cities: 100
- Countries: 52

## Feature Engineering

The feature engineering process compared 2025 baseline values with 2050 projected values.

### Base Year

```text
2025
```

### Target Year

```text
2050
```

## Population Growth Metrics

The following fields were created:

```text
population_change_2025_2050 =
population_2050 - population_base
```

```text
population_growth_pct_2025_2050 =
population_change_2025_2050 / population_base * 100
```

Because the original population values were stored in thousands, population fields were converted into estimated people counts.

```text
population_base_people = population_base * 1000
population_2050_people = population_2050 * 1000
population_change_2025_2050_people =
population_2050_people - population_base_people
```

## Housing Demand Estimate

For the MVP version, the project assumes:

```text
Average household size = 3.5 people per housing unit
```

Housing units needed were estimated as:

```text
estimated_housing_units_needed_2050 =
population_change_2025_2050_people / average_household_size
```

Negative values were clipped to zero because cities with projected population decline do not require additional units from population growth under this simple assumption.

## Density Metrics

Two 2050 density metrics were created.

### Population Density

```text
population_density_2050_per_km2 =
population_2050_people / land_area_km2_2050
```

### Built-Up Density

```text
built_up_density_2050_per_km2 =
population_2050_people / built_up_area_km2_2050
```

These metrics help distinguish cities with large population growth from cities facing density or built-up area pressure.

## Future Housing Pressure Score

A custom Future Housing Pressure Score was created to compare cities across several dimensions of future pressure.

The score combines:

- Estimated housing units needed by 2050
- Population growth percentage from 2025 to 2050
- 2050 population density
- 2050 built-up density

Each metric was normalized using min-max scaling.

The score ranges from 0 to 100.

## Score Formula

```text
Future Housing Pressure Score =
0.40 * estimated_housing_units_needed_scaled
+ 0.25 * population_growth_pct_scaled
+ 0.20 * population_density_2050_scaled
+ 0.15 * built_up_density_2050_scaled
```

## Weighting Rationale

| Component | Weight | Rationale |
|---|---:|---|
| Estimated housing units needed | 40% | Captures absolute housing delivery requirement |
| Population growth percentage | 25% | Captures relative growth pressure |
| 2050 population density | 20% | Captures land-area density pressure |
| 2050 built-up density | 15% | Captures built-up area pressure |

## Pressure Categories

The score was converted into categories for dashboard interpretation.

| Score Range | Category |
|---|---|
| 0 to less than 40 | Low |
| 40 to less than 60 | Moderate |
| 60 to less than 75 | High |
| 75 and above | Severe |

## SQL Analysis

The processed dataset was loaded into a local SQLite database.

SQL was used to answer questions such as:

1. Which cities have the highest Future Housing Pressure Score?
2. Which cities need the most housing units by 2050?
3. Which cities are categorized as High or Severe pressure?
4. Which countries contain multiple high-pressure cities?
5. Which cities have the highest projected population growth?
6. Which cities have the highest 2050 density pressure?

The SQL phase demonstrates:

- Filtering
- Aggregation
- Sorting
- Grouping
- Dashboard-ready table preparation

## Dashboard Design

The dashboard was built in Power BI.

It includes four pages:

### 1. Executive Overview

Shows headline KPIs, top pressure cities, pressure category distribution, and highest-pressure city rankings.

### 2. City Deep Dive

Allows users to select a city and review population growth, estimated housing demand, and density pressure.

### 3. Housing Demand Drivers

Compares projected housing demand with population growth, density, and built-up area pressure.

### 4. Planning Recommendations

Shows high-pressure cities and translates findings into planning and investment recommendations.

## Key Analytical Assumptions

1. Projected population growth is a useful proxy for future housing demand.
2. Average household size can be used to estimate housing units needed.
3. Density and built-up density help identify pressure beyond absolute population growth.
4. A composite score can help summarize multiple pressure indicators.
5. The score should be used as a screening tool, not as a final policy forecast.

## Limitations

- Housing unit estimates depend on the average household size assumption.
- City population projections are not the same as official housing demand forecasts.
- The project does not include income, rent, housing prices, mortgage conditions, construction capacity, informal housing, land ownership, zoning, or climate risk.
- Built-up area is not the same as legally developable residential land.
- City boundaries and built-up area definitions may vary.
- The Future Housing Pressure Score is a custom index.

## Future Improvements

Future versions could include:

- World Bank country context indicators
- City-level housing price or rent data
- Construction permits and housing supply indicators
- Climate risk and flood exposure
- Public transport accessibility
- A Streamlit scenario simulator
- Geospatial mapping using GeoPandas or Folium
- City clustering into housing pressure profiles

## Summary

This methodology creates a reproducible analytics workflow that moves from public city population data to cleaned datasets, feature engineering, SQL analysis, Python EDA, a custom pressure score, and an interactive Power BI dashboard.

The project demonstrates practical data analyst and junior data scientist skills using a real-world urban housing planning problem.
