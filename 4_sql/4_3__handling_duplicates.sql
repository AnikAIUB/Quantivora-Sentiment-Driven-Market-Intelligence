-- Check duplicates
SELECT source_type, source_id, ticker, COUNT(*) as count
FROM sentiment_scores
GROUP BY source_type, source_id, ticker
HAVING COUNT(*) > 1
ORDER BY count DESC;


-- Delete duplicate sentiment scores, keep only the first one
WITH CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY source_type, source_id, ticker
               ORDER BY score_id
           ) AS row_num
    FROM sentiment_scores
)
DELETE FROM CTE WHERE row_num > 1;



SELECT COUNT(*) AS total_rows FROM sentiment_scores;


-- Add a UNIQUE constraint to sentiment_scores to prevent taking duplicates from ever happening again.
ALTER TABLE sentiment_scores
ADD CONSTRAINT uq_sentiment_source 
UNIQUE (source_type, source_id, ticker);
