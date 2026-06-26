# sql-practice

A learning journal of SQL problems I worked through on [DataLemur](https://datalemur.com/), organised by the main concept each one exercises. Problem statements are restated in my own words; each file links back to the original. Solutions are mine — written, not copied — so expect the occasional alternate approach noted inline.

**31 problems** · PostgreSQL · schemas follow each problem's source page.

## Index

### Window functions (8)

| Problem | Also uses | Solution |
|---|---|---|
| FAANG Stock Min-Max (Part 1) | aggregation, conditional-logic, ctes, date-and-string, subqueries | [`faang-stock-min-max-part-1.sql`](window-functions/faang-stock-min-max-part-1.sql) |
| Highest-Grossing Items | aggregation, ctes, subqueries | [`highest-grossing-items.sql`](window-functions/highest-grossing-items.sql) |
| Odd and Even Measurements | aggregation, conditional-logic, ctes, date-and-string, subqueries | [`odd-and-even-measurements.sql`](window-functions/odd-and-even-measurements.sql) |
| Second Highest Salary | subqueries | [`second-highest-salary.sql`](window-functions/second-highest-salary.sql) |
| Swapped Food Delivery | conditional-logic, ctes, subqueries | [`swapped-food-delivery.sql`](window-functions/swapped-food-delivery.sql) |
| Top Three Salaries | ctes, joins, subqueries | [`top-three-salaries.sql`](window-functions/top-three-salaries.sql) |
| Tweets' Rolling Averages | aggregation, date-and-string | [`tweets-rolling-averages.sql`](window-functions/tweets-rolling-averages.sql) |
| User's Third Transaction | ctes, subqueries | [`users-third-transaction.sql`](window-functions/users-third-transaction.sql) |

### CTEs (5)

| Problem | Also uses | Solution |
|---|---|---|
| Histogram of Tweets | aggregation, subqueries | [`histogram-of-tweets.sql`](ctes/histogram-of-tweets.sql) |
| IBM db2 Product Analytics | aggregation, joins, subqueries | [`ibm-db2-product-analytics.sql`](ctes/ibm-db2-product-analytics.sql) |
| Patient Support Analysis (Part 1) | aggregation, subqueries | [`patient-support-analysis-part-1.sql`](ctes/patient-support-analysis-part-1.sql) |
| Pharmacy Analytics (Part 2) | aggregation, subqueries | [`pharmacy-analytics-part-2.sql`](ctes/pharmacy-analytics-part-2.sql) |
| Sending vs. Opening Snaps | aggregation, conditional-logic, joins, subqueries | [`sending-vs-opening-snaps.sql`](ctes/sending-vs-opening-snaps.sql) |

### Subqueries (4)

| Problem | Also uses | Solution |
|---|---|---|
| App Click-through Rate (CTR) | aggregation, joins | [`app-click-through-rate-ctr.sql`](subqueries/app-click-through-rate-ctr.sql) |
| Duplicate Job Listings | aggregation | [`duplicate-job-listings.sql`](subqueries/duplicate-job-listings.sql) |
| Laptop vs. Mobile Viewership | aggregation | [`laptop-vs-mobile-viewership.sql`](subqueries/laptop-vs-mobile-viewership.sql) |
| Signup Activation Rate | aggregation, conditional-logic, joins | [`signup-activation-rate.sql`](subqueries/signup-activation-rate.sql) |

### Joins (5)

| Problem | Also uses | Solution |
|---|---|---|
| Cities With Completed Trades | aggregation | [`cities-with-completed-trades.sql`](joins/cities-with-completed-trades.sql) |
| Page With No Likes | — | [`page-with-no-likes.sql`](joins/page-with-no-likes.sql) |
| Second Day Confirmation | date-and-string | [`second-day-confirmation.sql`](joins/second-day-confirmation.sql) |
| Supercloud Customer | aggregation | [`supercloud-customer.sql`](joins/supercloud-customer.sql) |
| Well Paid Employees | — | [`well-paid-employees.sql`](joins/well-paid-employees.sql) |

### Aggregation (7)

| Problem | Also uses | Solution |
|---|---|---|
| Average Post Hiatus (Part 1) | date-and-string | [`average-post-hiatus-part-1.sql`](aggregation/average-post-hiatus-part-1.sql) |
| Average Review Ratings | — | [`average-review-ratings.sql`](aggregation/average-review-ratings.sql) |
| Cards issued Difference | — | [`cards-issued-difference.sql`](aggregation/cards-issued-difference.sql) |
| Compressed Mean | — | [`compressed-mean.sql`](aggregation/compressed-mean.sql) |
| Data Science Skills | — | [`data-science-skills.sql`](aggregation/data-science-skills.sql) |
| Pharmacy Analytics (Part 3) | — | [`pharmacy-analytics-part-3.sql`](aggregation/pharmacy-analytics-part-3.sql) |
| Teams Power Users | — | [`teams-power-users.sql`](aggregation/teams-power-users.sql) |

### Basics (2)

| Problem | Also uses | Solution |
|---|---|---|
| Pharmacy Analytics (Part 1) | — | [`pharmacy-analytics-part-1.sql`](basics/pharmacy-analytics-part-1.sql) |
| Unfinished Parts | — | [`unfinished-parts.sql`](basics/unfinished-parts.sql) |

---

*Concept tags are layered: a problem is filed under its headline skill and tagged with the rest. A query using a window function inside a CTE lives in `window-functions/` and is tagged `ctes`.*
