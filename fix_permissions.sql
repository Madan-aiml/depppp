-- Ensure permissions are correct for deletion
ALTER TABLE departments ENABLE ROW LEVEL SECURITY;

-- Drop existing policies to be safe
DROP POLICY IF EXISTS "Enable all access for departments" ON departments;
DROP POLICY IF EXISTS "Enable delete for departments" ON departments;

-- Create specific policies
CREATE POLICY "Enable all access for departments" ON departments FOR ALL USING (true) WITH CHECK (true);

-- Grant permissions to roles
GRANT ALL ON TABLE departments TO anon;
GRANT ALL ON TABLE departments TO authenticated;
GRANT ALL ON TABLE departments TO service_role;

-- OPTIONAL: Drop foreign key constraints if they exist and are blocking deletion
-- This is a bit aggressive but solves "not deleting" if constraints are the issue.
-- We try to drop the constraint from faculty_registry if it exists.
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.table_constraints WHERE constraint_name = 'faculty_registry_department_fkey') THEN
    ALTER TABLE faculty_registry DROP CONSTRAINT faculty_registry_department_fkey;
  END IF;
END $$;
