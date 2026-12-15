-- Run this once in your FREE Supabase project (SQL Editor -> New Query -> Run)
CREATE TABLE IF NOT EXISTS perfect_space_logs (
  id TEXT PRIMARY KEY,
  log_date DATE NOT NULL,
  property_id TEXT NOT NULL,
  folder_id TEXT NOT NULL,
  slot_id TEXT NOT NULL,
  photo_data TEXT NOT NULL,
  uploaded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  status_tag TEXT,
  is_late BOOLEAN DEFAULT FALSE
);

ALTER TABLE perfect_space_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow staff read upload and 15-day cleanup"
ON perfect_space_logs
FOR ALL
USING (true)
WITH CHECK (true);

CREATE OR REPLACE FUNCTION delete_old_perfect_space_logs()
RETURNS void LANGUAGE sql AS $$
  DELETE FROM perfect_space_logs
  WHERE log_date < CURRENT_DATE - INTERVAL '15 days';
$$;
