# Executive Summary

## Project

Cities Under Pressure: Forecasting Urban Housing Demand to 2050

## Objective

This project estimates future urban housing pressure across major cities using city population projections, land area, built-up area, and housing demand assumptions.

The goal is to identify which cities may require the most new housing by 2050 and translate the analysis into planning and investment recommendations.

## Business Context

Rapid urban population growth can place pressure on housing supply, infrastructure, transportation, utilities, land use, and affordability.

Decision-makers need early-warning tools to identify where future housing demand may become most intense.

This project provides a city-level framework for comparing future housing pressure across major urban areas.

## Data Source

The analysis uses United Nations World Urbanization Prospects city population data.

The data includes city-level information such as:

- Population
- Country
- City name
- Latitude and longitude
- Land area
- Built-up area
- Historical and projected years through 2050

## Methodology Summary

The project followed an end-to-end analytics workflow:

1. Downloaded UN city population projection data.
2. Loaded and inspected the Excel dataset in Python.
3. Cleaned and standardized city-level columns.
4. Converted numeric fields such as population, land area, built-up area, and coordinates.
5. Created a clean city-year dataset.
6. Compared 2025 baseline population with 2050 projected population.
7. Calculated population added from 2025 to 2050.
8. Estimated housing units needed by 2050 using an average household size assumption.
9. Created 2050 population density and built-up density metrics.
10. Built a custom Future Housing Pressure Score.
11. Performed exploratory analysis in Python.
12. Loaded the data into SQLite for SQL analysis.
13. Built a Power BI dashboard for stakeholder-facing analysis.

## Dataset Coverage

The cleaned dataset includes:

- Years: 1975 to 2050
- Time periods: 16
- Cities: 100
- Countries: 52

## Housing Demand Estimate

The MVP version uses this assumption:

```text
Average household size = 3.5 people per housing unit
```

Housing units needed were estimated as:

```text
Projected population added from 2025 to 2050 / 3.5
```

This is a planning estimate, not an official housing forecast.

## Future Housing Pressure Score

A custom Future Housing Pressure Score was created to compare cities across multiple dimensions of future pressure.

The score combines:

- Estimated housing units needed by 2050
- Population growth percentage from 2025 to 2050
- 2050 population density
- 2050 built-up density

The score ranges from 0 to 100 and is categorized as Low, Moderate, High, or Severe.

## Key Findings

### 1. The highest-pressure cities are not always only the largest cities.

Some cities rank highly because they are projected to need millions of new housing units. Others rank highly because projected growth is combined with density or built-up area pressure.

### 2. Absolute housing demand and relative pressure are different.

A city can need a very large number of new housing units because it is already large. Another city may have a lower total housing need but face more intense pressure relative to its current size, growth rate, or built-up area.

### 3. Density metrics add important planning context.

Population growth alone does not fully describe future housing pressure. Density and built-up density help identify cities where land and built-up space may become more constrained.

### 4. A pressure score helps prioritize cities for deeper analysis.

The Future Housing Pressure Score provides a simple way to screen cities for planning attention while still allowing users to drill into the underlying drivers.

## Dashboard Pages

The Power BI dashboard includes four pages:

### Executive Overview

Shows headline KPIs, top pressure cities, pressure category distribution, and highest-pressure city rankings.

### City Deep Dive

Allows users to select a city and review projected population growth, housing unit demand, and density pressure.

### Housing Demand Drivers

Compares housing demand with population growth, population density, and built-up density.

### Planning Recommendations

Identifies high-pressure cities and translates findings into planning recommendations.

## Business Recommendations

1. Prioritize housing delivery planning in cities with the highest Future Housing Pressure Scores.
2. Separate cities with large absolute housing demand from cities with high density pressure.
3. Use housing unit estimates to set long-term annual delivery targets.
4. In fast-growing cities, coordinate housing policy with infrastructure, transportation, utilities, and land-use planning.
5. In high-density cities, evaluate vertical housing, redevelopment, and transit-oriented development strategies.
6. Use this dashboard as an early-warning tool, not as a final policy diagnosis.

## Limitations

This project has several limitations:

- Housing unit estimates depend on the average household size assumption.
- City population projections are not the same as official housing demand forecasts.
- The project does not include household income, rent levels, housing prices, mortgage conditions, construction capacity, zoning, informal housing, land ownership, or climate risk.
- Built-up area is not the same as legally developable residential land.
- City boundary definitions may vary.
- The Future Housing Pressure Score is a custom analytical index.

## Future Improvements

Future versions could include:

- Country-level context from World Bank indicators
- City-level rent or housing price data
- Construction permit and housing supply indicators
- Public transport accessibility
- Climate and flood-risk exposure
- Geospatial maps
- A scenario simulator for household-size assumptions
- City clustering into pressure profiles

## Conclusion

This project demonstrates a full data analytics workflow using a real-world urban housing and population growth problem.

It includes public data collection, data cleaning, feature engineering, SQL analysis, Python exploratory analysis, custom index creation, dashboard design, storytelling, and planning recommendations.

The final result is a recruiter-ready portfolio project that shows practical data analyst and junior data scientist skills.
