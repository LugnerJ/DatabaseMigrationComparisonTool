DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE,
    completion_status BOOLEAN
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO departments (name, budget, location_code) VALUES ('Research', 500000, 'US-NY');
INSERT INTO departments (name, budget, location_code) VALUES ('Development', 750000, 'US-CA');
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 300000, 'US-TX');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-03-22', 95000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 85000, 3);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Data Pipeline', 'Automate data flow', '2023-02-01', '2023-08-01', 'Active', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Requirement Analysis', 40, 45, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Infrastructure Setup', 120, 110, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to) VALUES (2, 'Design Phase', 60, 55, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to) VALUES (2, 'Implementation', 200, 180, 2);
INSERT INTO project_assignments (task_id, employee_id, assigned_date, completion_status) VALUES (1, 1, '2023-01-05', TRUE);
INSERT INTO project_assignments (task_id, employee_id, assigned_date, completion_status) VALUES (2, 2, '2023-02-01', FALSE);
INSERT INTO project_assignments (task_id, employee_id, assigned_date, completion_status) VALUES (3, 3, '2023-02-10', FALSE);
INSERT INTO project_assignments (task_id, employee_id, assigned_date, completion_status) VALUES (4, 2, '2023-03-01', FALSE);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Analyst');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50)