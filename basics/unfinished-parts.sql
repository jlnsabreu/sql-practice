-- Unfinished Parts
-- List parts that have started assembly but have no finish date yet.
-- Concepts: basics
-- Source: DataLemur (https://datalemur.com/questions/tesla-unfinished-parts)

SELECT part, assembly_step FROM parts_assembly
WHERE finish_date IS NULL;
