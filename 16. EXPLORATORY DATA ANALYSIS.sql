-- exploratory data analysis

SELECT *
FROM layoffs_staging2;

SELECT max(total_laid_off), max(percentage_laid_off)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off=1
order by funds_raised_millions desc;

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

SELECT min(date), max(date)
FROM layoffs_staging2;

SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

SELECT country, sum(total_laid_off)
FROM layoffs_staging2
group by country
order by 2 desc;

SELECT year(date), sum(total_laid_off)
FROM layoffs_staging2
group by year(date)
order by 1 desc;

SELECT stage, sum(total_laid_off)
FROM layoffs_staging2
group by stage
order by 2 desc;

SELECT substring(date, 1,7) AS MONTH, sum(total_laid_off)
FROM layoffs_staging2
WHERE substring(date, 1,7) IS NOT NULL
GROUP BY MONTH
ORDER BY 1 ASC;

WITH Rolling_Total AS
(
SELECT substring(date, 1,7) AS MONTH, sum(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE substring(date, 1,7) IS NOT NULL
GROUP BY MONTH
ORDER BY 1 ASC
)
SELECT MONTH, total_off, sum(total_off) OVER (ORDER BY month) AS rolling_total
FROM Rolling_Total;

SELECT company, year(date), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, year(date)
ORDER BY 3 DESC;


WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company, year(date), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, year(date)
), Company_Year_Rank as
(SELECT *, 
dense_rank() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5; 