ALTER TABLE token_usage_logs
ADD COLUMN IF NOT EXISTS cached_tokens BIGINT NOT NULL DEFAULT 0;

ALTER TABLE daily_usage_summary
ADD COLUMN IF NOT EXISTS cached_tokens BIGINT NOT NULL DEFAULT 0;

UPDATE token_usage_logs
SET cached_tokens = 0
WHERE cached_tokens IS NULL;

UPDATE daily_usage_summary
SET cached_tokens = 0
WHERE cached_tokens IS NULL;
