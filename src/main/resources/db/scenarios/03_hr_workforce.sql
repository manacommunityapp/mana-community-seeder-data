-- =============================================================================
-- Scenario 03: HR Organization, Departments, Designations, Employees, Attendance & Leave
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id    BIGINT;
    v_org_id     BIGINT;
    v_dept_ops   BIGINT;
    v_dept_fin   BIGINT;
    v_dept_sec   BIGINT;
    v_desig_mgr  BIGINT;
    v_desig_exec BIGINT;
    v_lt_casual  BIGINT;
    v_lt_sick    BIGINT;
    v_emp1       BIGINT;
    v_emp2       BIGINT;
    v_u1 BIGINT; v_u2 BIGINT; v_u3 BIGINT; v_u4 BIGINT; v_u5 BIGINT;
    v_d INT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_u1 FROM manacommunity.app_user WHERE email = 'kskreddy1989@gmail.com' LIMIT 1;
    SELECT id INTO v_u2 FROM manacommunity.app_user WHERE email = 'ramesh@gmail.com' LIMIT 1;
    SELECT id INTO v_u3 FROM manacommunity.app_user WHERE email = 'mady@gmail.com' LIMIT 1;
    SELECT id INTO v_u4 FROM manacommunity.app_user WHERE email = 'amit.kumar@gmail.com' LIMIT 1;
    SELECT id INTO v_u5 FROM manacommunity.app_user WHERE email = 'vikram.singh@gmail.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_u1 IS NULL OR v_u2 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and users first.';
    END IF;

    -- 1. Organization
    SELECT id INTO v_org_id FROM manacommunity.hr_organizations WHERE organization_name = 'Lakshmi Emperia RWA' LIMIT 1;
    IF v_org_id IS NULL THEN
        INSERT INTO manacommunity.hr_organizations (
            community_id, organization_name, organization_type, gst_number, contact_email, contact_phone,
            address, is_active, daily_work_hours, overtime_threshold_minutes, weekly_work_hours, payroll_state_code
        ) VALUES (
            v_comm_id, 'Lakshmi Emperia RWA', 'RWA', '36AABCL9876K1Z2', 'office@lakshmiemperia.in', '8801357225',
            'Miyapur, Hyderabad, Telangana 500049', true, 8, 480, 48, 'TS'
        ) RETURNING id INTO v_org_id;
    END IF;

    -- 2. Departments
    INSERT INTO manacommunity.hr_departments (organization_id, department_name, department_code, is_active) VALUES
        (v_org_id, 'Facility Operations', 'OPS', true),
        (v_org_id, 'Finance & Accounts',  'FIN', true),
        (v_org_id, 'Security & Gate',     'SEC', true),
        (v_org_id, 'Clubhouse & Events',  'CLB', true)
    ON CONFLICT (organization_id, department_name) DO NOTHING;

    SELECT id INTO v_dept_ops FROM manacommunity.hr_departments WHERE organization_id = v_org_id AND department_name = 'Facility Operations';
    SELECT id INTO v_dept_fin FROM manacommunity.hr_departments WHERE organization_id = v_org_id AND department_name = 'Finance & Accounts';
    SELECT id INTO v_dept_sec FROM manacommunity.hr_departments WHERE organization_id = v_org_id AND department_name = 'Security & Gate';

    -- 3. Designations
    IF NOT EXISTS (SELECT 1 FROM manacommunity.hr_designations WHERE organization_id = v_org_id AND designation_name = 'Estate Manager') THEN
        INSERT INTO manacommunity.hr_designations (organization_id, designation_name, level, is_active) VALUES
            (v_org_id, 'Estate Manager',      4, true),
            (v_org_id, 'Accounts Executive',  3, true),
            (v_org_id, 'Security Supervisor', 2, true),
            (v_org_id, 'Maintenance Tech',    1, true);
    END IF;
    SELECT id INTO v_desig_mgr  FROM manacommunity.hr_designations WHERE organization_id = v_org_id AND designation_name = 'Estate Manager' LIMIT 1;
    SELECT id INTO v_desig_exec FROM manacommunity.hr_designations WHERE organization_id = v_org_id AND designation_name = 'Accounts Executive' LIMIT 1;

    -- 4. Leave Types
    IF NOT EXISTS (SELECT 1 FROM manacommunity.hr_leave_types WHERE organization_id = v_org_id AND leave_type_name = 'Casual Leave') THEN
        INSERT INTO manacommunity.hr_leave_types (organization_id, leave_type_name, default_balance, is_paid, is_carry_forward, max_carry_forward, is_active) VALUES
            (v_org_id, 'Casual Leave', 12, true, false, 0, true),
            (v_org_id, 'Sick Leave',   10, true, false, 0, true),
            (v_org_id, 'Earned Leave', 15, true, true, 30, true);
    END IF;
    SELECT id INTO v_lt_casual FROM manacommunity.hr_leave_types WHERE organization_id = v_org_id AND leave_type_name = 'Casual Leave' LIMIT 1;
    SELECT id INTO v_lt_sick   FROM manacommunity.hr_leave_types WHERE organization_id = v_org_id AND leave_type_name = 'Sick Leave' LIMIT 1;

    -- 5. Employees (5 staff members)
    INSERT INTO manacommunity.hr_employees (
        organization_id, department_id, designation_id, mana_user_id, employee_code, first_name, last_name,
        work_email, phone, employment_type, employment_status, joining_date, work_state_code, tax_regime, pf_applicable
    ) VALUES
        (v_org_id, v_dept_ops, v_desig_mgr,  v_u1, 'EMP-LE-001', 'Sunil',  'Kanthala',   'kskreddy1989@gmail.com', '8801357225', 'FULL_TIME', 'ACTIVE', CURRENT_DATE - 500, 'TS', 'NEW', true),
        (v_org_id, v_dept_ops, v_desig_mgr,  v_u2, 'EMP-LE-002', 'Ramesh', 'Korlakunta', 'ramesh@gmail.com',       '9876543210', 'FULL_TIME', 'ACTIVE', CURRENT_DATE - 420, 'TS', 'NEW', true),
        (v_org_id, v_dept_fin, v_desig_exec, v_u3, 'EMP-LE-003', 'Mady',   'Reddy',      'mady@gmail.com',         '9991000005', 'FULL_TIME', 'ACTIVE', CURRENT_DATE - 300, 'TS', 'OLD', true),
        (v_org_id, v_dept_sec, v_desig_exec, v_u4, 'EMP-LE-004', 'Amit',   'Kumar',      'amit.kumar@gmail.com',   '9991000013', 'CONTRACT',  'ACTIVE', CURRENT_DATE - 180, 'TS', 'NEW', false),
        (v_org_id, v_dept_sec, v_desig_exec, v_u5, 'EMP-LE-005', 'Vikram', 'Singh',      'vikram.singh@gmail.com', '9991000015', 'FULL_TIME', 'ACTIVE', CURRENT_DATE - 120, 'TS', 'NEW', true)
    ON CONFLICT (organization_id, employee_code) DO NOTHING;

    SELECT id INTO v_emp1 FROM manacommunity.hr_employees WHERE organization_id = v_org_id AND employee_code = 'EMP-LE-001';
    SELECT id INTO v_emp2 FROM manacommunity.hr_employees WHERE organization_id = v_org_id AND employee_code = 'EMP-LE-002';

    -- 6. Attendance (last 5 weekdays for top 2 employees)
    FOR v_d IN 1..5 LOOP
        INSERT INTO manacommunity.hr_attendance (
            organization_id, employee_id, attendance_date, first_check_in, last_check_out,
            total_work_minutes, attendance_status, remarks
        ) VALUES
            (v_org_id, v_emp1, CURRENT_DATE - v_d, '09:00', '18:00', 480, 'PRESENT', 'Regular shift'),
            (v_org_id, v_emp2, CURRENT_DATE - v_d, '09:15', '18:10', 475, 'PRESENT', 'Regular shift')
        ON CONFLICT (employee_id, attendance_date) DO NOTHING;
    END LOOP;

    -- 7. Leave Requests (2 requests)
    IF NOT EXISTS (SELECT 1 FROM manacommunity.hr_leave_requests WHERE employee_id = v_emp2 AND from_date = CURRENT_DATE + 5) THEN
        INSERT INTO manacommunity.hr_leave_requests (
            organization_id, employee_id, leave_type_id, from_date, to_date, total_days, reason, approval_status
        ) VALUES
            (v_org_id, v_emp2, v_lt_casual, CURRENT_DATE + 5, CURRENT_DATE + 6, 2, 'Family function', 'PENDING'),
            (v_org_id, v_emp1, v_lt_sick,   CURRENT_DATE - 10, CURRENT_DATE - 10, 1, 'Routine medical checkup', 'APPROVED');
    END IF;
END $$;
