-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

SELECT
  *,
  mischief_score-previous_day_score as daily_change,
  CASE
  WHEN mischief_score - previous_day_score > 0 THEN 'Increased'
  WHEN mischief_score - previous_day_score < 0 THEN 'Decreased'
  ELSE 'No change'
  END AS behavior_trend
FROM(
  SELECT
  log_date,
  mischief_score,
  LAG(mischief_score) OVER(ORDER BY log_date) AS previous_day_score
  FROM grinch_mischief_log
)t ORDER BY log_date
