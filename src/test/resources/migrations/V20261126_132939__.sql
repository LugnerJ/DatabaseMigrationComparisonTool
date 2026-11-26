DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code CHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(255),
    contact_email VARCHAR(255)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at DATE,
    hours_per_week INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255),
    priority_level VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget, established_date, internal_code) VALUES ('Engineering', 'New York', 500000.00, '2020-01-01', 'ENG001');
INSERT INTO departments (name, location, budget, established_date, internal_code) VALUES ('Marketing', 'London', 250000.00, '2020-05-15', 'MKT002');
INSERT INTO departments (name, location, budget, established_date, internal_code) VALUES ('Sales', 'Berlin', 300000.00, '2021-02-10', 'SAL003');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-02-01', 85000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2020-03-15', 92000, 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Brown', 'bob.brown@example.com', '2021-06-01', 65000, 'Coordinator');
INSERT INTO projects (department_id, name, description, start_date, status, priority) VALUES (1, 'Core Migration', 'Database migration project', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (department_id, name, description, start_date, status, priority) VALUES (1, 'Cloud Transition', 'Migrate to cloud', '2023-06-01', 'Planning', 2);
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 1, 'Lead', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 1, 'Schema design', '2023-02-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 2, 'Data import', '2023-02-15', 80);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (2, 2, 'Infrastructure setup', '2023-07-01', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewed_by INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(50);
ALTER TABLE projects ALTER COLUMN priority TYPE INTEGER;
ALTER TABLE project_tasks ALTER COLUMN priority_level TYPE VARCHAR(50);
ALTER TABLE departments ALTER COLUMN internal_code TYPE VARCHAR(20);