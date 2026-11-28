WITH windowed AS (
  SELECT *,
    COUNT(*)    OVER w AS txn_count_24h,
    SUM(amount) OVER w AS total_24h
  FROM txn
  WINDOW w AS (
    PARTITION BY customer_id ORDER BY txn_time
    RANGE BETWEEN INTERVAL 1 DAY PRECEDING AND INTERVAL 1 DAY FOLLOWING)
),
scored AS (
  SELECT *,
    (CASE WHEN amount >= 5000  THEN 30 ELSE 0 END)
  + (CASE WHEN amount >= 10000 THEN 20 ELSE 0 END)
  + (CASE WHEN country IN ('IR','KP','SY','MM','AF') THEN 40 ELSE 0 END)
  + (CASE WHEN txn_count_24h >= 5 AND total_24h >= 5000 THEN 50 ELSE 0 END)
    AS risk_score
  FROM windowed
),
flags AS (
  SELECT *, (amount >= 2500) AS old_alert, (risk_score >= 50) AS new_alert
  FROM scored
)
SELECT 'Old rule: amount >= 2500' AS rule,
  SUM(old_alert::INT) AS alerts,
  SUM((old_alert AND is_suspicious = 0)::INT) AS false_alerts,
  ROUND(100.0 * SUM((old_alert AND is_suspicious = 0)::INT) / SUM(old_alert::INT), 1) AS false_positive_pct,
  ROUND(100.0 * SUM((old_alert AND is_suspicious = 1)::INT) / SUM(is_suspicious), 1) AS detection_pct
FROM flags
UNION ALL
SELECT 'New rule: risk score >= 50',
  SUM(new_alert::INT),
  SUM((new_alert AND is_suspicious = 0)::INT),
  ROUND(100.0 * SUM((new_alert AND is_suspicious = 0)::INT) / SUM(new_alert::INT), 1),
  ROUND(100.0 * SUM((new_alert AND is_suspicious = 1)::INT) / SUM(is_suspicious), 1)
FROM flags
