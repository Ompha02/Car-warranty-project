-- Total claims and total cost by model
SELECT model, COUNT(*) AS total_claims, SUM(claim_cost) AS total_cost
FROM car_data
GROUP BY model
ORDER BY total_cost DESC;

-- Average claim cost by region
SELECT region, COUNT(*) AS total_claims, AVG(claim_cost) AS avg_cost
FROM car_data
GROUP BY region
ORDER BY avg_cost DESC;

-- Claims per month
SELECT claim_month, COUNT(*) AS total_claims
FROM car_data
GROUP BY claim_month
ORDER BY claim_month
