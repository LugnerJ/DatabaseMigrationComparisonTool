DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10', 70000, 'Active');

INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Cloud Migration', 'Move all servers to AWS', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Brand Refresh', 'Update corporate identity', '2024-02-01', '2024-06-30', 2, 3);

INSERT INTO tasks (proj_id, title, description, due_date, is_completed, assigned_to) VALUES (1, 'Setup VPC', 'Configure network', '2024-02-15', TRUE, 1);
INSERT INTO tasks (proj_id, title, description, due_date, is_completed, assigned_to) VALUES (1, 'Database Export', 'Export legacy DB', '2024-03-01', FALSE, 2);
INSERT INTO tasks (proj_id, title, description, due_date, is_completed, assigned_to) VALUES (2, 'Logo Design', 'Design new vector logo', '2024-04-01', FALSE, 3);

INSERT INTO task_comments (task_id, emp_id, content) VALUES (1, 1, 'VPC configuration complete.');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (2, 2, 'Starting the export process today.');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (3, 3, 'First draft of logo submitted.');

INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 2, 'DB Engineer');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 3, 'Design Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_assignments ADD COLUMN last_reviewed_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN work_percentage INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN zone_id VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE departments ADD COLUMN safety_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN goal_summary TEXT;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN start_time TIME;
ALTER TABLE employees ADD COLUMN skill_set TEXT[];
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN end_time TIME;
ALTER TABLE employees ADD COLUMN language_skills TEXT[];
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN campus_id VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN browser_info VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_management_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN public_display BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN source_repository VARCHAR(200);
ALTER TABLE departments ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN flagged_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50)