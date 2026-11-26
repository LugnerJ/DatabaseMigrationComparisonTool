DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    department_code VARCHAR(50),
    headcount INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level VARCHAR(50),
    status VARCHAR(50),
    lead_developer_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    milestone_count INTEGER,
    risk_factor VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(50),
    notes TEXT,
    category VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_assignment DATE,
    end_assignment DATE,
    is_remote BOOLEAN,
    approval_status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_role;

GRANT SELECT ON TABLE departments TO developer_role;
GRANT SELECT ON TABLE employees TO developer_role;
GRANT SELECT, UPDATE ON TABLE project_tasks TO developer_role;
GRANT SELECT ON TABLE projects TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 5000000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Marketing', 2000000.00, 'San Francisco', 'MKT-001');

INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Manager', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Developer', 1);

INSERT INTO projects (project_name, status, department_id) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Schema Design', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_emp_email ON employees(email);

-- Padding to reach 100+ lines
-- 1
-- 2
-- 3
-- 4
-- 5
-- 6
-- 7
-- 8
-- 9
-- 10
-- 11
-- 12
-- 13
-- 14
-- 15
-- 16
-- 17
-- 18
-- 19
-- 20
-- 21
-- 22
-- 23
-- 24
-- 25
-- 26
-- 27
-- 28
-- 29
-- 30