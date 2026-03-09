# Exploratory Data Analysis – Global Layoffs Dataset

## Project Overview
This project focuses on performing **Exploratory Data Analysis (EDA)** on a global layoffs dataset using SQL.  
The goal was to uncover trends and insights from raw layoffs data, including company rankings, industry patterns, country-level statistics, and temporal trends.  
The project builds on a cleaned dataset to demonstrate practical SQL skills in aggregation, window functions, and ranking.

---

## Dataset
The dataset contains information about layoffs across multiple industries and countries from 2020 to 2023.  

Key fields include:

- `company` – Name of the company  
- `industry` – Industry sector  
- `country` – Country of the layoffs  
- `total_laid_off` – Number of employees laid off  
- `percentage_laid_off` – Fraction of workforce laid off  
- `date` – Date of layoff  
- `stage` – Company stage (e.g., Post-IPO)  

---

## Analysis Workflow

### 1. Dataset Exploration
- Queried the full table to understand structure and fields.  
- Identified maximum layoffs and maximum percentage laid off.  
- Checked for extreme cases, such as 100% workforce layoffs.  
- Determined the earliest and latest layoff dates.

### 2. Aggregation by Key Dimensions
- **Company-level totals:** summed layoffs per company to identify largest layoffs.  
- **Industry-level totals:** aggregated layoffs by sector to spot impacted industries.  
- **Country-level totals:** analyzed which countries experienced the most layoffs.  
- **Stage-level totals:** examined layoffs by company stage.  
- **Yearly totals:** tracked layoffs per year to observe trends.

### 3. Trend Analysis Over Time
- Aggregated layoffs per month using `SUBSTRING(date,1,7)` to identify monthly trends.  
- Calculated a **rolling total** of layoffs using window functions (`SUM() OVER(ORDER BY month)`) to observe cumulative impact.

### 4. Ranking Companies by Layoffs
- Aggregated total layoffs per company per year.  
- Used **CTEs** and **window functions (`DENSE_RANK()`)** to rank companies by layoffs each year.  
- Identified the **top 5 companies per year**.

---

## Key SQL Skills Demonstrated
- Aggregation and grouping (`SUM`, `GROUP BY`)  
- Filtering and ordering data (`WHERE`, `ORDER BY`)  
- **Window functions** (`ROW_NUMBER()`, `DENSE_RANK()`)  
- Common Table Expressions (CTEs)  
- Date extraction and substring operations  
- Data exploration for actionable insights

---

## Key Insights
- Maximum layoffs recorded: 12,000  
- Companies with largest layoffs: Amazon (18,150), Google (12,000), Meta (11,000)  
- Industry with highest layoffs: Consumer (45,182), Retail (43,613)  
- Countries with highest layoffs: United States (256,559), India (35,993), Netherlands (17,220)  
- Post-IPO companies experienced the most layoffs: 204,132  
- Top 5 companies ranked by layoffs using CTEs: Uber (7,525), Booking.com (4,375), Groupon (2,800), Swiggy (2,250), Airbnb (1,900)

---

## Tools Used
- MySQL / SQL

---

## Outcome
This project provided actionable insights into layoffs by company, industry, country, and year.  
It also strengthened practical SQL skills, particularly in **aggregation, window functions, CTEs, and ranking**, demonstrating real-world EDA workflows on messy datasets.
