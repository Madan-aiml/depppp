-- 1. REMOVE BLOCKING CONSTRAINTS
-- Foreign keys often prevent deletion. We will drop them to allow you to delete departments.
ALTER TABLE faculty_registry DROP CONSTRAINT IF EXISTS faculty_registry_department_fkey;
ALTER TABLE attendance_sessions DROP CONSTRAINT IF EXISTS attendance_sessions_department_fkey;
ALTER TABLE od_requests DROP CONSTRAINT IF EXISTS od_requests_department_fkey;

-- 2. FIX PERMISSIONS
-- Ensure the policy allows DELETE operations
ALTER TABLE departments ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Enable all access for departments" ON departments;
CREATE POLICY "Enable all access for departments" ON departments FOR ALL USING (true) WITH CHECK (true);

-- 3. VERIFY TABLE STRUCTURE
-- Ensure the table exists and has the correct column
CREATE TABLE IF NOT EXISTS departments (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text UNIQUE NOT NULL
);
