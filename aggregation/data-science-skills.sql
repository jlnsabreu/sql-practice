-- Data Science Skills
-- Find candidates who have all three required skills (Python, Tableau,
-- PostgreSQL), sorted by candidate ID.
-- Concepts: aggregation
-- Source: DataLemur (https://datalemur.com/questions/matching-skills)

SELECT candidate_id FROM candidates
WHERE skill in ('Python', 'PostgreSQL', 'Tableau')
GROUP BY candidate_id
HAVING count(skill) = 3
ORDER BY candidate_id;
