-- 1. Ensure Departments Exist
INSERT INTO departments (name) VALUES 
('Computer Science'), ('AIML'), ('Information Technology'), ('B.Com CA'),
('B.Com IT'), ('BBA CA'), ('Hotel Management'), ('B.Com PA')
ON CONFLICT (name) DO NOTHING;

-- 2. Ensure Classes Exist
DO $$
DECLARE
  dept_rec RECORD;
  year_prefix text;
  class_name text;
BEGIN
  FOR dept_rec IN SELECT name FROM departments LOOP
    FOR year_prefix IN SELECT unnest(ARRAY['1st', '2nd', '3rd']) LOOP
      class_name := year_prefix || ' ' || dept_rec.name;
      INSERT INTO classes (name, department_name) 
      VALUES (class_name, dept_rec.name)
      ON CONFLICT (name, department_name) DO NOTHING;
    END LOOP;
  END LOOP;
END $$;

-- 3. Populate Dummy Students (60 per class)
DO $$
DECLARE
  cls RECORD;
  i integer;
  student_count integer;
BEGIN
  FOR cls IN SELECT id, name, department_name FROM classes LOOP
    
    -- Special handling for '3rd Computer Science'
    -- If it already has students (from your manual list), we SKIP it.
    -- If it is empty, we fill it with dummy names.
    SELECT count(*) INTO student_count FROM students WHERE class_id = cls.id;
    
    IF cls.name = '3rd Computer Science' AND student_count > 0 THEN
        RAISE NOTICE 'Skipping 3rd Computer Science as it already has data.';
        CONTINUE;
    END IF;

    -- For all other classes (or if 3rd CS is empty), ensure 60 students
    -- We delete existing students for this class to ensure a clean slate of 60
    DELETE FROM students WHERE class_id = cls.id;
    
    FOR i IN 1..60 LOOP
      INSERT INTO students (id, name, class_id, department_name)
      VALUES (
        -- Generate a unique ID: REG_CLASSNAME_NUMBER
        -- e.g., REG_1ST_COMPUTER_SCIENCE_1
        'REG_' || replace(upper(cls.name), ' ', '_') || '_' || i,
        'Student ' || i || ' (' || cls.name || ')',
        cls.id,
        cls.department_name
      );
    END LOOP;
    
  END LOOP;
END $$;
