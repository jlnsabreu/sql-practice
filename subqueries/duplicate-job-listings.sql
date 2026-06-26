-- Duplicate Job Listings
-- Count companies that posted duplicate listings (same title and
-- description).
-- Concepts: aggregation, subqueries
-- Source: DataLemur (https://datalemur.com/questions/duplicate-job-listings)

SELECT COUNT(*) as duplicate_companies FROM (SELECT company_id FROM job_listings
GROUP BY company_id, title, description
HAVING count(job_id)>1) AS companies;
