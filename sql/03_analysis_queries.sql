-- ============================================================
-- Cities Under Pressure: SQL Analysis Queries
-- ============================================================

-- Table:
-- city_housing_pressure
--
-- Purpose:
-- Analyze future urban housing pressure using city population
-- projections, estimated housing demand, and density indicators.


-- ============================================================
-- 1. Top 10 cities by Future Housing Pressure Score
-- ============================================================

SELECT
    city_name,
    country_name,
    ROUND(future_housing_pressure_score, 2) AS pressure_score,
    future_housing_pressure_category,
    ROUND(estimated_housing_units_needed_2050, 0) AS estimated_units_needed,
    ROUND(population_growth_pct_2025_2050, 2) AS population_growth_pct,
    ROUND(population_density_2050_per_km2, 2) AS population_density_2050
FROM city_housing_pressure
ORDER BY future_housing_pressure_score DESC
LIMIT 10;


-- ============================================================
-- 2. Top 10 cities by estimated housing units needed
-- ============================================================

SELECT
    city_name,
    country_name,
    ROUND(estimated_housing_units_needed_2050, 0) AS estimated_units_needed,
    ROUND(population_change_2025_2050_people, 0) AS population_added,
    ROUND(population_growth_pct_2025_2050, 2) AS population_growth_pct
FROM city_housing_pressure
ORDER BY estimated_housing_units_needed_2050 DESC
LIMIT 10;


-- ============================================================
-- 3. Cities with High or Severe future housing pressure
-- ============================================================

SELECT
    city_name,
    country_name,
    ROUND(future_housing_pressure_score, 2) AS pressure_score,
    future_housing_pressure_category,
    ROUND(estimated_housing_units_needed_2050, 0) AS estimated_units_needed
FROM city_housing_pressure
WHERE future_housing_pressure_category IN ('High', 'Severe')
ORDER BY future_housing_pressure_score DESC;


-- ============================================================
-- 4. Country-level concentration of high-pressure cities
-- ============================================================

SELECT
    country_name,
    COUNT(*) AS high_pressure_city_count,
    ROUND(AVG(future_housing_pressure_score), 2) AS avg_pressure_score,
    ROUND(SUM(estimated_housing_units_needed_2050), 0) AS total_estimated_units_needed
FROM city_housing_pressure
WHERE future_housing_pressure_category IN ('High', 'Severe')
GROUP BY country_name
ORDER BY high_pressure_city_count DESC, total_estimated_units_needed DESC;


-- ============================================================
-- 5. Highest population growth cities
-- ============================================================

SELECT
    city_name,
    country_name,
    ROUND(population_growth_pct_2025_2050, 2) AS population_growth_pct,
    ROUND(population_change_2025_2050_people, 0) AS population_added,
    ROUND(estimated_housing_units_needed_2050, 0) AS estimated_units_needed
FROM city_housing_pressure
ORDER BY population_growth_pct_2025_2050 DESC
LIMIT 15;


-- ============================================================
-- 6. Highest 2050 population density cities
-- ============================================================

SELECT
    city_name,
    country_name,
    ROUND(population_density_2050_per_km2, 2) AS population_density_2050,
    ROUND(built_up_density_2050_per_km2, 2) AS built_up_density_2050,
    ROUND(future_housing_pressure_score, 2) AS pressure_score
FROM city_housing_pressure
ORDER BY population_density_2050_per_km2 DESC
LIMIT 15;


-- ============================================================
-- 7. Dashboard summary table
-- ============================================================

SELECT
    city_name,
    country_name,
    ROUND(future_housing_pressure_score, 2) AS pressure_score,
    future_housing_pressure_category,
    ROUND(population_base_people, 0) AS population_2025,
    ROUND(population_2050_people, 0) AS population_2050,
    ROUND(population_change_2025_2050_people, 0) AS population_added,
    ROUND(population_growth_pct_2025_2050, 2) AS population_growth_pct,
    ROUND(estimated_housing_units_needed_2050, 0) AS estimated_units_needed,
    ROUND(population_density_2050_per_km2, 2) AS population_density_2050,
    ROUND(built_up_density_2050_per_km2, 2) AS built_up_density_2050
FROM city_housing_pressure
ORDER BY future_housing_pressure_score DESC;