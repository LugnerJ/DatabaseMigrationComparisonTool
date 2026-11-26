DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code TEXT
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(employee_id),
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'LON-02');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'HR', 100000.00, 'BER-03');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-10', 1, 105000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (103, 'Bob', 'Johnson', 'bob.j@company.com', '2019-07-22', 2, 80000);
INSERT INTO projects (project_id, project_name, start_date, deadline, department_id, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, deadline, department_id, status) VALUES (502, 'Brand Campaign', '2023-02-15', '2023-09-01', 2, 'PLANNED');
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_employee_id) VALUES (9001, 501, 'Setup Kubernetes Cluster', 1, 101);
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_employee_id) VALUES (9002, 501, 'Refactor Legacy API', 2, 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id, is_internal) VALUES (10001, 9001, 'Initial setup complete', 101, FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id, is_internal) VALUES (10002, 9002, 'Need more time for testing', 102, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_title) VALUES (2001, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_title) VALUES (2002, 501, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_title) VALUES (2003, 502, 103, 'Marketing Manager');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN personal_phone TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;
ALTER TABLE task_comments ADD COLUMN timestamp_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE task_comments ADD COLUMN severity_level TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN qa_status TEXT;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE departments ADD COLUMN office_building_code TEXT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN full_time_commitment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN emergency_contact_number TEXT;
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE projects ADD COLUMN primary_objective TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_plan TEXT;
ALTER TABLE departments ADD COLUMN secondary_location_code TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN signature_block TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip TEXT;
ALTER TABLE departments ADD COLUMN security_level_access INTEGER;
ALTER TABLE tasks ADD COLUMN git_branch_name TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE employees ADD COLUMN password_reset_token TEXT;
ALTER TABLE departments ADD COLUMN inventory_code TEXT;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN contract_type TEXT;
ALTER TABLE employees ADD COLUMN tax_declaration_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN local_time_zone TEXT;
ALTER TABLE tasks ADD COLUMN resolution_code TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN salary_allocation_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN bank_account_iban TEXT;
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE task_comments ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_key_card_id TEXT;
ALTER TABLE employees ADD COLUMN hobby_interest TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop TEXT;
ALTER TABLE tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address_recorded TEXT;
ALTER TABLE project_assignments ADD COLUMN project_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN social_security_id_number TEXT;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE task_comments ADD COLUMN font_style_preference TEXT;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_alert BOOLEAN DEFAULT FALSE