DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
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
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2023-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2023-02-20', 92000);
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (1, 'Cloud Migration', '2024-01-01', 'Active');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Setup DB', 'Initialize PostgreSQL clusters', 1, '2024-03-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Paris', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 400000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Brown', 'alice@corp.com', '2022-05-10', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Bob', 'White', 'bob@corp.com', '2021-08-12', 75000);
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (2, 'Q1 Campaign', '2024-01-10', 'Planned');
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (4, 'Global Outreach', '2024-02-01', 'Active');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Design Banners', 'Create social media visuals', 2, '2024-04-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Reviewing requirements');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'First draft uploaded');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 4, 'Regional Manager');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100)