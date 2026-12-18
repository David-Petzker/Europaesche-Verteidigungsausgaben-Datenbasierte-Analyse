CREATE DATABASE IF NOT EXISTS european_defense_analytics;

USE european_defense_analytics;

CREATE TABLE defense_spending (
    country VARCHAR(50) NOT NULL,
    year INT NOT NULL,
    spending_usd_million DECIMAL(15,2),
    gdp_share_pct DECIMAL(10,4),
    PRIMARY KEY (country, year)
);

SELECT COUNT(*) AS total_rows
FROM european_defense_analytics.defense_spending;


USE european_defense_analytics;


SELECT COUNT(*) AS total_rows
FROM european_defense_analytics.european_defense_cleaned_mysql;


SHOW TABLES;


INSERT INTO european_defense_analytics.defense_spending
    (country, year, spending_usd_million, gdp_share_pct)
SELECT
    country,
    year,
    spending_usd_million,
    gdp_share_pct
FROM european_defense_analytics.european_defense_cleaned_mysql;


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT country) AS total_countries,
    MIN(year) AS first_year,
    MAX(year) AS last_year
FROM european_defense_analytics.defense_spending;


SELECT
    country,
    year,
    spending_usd_million,
    gdp_share_pct
FROM european_defense_analytics.defense_spending
ORDER BY country ASC, year ASC;


SELECT
    country,
    spending_usd_million,
    gdp_share_pct
FROM european_defense_analytics.defense_spending
WHERE year = 2025
ORDER BY spending_usd_million DESC;



SELECT
    country,
    spending_usd_million,
    gdp_share_pct
FROM defense_spending
WHERE year = 2025
ORDER BY spending_usd_million DESC;


SELECT
    year,
    ROUND(SUM(spending_usd_million), 2) AS total_spending_million
FROM european_defense_analytics.defense_spending
GROUP BY year
ORDER BY year ASC;


SELECT
    country,
    ROUND(
        MAX(CASE WHEN year = 2016 THEN spending_usd_million END), 2
    ) AS spending_2016,
    ROUND(
        MAX(CASE WHEN year = 2025 THEN spending_usd_million END), 2
    ) AS spending_2025,
    ROUND(
        (
            MAX(CASE WHEN year = 2025 THEN spending_usd_million END) -
            MAX(CASE WHEN year = 2016 THEN spending_usd_million END)
        ) /
        MAX(CASE WHEN year = 2016 THEN spending_usd_million END) * 100,
        2
    ) AS growth_pct
FROM european_defense_analytics.defense_spending
GROUP BY country
ORDER BY growth_pct DESC;


SELECT
    country,
    gdp_share_pct,
    spending_usd_million
FROM european_defense_analytics.defense_spending
WHERE year = 2025
ORDER BY gdp_share_pct DESC;


SELECT
    country,
    ROUND(AVG(CASE
        WHEN year < 2022 THEN spending_usd_million
    END), 2) AS avg_before_2022,
    ROUND(AVG(CASE
        WHEN year >= 2022 THEN spending_usd_million
    END), 2) AS avg_since_2022
FROM european_defense_analytics.defense_spending
GROUP BY country
ORDER BY avg_since_2022 DESC;

SELECT COUNT(*) AS total_rows
FROM defense_spending;

SELECT
    COUNT(DISTINCT country) AS total_countries,
    COUNT(DISTINCT year) AS total_years
FROM defense_spending;

SELECT
    country,
    COUNT(*) AS total_records,
    COUNT(DISTINCT year) AS total_years
FROM defense_spending
GROUP BY country
ORDER BY country;

SELECT
    MIN(year) AS first_year,
    MAX(year) AS last_year
FROM defense_spending;

SELECT *
FROM defense_spending
WHERE country IS NULL
   OR year IS NULL
   OR spending_usd_million IS NULL
   OR gdp_share_pct IS NULL;
   
   SELECT *
FROM defense_spending
LIMIT 5;

SELECT *
FROM defense_spending
WHERE country IS NULL
   OR year IS NULL
   OR spending_usd_million IS NULL
   OR gdp_share_pct IS NULL;
   
   SELECT
    country,
    year,
    COUNT(*) AS total_records
FROM defense_spending
GROUP BY country, year
HAVING COUNT(*) > 1;

DESCRIBE defense_spending;

SELECT *
FROM defense_spending
WHERE spending_usd_million < 0
   OR gdp_share_pct < 0
   OR gdp_share_pct > 100;
   
   SELECT *
FROM defense_spending
WHERE spending_usd_million < 0
   OR gdp_share_pct < 0
   OR gdp_share_pct > 100;
   
   SELECT
    MIN(spending_usd_million) AS min_spending,
    MAX(spending_usd_million) AS max_spending,
    MIN(gdp_share_pct) AS min_gdp_share,
    MAX(gdp_share_pct) AS max_gdp_share
