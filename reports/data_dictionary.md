# Data Dictionary

## Project

Cities Under Pressure: Forecasting Urban Housing Demand to 2050

## Main Dataset

`city_housing_pressure_2050.csv`

This dataset contains city-level population projections, land area, built-up area, housing demand estimates, density metrics, and a custom Future Housing Pressure Score.

## Grain

Each row represents one city with its 2025 baseline values and 2050 projected values.

Example:

```text
Dhaka, Bangladesh
Karachi, Pakistan
Cairo, Egypt
```

## Source Dataset

United Nations World Urbanization Prospects city population data.

## Columns

| Column | Description |
|---|---|
| year_base | Base year used for comparison, usually 2025 |
| rank_order_base | City rank/order in the base year source data |
| locid_base | Location identifier from the source data |
| country_name | Country name |
| country_id | Three-letter country code |
| city_code | City identifier |
| city_name | City name |
| capital_base | Indicator for whether the city is a capital in the base data |
| latitude_base | City latitude |
| longitude_base | City longitude |
| population_base | Base-year population value from the UN source, stored in thousands |
| land_area_km2_base | Base-year land area in square kilometers |
| built_up_area_km2_base | Base-year built-up area in square kilometers |
| year_2050 | Target projection year, 2050 |
| rank_order_2050 | City rank/order in the 2050 source data |
| locid_2050 | Location identifier from the 2050 source data |
| capital_2050 | Indicator for whether the city is a capital in the 2050 data |
| latitude_2050 | City latitude in 2050 data |
| longitude_2050 | City longitude in 2050 data |
| population_2050 | 2050 projected population value from the UN source, stored in thousands |
| land_area_km2_2050 | 2050 land area in square kilometers |
| built_up_area_km2_2050 | 2050 built-up area in square kilometers |
| population_change_2025_2050 | Difference between 2050 and 2025 population values, in thousands |
| population_growth_pct_2025_2050 | Projected percentage population growth from 2025 to 2050 |
| population_base_people | Base-year population converted from thousands to people |
| population_2050_people | 2050 population converted from thousands to people |
| population_change_2025_2050_people | Projected population added from 2025 to 2050, in people |
| estimated_housing_units_needed_2050 | Estimated housing units needed by 2050 based on population added and household-size assumption |
| population_density_2050_per_km2 | 2050 projected population divided by 2050 land area |
| built_up_density_2050_per_km2 | 2050 projected population divided by 2050 built-up area |
| estimated_housing_units_needed_2050_scaled | Normalized housing units needed metric used in the pressure score |
| population_growth_pct_2025_2050_scaled | Normalized population growth metric used in the pressure score |
| population_density_2050_per_km2_scaled | Normalized population density metric used in the pressure score |
| built_up_density_2050_per_km2_scaled | Normalized built-up density metric used in the pressure score |
| future_housing_pressure_score | Custom 0–100 score measuring future housing pressure |
| future_housing_pressure_category | Pressure category based on score: Low, Moderate, High, or Severe |

## Housing Unit Assumption

The MVP version uses this assumption:

```text
Average household size = 3.5 people per housing unit
```

## Housing Unit Formula

```text
Estimated Housing Units Needed =
Projected Population Added from 2025 to 2050 / Average Household Size
```

## Future Housing Pressure Score Formula

```text
Future Housing Pressure Score =
0.40 * estimated_housing_units_needed_scaled
+ 0.25 * population_growth_pct_scaled
+ 0.20 * population_density_2050_scaled
+ 0.15 * built_up_density_2050_scaled
```

## Pressure Category Logic

| Score Range | Category |
|---|---|
| 0 to less than 40 | Low |
| 40 to less than 60 | Moderate |
| 60 to less than 75 | High |
| 75 and above | Severe |

## Notes

- Population values in the original UN city file are stored in thousands.
- Population values were converted to people before estimating housing units.
- Housing unit estimates are planning estimates, not official housing forecasts.
- The Future Housing Pressure Score is a custom analytical index.
- Built-up area is not the same as legally developable residential land.
