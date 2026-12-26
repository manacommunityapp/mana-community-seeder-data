-- =============================================================================
-- Scenario 04: Education Institution, Academic Year, Branch, Departments, Courses & Students
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id   BIGINT;
    v_admin_id  BIGINT;
    v_inst_id   BIGINT;
    v_branch_id BIGINT;
    v_dept_stem BIGINT;
    v_dept_arts BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and admin user first.';
    END IF;

    -- 1. Institution
    INSERT INTO manacommunity.education_institutions (
        community_id, name, code, institution_type, board, registration_number,
        contact_name, contact_email, contact_phone, address, status, created_by, verified_by, verified_at
    ) VALUES (
        v_comm_id, 'Emperia Community Academy', 'ECA-HYD-01', 'SCHOOL', 'CBSE', 'CBSE-TS-2026-0091',
        'Sunil Kanthala', 'academy@lakshmiemperia.in', '8801357225', 'Clubhouse Block, Miyapur, Hyderabad',
        'VERIFIED', v_admin_id, v_admin_id, NOW()
    ) ON CONFLICT (community_id, code) DO NOTHING;

    SELECT id INTO v_inst_id FROM manacommunity.education_institutions WHERE community_id = v_comm_id AND code = 'ECA-HYD-01';

    -- 2. Academic Year
    INSERT INTO manacommunity.education_academic_years (
        institution_id, community_id, name, starts_on, ends_on, status, created_by
    ) VALUES (
        v_inst_id, v_comm_id, '2026-27', DATE '2026-06-01', DATE '2027-04-30', 'ACTIVE', v_admin_id
    ) ON CONFLICT (institution_id, name) DO NOTHING;

    -- 3. Branch
    INSERT INTO manacommunity.education_branches (
        institution_id, community_id, code, name, address, city, status, created_by
    ) VALUES (
        v_inst_id, v_comm_id, 'MAIN', 'Miyapur Main Campus', 'Lakshmi''s Emperia, Miyapur', 'Hyderabad', 'ACTIVE', v_admin_id
    ) ON CONFLICT (institution_id, code) DO NOTHING;

    SELECT id INTO v_branch_id FROM manacommunity.education_branches WHERE institution_id = v_inst_id AND code = 'MAIN';

    -- 4. Departments
    INSERT INTO manacommunity.education_departments (
        institution_id, community_id, code, name, description, active, created_by
    ) VALUES
        (v_inst_id, v_comm_id, 'STEM', 'Science & Technology', 'Mathematics, Physics, Computer Science and Robotics', true, v_admin_id),
        (v_inst_id, v_comm_id, 'ARTS', 'Arts & Languages',     'English, Music, Fine Arts and Communication', true, v_admin_id)
    ON CONFLICT (institution_id, code) DO NOTHING;

    SELECT id INTO v_dept_stem FROM manacommunity.education_departments WHERE institution_id = v_inst_id AND code = 'STEM';
    SELECT id INTO v_dept_arts FROM manacommunity.education_departments WHERE institution_id = v_inst_id AND code = 'ARTS';

    -- 5. Courses
    INSERT INTO manacommunity.education_courses (
        institution_id, community_id, department_id, code, name, description, grade_level, active, created_by
    ) VALUES
        (v_inst_id, v_comm_id, v_dept_stem, 'MATH-G6', 'Grade 6 Mathematics', 'Foundational arithmetic, geometry, and problem solving', 'Grade 6', true, v_admin_id),
        (v_inst_id, v_comm_id, v_dept_stem, 'CS-JR',   'Junior Coding & Robotics', 'Scratch, Python basics, and Arduino kits', 'Grade 5-8', true, v_admin_id),
        (v_inst_id, v_comm_id, v_dept_arts, 'ENG-G6',  'English Communication', 'Reading comprehension, grammar, and public speaking', 'Grade 6', true, v_admin_id)
    ON CONFLICT (institution_id, code) DO NOTHING;

    -- 6. Students
    INSERT INTO manacommunity.education_students (
        institution_id, community_id, branch_id, admission_number, student_code, given_name, family_name,
        date_of_birth, gender, admission_date, status, email, blood_group, emergency_contact_phone, created_by
    ) VALUES
        (v_inst_id, v_comm_id, v_branch_id, 'ADM-2026-001', 'STU-001', 'Aarav',  'Kamarapu', DATE '2016-04-12', 'MALE',   DATE '2026-06-05', 'ACTIVE', 'aarav.seed@example.com',  'O+',  '9991000001', v_admin_id),
        (v_inst_id, v_comm_id, v_branch_id, 'ADM-2026-002', 'STU-002', 'Riya',   'Reddy',    DATE '2015-09-21', 'FEMALE', DATE '2026-06-05', 'ACTIVE', 'riya.seed@example.com',   'B+',  '9991000002', v_admin_id),
        (v_inst_id, v_comm_id, v_branch_id, 'ADM-2026-003', 'STU-003', 'Vihaan', 'Sharma',   DATE '2016-11-03', 'MALE',   DATE '2026-06-08', 'ACTIVE', 'vihaan.seed@example.com', 'A+',  '9991000011', v_admin_id),
        (v_inst_id, v_comm_id, v_branch_id, 'ADM-2026-004', 'STU-004', 'Ananya', 'Patel',    DATE '2017-01-19', 'FEMALE', DATE '2026-06-10', 'ACTIVE', 'ananya.seed@example.com', 'AB+', '9991000012', v_admin_id),
        (v_inst_id, v_comm_id, v_branch_id, 'ADM-2026-005', 'STU-005', 'Dhruv',  'Kumar',    DATE '2015-07-14', 'MALE',   DATE '2026-06-12', 'APPLIED','dhruv.seed@example.com',  'O-',  '9991000013', v_admin_id)
    ON CONFLICT (institution_id, admission_number) DO NOTHING;
END $$;