FROM defense_spending;

SELECT *
FROM defense_spending
WHERE spending_usd_million = 3092.22
   OR spending_usd_million = 106727.25
   OR gdp_share_pct = 0.89
   OR gdp_share_pct = 39.56
ORDER BY country, year;

-- Reales Wachstum der Militärausgaben 2016–2025
SELECT
    country,
    MAX(CASE WHEN year = 2016
        THEN spending_usd_million END) AS spending_2016,
    MAX(CASE WHEN year = 2025
        THEN spending_usd_million END) AS spending_2025,
    ROUND(
        (MAX(CASE WHEN year = 2025
            THEN spending_usd_million END) /
        NULLIF(MAX(CASE WHEN year = 2016
            THEN spending_usd_million END), 0) - 1) * 100,
        2
    ) AS growth_pct
FROM defense_spending
WHERE year IN (2016, 2025)
GROUP BY country
ORDER BY growth_pct DESC;

-- Durchschnittlicher BIP-Anteil 2016–2025
SELECT
    country,
    ROUND(AVG(gdp_share_pct), 2) AS avg_gdp_share,
    MAX(CASE WHEN year = 2016
        THEN gdp_share_pct END) AS gdp_share_2016,
    MAX(CASE WHEN year = 2025
        THEN gdp_share_pct END) AS gdp_share_2025
FROM defense_spending
WHERE year BETWEEN 2016 AND 2025
GROUP BY country
ORDER BY avg_gdp_share DESC;

-- Forschungsfrage 1: Entwicklung der realen Militärausgaben

WITH spending AS (
    SELECT
        country,
        MAX(CASE WHEN year = 2016
            THEN spending_usd_million END) AS spending_2016,
        MAX(CASE WHEN year = 2025
            THEN spending_usd_million END) AS spending_2025
    FROM defense_spending
    WHERE year IN (2016, 2025)
    GROUP BY country
)

SELECT
    country,
    ROUND(spending_2016 / 1000, 2) AS spending_2016_billion,
    ROUND(spending_2025 / 1000, 2) AS spending_2025_billion,
    ROUND((spending_2025 - spending_2016) / 1000, 2)
        AS absolute_growth_billion,
    ROUND((spending_2025 / NULLIF(spending_2016, 0) - 1) * 100, 2)
        AS growth_pct
FROM spending
ORDER BY absolute_growth_billion DESC;

-- Forschungsfrage 2: Wirtschaftliche Gewichtung der Militärausgaben

SELECT
    country,
    ROUND(AVG(gdp_share_pct), 2) AS avg_gdp_share,
    MAX(CASE WHEN year = 2016
        THEN gdp_share_pct END) AS gdp_share_2016,
    MAX(CASE WHEN year = 2025
        THEN gdp_share_pct END) AS gdp_share_2025,
    ROUND(
        MAX(CASE WHEN year = 2025 THEN gdp_share_pct END)
        -
        MAX(CASE WHEN year = 2016 THEN gdp_share_pct END),
        2
    ) AS change_percentage_points
FROM defense_spending
WHERE year BETWEEN 2016 AND 2025
GROUP BY country
ORDER BY avg_gdp_share DESC;

-- Wachstum der realen Militärausgaben 2016–2025

SELECT
    country,
    ROUND(MAX(CASE WHEN year = 2016
        THEN spending_usd_million END) / 1000, 2)
        AS spending_2016_billion,
    ROUND(MAX(CASE WHEN year = 2025
        THEN spending_usd_million END) / 1000, 2)
        AS spending_2025_billion,
    ROUND((
        MAX(CASE WHEN year = 2025 THEN spending_usd_million END)
        / NULLIF(MAX(CASE WHEN year = 2016 THEN spending_usd_million END), 0)
        - 1
    ) * 100, 2) AS growth_pct
FROM defense_spending
WHERE year IN (2016, 2025)
GROUP BY country
ORDER BY growth_pct DESC;

-- Steigerung des BIP-Anteils 2016–2025

SELECT
    country,
    MAX(CASE WHEN year = 2016
        THEN gdp_share_pct END) AS gdp_share_2016,
    MAX(CASE WHEN year = 2025
        THEN gdp_share_pct END) AS gdp_share_2025,
    ROUND(
        MAX(CASE WHEN year = 2025 THEN gdp_share_pct END)
        -
        MAX(CASE WHEN year = 2016 THEN gdp_share_pct END),
        2
    ) AS change_percentage_points
FROM defense_spending
WHERE year IN (2016, 2025)
GROUP BY country
ORDER BY change_percentage_points DESC;

