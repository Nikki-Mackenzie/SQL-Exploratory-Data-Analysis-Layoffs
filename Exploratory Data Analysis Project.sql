-- Exploratory Data Analysis
--Objective: Explore trends in layoffs across companies,
-- industries, countries, and time using SQL.

--1.Initial Data Exploration
SELECT *
FROM layoffs_staging2;

--2.Basic Statistics
--Maximum layoffs recorded and maximum percentage laid off
SELECT MAX(total_laid_off),MAX(percentage_laid_off)
FROM layoffs_staging2;

--3.Identify companies where 100% of employees were laid off
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off=1
ORDER BY total_laid_off DESC;

-- 4.Identify companies with the highest layoffs
SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

--5.Determine the time span of the dataset
SELECT MIN(`date`),MAX(`date`)
FROM layoffs_staging2;

-- 6.Determine which industries were most affected
SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

 -- 7. Analyze layoffs distribution across countries
SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

--8. Observe layoffs across different years
SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

-- 9.Examine layoffs across company funding stages
SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

--10. Identify how layoffs progressed over time
SELECT SUBSTRING(`date`,1,7) AS `MONTH`,SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC;
 
 
 WITH Rolling_total AS
 (
SELECT SUBSTRING(`date`,1,7) AS `MONTH`,SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`,total_off,SUM(total_off) OVER (ORDER BY `MONTH`) AS rolling_total
FROM Rolling_total



-- Ranking Companies by Layoffs

--11.Aggregate layoffs per company per year
SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company,YEAR(`date`)
ORDER BY 3 DESC;


--  Use CTEs and DENSE_RANK to rank companies
-- based on layoffs for each year
WITH Company_year (Company,Years,total_laid_off) AS
(
SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company,YEAR(`date`)
), Company_Year_Rank AS    ##CREATING RANK AS ANOTHER CTE
(
SELECT*,
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_year
WHERE years IS NOT NULL
)
 -- Filter for the Top 5 companies with the most layoffs per year
SELECT *
FROM Company_Year_Rank
WHERE Ranking <=5;  #looking at top 5 rankings
