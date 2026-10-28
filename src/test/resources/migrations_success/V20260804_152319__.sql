DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'David', 'Davis', 'david@company.com', '2022-06-10', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Eve', 'White', 'eve@company.com', '2023-01-20', 72000);

INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Database Migration', '2023-10-01', '2024-03-31', 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Mobile App Redesign', '2023-11-15', '2024-06-30', 2, 'Planning');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Cloud Infrastructure', '2024-01-01', '2024-12-31', 1, 'Active');

INSERT INTO tasks (project_id, title, description, due_date, assigned_to) VALUES (1, 'Schema Design', 'Define table structures', '2023-10-15', 1);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to) VALUES (1, 'Data Migration Script', 'Create SQL migration scripts', '2023-11-01', 2);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to) VALUES (2, 'UX Research', 'Interview users', '2023-12-01', 3);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to) VALUES (3, 'Security Audit', 'Review cloud security', '2024-02-01', 1);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'First draft completed', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Looks good to me', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Pending external data', 1);

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 2, 'Project Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN arch_decision_record_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_zone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE employees ADD COLUMN base_compensation NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_status BOOLEAN;
ALTER TABLE departments ADD COLUMN corporate_entity VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN original_message TEXT;