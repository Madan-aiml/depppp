-- Add new columns to attendance_sessions table to support Class-based attendance
ALTER TABLE attendance_sessions 
ADD COLUMN IF NOT EXISTS class_id uuid,
ADD COLUMN IF NOT EXISTS class_name text,
ADD COLUMN IF NOT EXISTS period text;

-- Optional: Drop old subject columns if you want to clean up, 
-- or just leave them (they will be null for new sessions)
-- ALTER TABLE attendance_sessions DROP COLUMN IF EXISTS subject_id;
-- ALTER TABLE attendance_sessions DROP COLUMN IF EXISTS subject_name;

-- Ensure the new columns are accessible
-- (RLS policies usually cover the whole table, so this might not be needed, but good to be safe)
