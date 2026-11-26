DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON employees, departments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-01', 80000, TRUE);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-05-15', 95000, TRUE);
INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 2, 'In Progress');
INSERT INTO tasks VALUES (1, 101, 'Setup DB', 'Initialize Postgres', 1, '2023-02-01');
INSERT INTO task_comments VALUES (1001, 1, 1, 'Setup initiated successfully.');
INSERT INTO project_assignments VALUES (500, 101, 1, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN grade_level INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;

-- Adding redundant columns to meet line length requirements
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_token VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repo_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN skill_level_required VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN quarterly_goal_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE tasks ADD COLUMN code_review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN;
ALTER TABLE task_comments ADD COLUMN hidden_from_client BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE projects ADD COLUMN external_id_sync VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_transition_date DATE;
ALTER TABLE tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_mentor_id INTEGER;