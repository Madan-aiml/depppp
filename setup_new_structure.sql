-- 1. RESET & CLEANUP
-- We are restructuring, so we'll clear existing data to avoid conflicts.
TRUNCATE TABLE departments CASCADE;
-- We need to make sure we don't break foreign keys in other tables if they exist, 
-- but we previously dropped some constraints. We'll recreate tables if needed.

-- 2. CREATE TABLES
CREATE TABLE IF NOT EXISTS departments (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS classes (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  department_name text REFERENCES departments(name) ON DELETE CASCADE,
  UNIQUE(name, department_name)
);

CREATE TABLE IF NOT EXISTS students (
  id text PRIMARY KEY, -- Register Number
  name text NOT NULL,
  class_id uuid REFERENCES classes(id) ON DELETE CASCADE,
  department_name text
);

-- 3. SEED DEPARTMENTS
INSERT INTO departments (name) VALUES 
('Computer Science'),
('AIML'),
('Information Technology'),
('B.Com CA'),
('B.Com IT'),
('BBA CA'),
('Hotel Management'),
('B.Com PA');

-- 4. SEED CLASSES & STUDENTS (PL/pgSQL)
DO $$
DECLARE
  dept_rec RECORD;
  class_id uuid;
  year_prefix text;
  class_name text;
  i integer;
BEGIN
  FOR dept_rec IN SELECT name FROM departments LOOP
    
    -- Create 3 classes for each department
    FOR year_prefix IN SELECT unnest(ARRAY['1st', '2nd', '3rd']) LOOP
      class_name := year_prefix || ' ' || dept_rec.name;
      
      INSERT INTO classes (name, department_name) 
      VALUES (class_name, dept_rec.name)
      RETURNING id INTO class_id;

      -- Seed 60 dummy students for everyone EXCEPT "3rd Computer Science"
      IF NOT (dept_rec.name = 'Computer Science' AND year_prefix = '3rd') THEN
        FOR i IN 1..60 LOOP
          INSERT INTO students (id, name, class_id, department_name)
          VALUES (
            'REG_' || replace(upper(dept_rec.name), ' ', '') || '_' || year_prefix || '_' || i,
            'Student ' || i || ' (' || class_name || ')',
            class_id,
            dept_rec.name
          );
        END LOOP;
      END IF;

    END LOOP;
  END LOOP;
END $$;

-- 5. ENABLE RLS
ALTER TABLE classes ENABLE ROW LEVEL SECURITY;
ALTER TABLE students ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public access for classes" ON classes FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public access for students" ON students FOR ALL USING (true) WITH CHECK (true);
