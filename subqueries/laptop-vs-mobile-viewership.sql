-- Laptop vs. Mobile Viewership
-- Compare total laptop viewership against combined mobile (tablet + phone)
-- viewership.
-- Concepts: aggregation, subqueries
-- Source: DataLemur (https://datalemur.com/questions/laptop-mobile-viewership)

 SELECT COUNT(device_type) AS laptop_views,
(SELECT COUNT(device_type) AS mobile_views FROM viewership
WHERE device_type LIKE 'phone' OR device_type LIKE 'tablet')
FROM viewership
WHERE device_type LIKE 'laptop';
