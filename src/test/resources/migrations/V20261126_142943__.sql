DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role VARCHAR(100),
    allocation_percentage NUMERIC(5, 2)
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 150000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Finance', 400000.00, 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Full-Time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 2, 'Full-Time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 68000.00, 3, 'Contract');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-06-10', 95000.00, 1, 'Full-Time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (105, 'Edward', 'Norton', 'ed@company.com', '2018-08-30', 70000.00, 4, 'Full-Time');

INSERT INTO projects (project_id, title, start_date, end_date, priority, dept_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, title, start_date, end_date, priority, dept_id) VALUES (502, 'New Brand Launch', '2023-02-01', '2023-08-01', 2, 2);
INSERT INTO projects (project_id, title, start_date, end_date, priority, dept_id) VALUES (503, 'Office Renovation', '2023-05-01', '2023-09-01', 3, 3);
INSERT INTO projects (project_id, title, start_date, end_date, priority, dept_id) VALUES (504, 'CRM Upgrade', '2023-03-01', '2023-10-01', 1, 4);
INSERT INTO projects (project_id, title, start_date, end_date, priority, dept_id) VALUES (505, 'Annual Audit', '2023-09-01', '2023-12-01', 2, 5);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role, allocation_percentage) VALUES (1, 101, 501, '2023-01-05', 'Lead Developer', 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role, allocation_percentage) VALUES (2, 102, 502, '2023-02-05', 'Campaign Manager', 50.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role, allocation_percentage) VALUES (3, 104, 501, '2023-01-05', 'System Architect', 80.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role, allocation_percentage) VALUES (4, 105, 504, '2023-03-05', 'Analyst', 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role, allocation_percentage) VALUES (5, 103, 503, '2023-05-05', 'Coordinator', 40.00);

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (1, 101, '2023-12-01', 5, 'Exceptional performance.', 104);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (2, 102, '2023-12-01', 4, 'Strong work on brand launch.', 101);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (3, 103, '2023-12-01', 3, 'Met expectations.', 101);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (4, 104, '2023-12-01', 5, 'Great architectural oversight.', 101);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (5, 105, '2023-12-01', 4, 'Consistent analytical support.', 104);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN progress_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Full-Time';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN email TO contact_email;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE staff_directory ADD COLUMN department_head_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(200);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE employee_performance ADD COLUMN goals_achieved BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN training_requested TEXT;
ALTER TABLE staff_directory ADD COLUMN home_office_location VARCHAR(200);
ALTER TABLE staff_directory ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN milestone_target VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employee_performance ADD COLUMN career_path_interest VARCHAR(200);
ALTER TABLE employee_performance ADD COLUMN feedback_quality_index NUMERIC(3, 2);
ALTER TABLE staff_directory ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE staff_directory ADD COLUMN emergency_contact_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN manager_signature_id INTEGER;
ALTER TABLE staff_directory ADD COLUMN access_level_id INTEGER;
ALTER TABLE staff_directory ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN daily_hours_requirement NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN offsite_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN development_plan_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN mentoring_id INTEGER;
ALTER TABLE staff_directory ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_directory ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE staff_directory ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN decommissioning_date DATE;
ALTER TABLE project_assignments ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_amount_eligible NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN remote_work_compatibility_index INTEGER;
ALTER TABLE staff_directory ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE staff_directory ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN client_representative_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN remote_status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN proxy_user_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN review_stage_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN completion_timestamp TIMESTAMP;
ALTER TABLE staff_directory ADD COLUMN profile_picture_path VARCHAR(1000);
ALTER TABLE staff_directory ADD COLUMN biometric_id_reference VARCHAR(500);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN compliance_training_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_override_code VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN next_goal_setting_date DATE;
ALTER TABLE employee_performance ADD COLUMN key_achievement_summary TEXT;
ALTER TABLE staff_directory ADD COLUMN emergency_address VARCHAR(500);
ALTER TABLE staff_directory ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_body_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN access_card_serial_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN key_fob_id VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN performance_curve_segment VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN stack_ranking_position INTEGER;
ALTER TABLE staff_directory ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN last_login_ip_address VARCHAR(50);
ALTER TABLE projects ADD COLUMN workflow_template_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN temporary_clearance_date DATE;
ALTER TABLE project_assignments ADD COLUMN restriction_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN compensation_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN base_salary_adjustment_percentage NUMERIC(5, 2)