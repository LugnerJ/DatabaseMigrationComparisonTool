DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20) DEFAULT 'open'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_projects_dept ON projects(dept_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_emp ON project_tasks(assigned_to);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, 'Lead Dev');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Backend Dev');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'Manager');
INSERT INTO projects (dept_id, title, description, start_date, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1);
INSERT INTO projects (dept_id, title, description, start_date, priority) VALUES (2, 'Annual Campaign', 'Marketing for winter', '2023-06-01', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, details, estimated_hours) VALUES (1, 1, 'Setup VPC', 'Network config', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, details, estimated_hours) VALUES (1, 2, 'DB Migration', 'Move tables', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, details, estimated_hours) VALUES (2, 3, 'Create Ads', 'Visual design', 20);
UPDATE employees SET salary = salary + 5000 WHERE role = 'Lead Dev';
UPDATE projects SET status = 'in-progress' WHERE priority = 1;
INSERT INTO project_members (project_id, emp_id, role_in_project) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_members (project_id, emp_id, role_in_project) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, emp_id, role_in_project) VALUES (2, 3, 'Manager');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE projects SET progress_pct = 10 WHERE title = 'Cloud Migration';
UPDATE project_tasks SET priority_level = 'High' WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_name = 'DB Migration';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN created_by_emp_id INTEGER;
UPDATE projects SET budget_limit = 100000.00;
UPDATE departments SET is_active = TRUE;
UPDATE project_tasks SET created_by_emp_id = 1;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 3 WHERE name = 'Marketing';
UPDATE employees SET emergency_contact = 'None';
UPDATE projects SET documentation_url = 'https://docs.example.com';
UPDATE project_tasks SET review_needed = TRUE WHERE estimated_hours > 30;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
UPDATE projects SET category = 'IT';
UPDATE project_tasks SET tags = 'Infrastructure';
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_hours_weekly INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(50);
UPDATE departments SET region = 'North America';
UPDATE employees SET work_hours_weekly = 40;
UPDATE project_tasks SET milestone = 'Phase 1';
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE projects SET risk_level = 'Low';
UPDATE project_tasks SET complexity_score = 5;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
UPDATE departments SET building_number = 101;
UPDATE employees SET office_number = '101-A';
UPDATE project_tasks SET notes = 'Review requirements';
ALTER TABLE employees ADD COLUMN certification VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail VARCHAR(255);
UPDATE projects SET stakeholder_email = 'stakeholder@company.com';
ALTER TABLE employees ADD COLUMN hire_season VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
UPDATE employees SET hire_season = 'Spring';
UPDATE projects SET phase = 'Planning';
UPDATE project_tasks SET validation_code = 'VALID-001';
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
UPDATE departments SET floor_number = 1;
UPDATE employees SET preferred_name = first_name;