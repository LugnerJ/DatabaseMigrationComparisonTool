DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    deadline DATE,
    priority SMALLINT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    hours_estimated FLOAT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2022-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, '2021-06-01');
INSERT INTO projects (name, description, deadline, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2024-12-31', 1);
INSERT INTO projects (name, description, deadline, priority) VALUES ('UI Redesign', 'Update user dashboard interface', '2024-06-30', 2);
INSERT INTO tasks (project_id, title, assigned_to, status, hours_estimated) VALUES (1, 'Database Schema Setup', 1, 'In Progress', 20.0);
INSERT INTO tasks (project_id, title, assigned_to, status, hours_estimated) VALUES (1, 'API Integration', 2, 'Open', 40.0);
INSERT INTO task_comments (task_id, comment_text, author_id, posted_at) VALUES (1, 'Initial schema defined', 1, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 1, 'Lead Developer', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (2, 2, 'UX Designer', '2024-01-05');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating FLOAT;
ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN priority TYPE INTEGER;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_score FLOAT;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_spent FLOAT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE departments ADD COLUMN iso_country_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);