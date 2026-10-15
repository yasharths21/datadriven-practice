SELECT
  UPPER(TRIM(provider)) AS provider,
  ROUND(
    AVG(CASE WHEN strftime('%m', bill_date) = '07' THEN amount END)
  - AVG(CASE WHEN strftime('%m', bill_date) = '01' THEN amount END),
  3) AS amount_change
FROM cloud_costs
WHERE strftime('%m', bill_date) IN ('01', '07')
GROUP BY UPPER(TRIM(provider))
ORDER BY provider;
