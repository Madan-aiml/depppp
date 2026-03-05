-- 1. FIX MISSING COLUMNS
-- The application tries to save 'faculty_id' and 'is_approved', but your screenshot shows they are missing.
ALTER TABLE faculty_registry ADD COLUMN IF NOT EXISTS faculty_id text;
ALTER TABLE faculty_registry ADD COLUMN IF NOT EXISTS is_approved boolean DEFAULT false;

-- 2. FIX PERMISSIONS (ROW LEVEL SECURITY)
-- If RLS is enabled but no policies exist, no one can write data.
-- We will enable RLS and add policies to allow access.

-- Enable RLS on all tables
ALTER TABLE faculty_registry ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance_records ENABLE ROW LEVEL SECURITY;
ALTER TABLE od_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE departments ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedule_requests ENABLE ROW LEVEL SECURITY;

-- Create permissive policies (Allow ALL operations for now to fix "Data not storing")
-- In a real production app, you would restrict these more.

-- Faculty Registry
DROP POLICY IF EXISTS "Enable all access for faculty_registry" ON faculty_registry;
CREATE POLICY "Enable all access for faculty_registry" ON faculty_registry FOR ALL USING (true) WITH CHECK (true);

-- Attendance Sessions
DROP POLICY IF EXISTS "Enable all access for attendance_sessions" ON attendance_sessions;
CREATE POLICY "Enable all access for attendance_sessions" ON attendance_sessions FOR ALL USING (true) WITH CHECK (true);

-- Attendance Records
DROP POLICY IF EXISTS "Enable all access for attendance_records" ON attendance_records;
CREATE POLICY "Enable all access for attendance_records" ON attendance_records FOR ALL USING (true) WITH CHECK (true);

-- OD Requests
DROP POLICY IF EXISTS "Enable all access for od_requests" ON od_requests;
CREATE POLICY "Enable all access for od_requests" ON od_requests FOR ALL USING (true) WITH CHECK (true);

-- Subjects
DROP POLICY IF EXISTS "Enable all access for subjects" ON subjects;
CREATE POLICY "Enable all access for subjects" ON subjects FOR ALL USING (true) WITH CHECK (true);

-- Departments
DROP POLICY IF EXISTS "Enable all access for departments" ON departments;
CREATE POLICY "Enable all access for departments" ON departments FOR ALL USING (true) WITH CHECK (true);

-- Schedule Requests
DROP POLICY IF EXISTS "Enable all access for schedule_requests" ON schedule_requests;
CREATE POLICY "Enable all access for schedule_requests" ON schedule_requests FOR ALL USING (true) WITH CHECK (true);
