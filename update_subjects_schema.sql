-- Add class_id column to subjects table
ALTER TABLE subjects 
ADD COLUMN IF NOT EXISTS class_id uuid REFERENCES classes(id) ON DELETE CASCADE;

-- Optional: Add index for performance
CREATE INDEX IF NOT EXISTS idx_subjects_class_id ON subjects(class_id);
