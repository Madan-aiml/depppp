-- 1. FIND CLASS ID
DO $$
DECLARE
  target_class_id uuid;
BEGIN
  -- Get the ID for '3rd Computer Science'
  SELECT id INTO target_class_id FROM classes WHERE name = '3rd Computer Science';

  -- 2. INSERT STUDENTS
  IF target_class_id IS NOT NULL THEN
    -- Clear existing students for this class to avoid duplicates if re-run
    DELETE FROM students WHERE class_id = target_class_id;

    INSERT INTO students (id, name, class_id, department_name) VALUES
    ('23BSC001', 'ABINAYA', target_class_id, 'Computer Science'),
    ('23BSC002', 'ABISHEK R', target_class_id, 'Computer Science'),
    ('23BSC003', 'ADHI.R', target_class_id, 'Computer Science'),
    ('23BSC004', 'AKSHAYA', target_class_id, 'Computer Science'),
    ('23BSC005', 'ALLEN MELKIYA', target_class_id, 'Computer Science'),
    ('23BSC006', 'ANEESHA', target_class_id, 'Computer Science'),
    ('23BSC008', 'CHARULATHA', target_class_id, 'Computer Science'),
    ('23BSC009', 'DEVADARSHINI.M', target_class_id, 'Computer Science'),
    ('23BSC010', 'DEVIKA', target_class_id, 'Computer Science'),
    ('23BSC011', 'DHANAPRIYA', target_class_id, 'Computer Science'),
    ('23BSC012', 'DINESH KUMAR', target_class_id, 'Computer Science'),
    ('23BSC013', 'DINESH.S', target_class_id, 'Computer Science'),
    ('23BSC014', 'GOKILA', target_class_id, 'Computer Science'),
    ('23BSC015', 'GOWTHAM', target_class_id, 'Computer Science'),
    ('23BSC017', 'IRFAN KHAN', target_class_id, 'Computer Science'),
    ('23BSC018', 'JANANI', target_class_id, 'Computer Science'),
    ('23BSC019', 'JEEVITHA', target_class_id, 'Computer Science'),
    ('23BSC021', 'KAMALI SRI', target_class_id, 'Computer Science'),
    ('23BSC023', 'KATHIR', target_class_id, 'Computer Science'),
    ('23BSC024', 'KATHIRESAN', target_class_id, 'Computer Science'),
    ('23BSC025', 'KIRUBHAKARAN', target_class_id, 'Computer Science'),
    ('23BSC026', 'MADAN', target_class_id, 'Computer Science'),
    ('23BSC027', 'MAHA', target_class_id, 'Computer Science'),
    ('23BSC028', 'MEENA', target_class_id, 'Computer Science'),
    ('23BSC029', 'MOHAN', target_class_id, 'Computer Science'),
    ('23BSC030', 'MUKESH', target_class_id, 'Computer Science'),
    ('23BSC031', 'MUTHURAMAN', target_class_id, 'Computer Science'),
    ('23BSC032', 'NAGALAKSHMI', target_class_id, 'Computer Science'),
    ('23BSC033', 'NARMITHA', target_class_id, 'Computer Science'),
    ('23BSC034', 'NAVEEN PRASANTH', target_class_id, 'Computer Science'),
    ('23BSC036', 'PRANAV VINAYAK', target_class_id, 'Computer Science'),
    ('23BSC037', 'PRANESH', target_class_id, 'Computer Science'),
    ('23BSC039', 'PRAVEEN', target_class_id, 'Computer Science'),
    ('23BSC040', 'PRAVEENKUMAR', target_class_id, 'Computer Science'),
    ('23BSC041', 'PRIYATHARSHINI S', target_class_id, 'Computer Science'),
    ('23BSC042', 'RAGHUSHANKAR', target_class_id, 'Computer Science'),
    ('23BSC043', 'RAJKUMAR.M', target_class_id, 'Computer Science'),
    ('23BSC044', 'RANGANAYAKI.M', target_class_id, 'Computer Science'),
    ('23BSC045', 'RITHANYA', target_class_id, 'Computer Science'),
    ('23BSC046', 'SANJAY RAGAVENDERA', target_class_id, 'Computer Science'),
    ('23BSC047', 'SANJAY', target_class_id, 'Computer Science'),
    ('23BSC048', 'SARAN', target_class_id, 'Computer Science'),
    ('23BSC049', 'SASI', target_class_id, 'Computer Science'),
    ('23BSC050', 'SREEVIDHYA', target_class_id, 'Computer Science'),
    ('23BSC051', 'SWETHA.P', target_class_id, 'Computer Science'),
    ('23BSC052', 'TAMILSELVAN', target_class_id, 'Computer Science'),
    ('23BSC053', 'THAMINI', target_class_id, 'Computer Science'),
    ('23BSC054', 'VANITHA.M', target_class_id, 'Computer Science'),
    ('23BSC055', 'VASUKI.N', target_class_id, 'Computer Science'),
    ('23BSC056', 'VENKADESHKUMAR.V', target_class_id, 'Computer Science'),
    ('23BSC057', 'VINITHA V', target_class_id, 'Computer Science'),
    ('23BSC058', 'VISNU', target_class_id, 'Computer Science'),
    ('23BSC059', 'YUVASRITHA', target_class_id, 'Computer Science'),
    ('23BSC060', 'ZUBERABANU', target_class_id, 'Computer Science');
  END IF;
END $$;
