DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Berlin', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'San Francisco', 800000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, '2019-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, '2022-07-12', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 4, '2018-02-28', 85000);

INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Migrate legacy infrastructure to cloud.');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Mobile App', '2023-06-01', '2024-06-01', 2, 'Develop new customer facing mobile app.');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('AI Research', '2023-09-01', '2025-09-01', 3, 'Investigate generative AI possibilities.');

INSERT INTO project_members (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (2, 3, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (3, 5, 'Data Scientist');

INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (1, 'Setup VPC', 'Done', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (1, 'Database Migration', 'In Progress', '2023-05-01', 2);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (2, 'Define UI Wireframes', 'Pending', '2023-07-01', 3);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (3, 'Review Papers', 'Pending', '2023-10-01', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN start_assignment DATE;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN end_assignment DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN compensation_bonus NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_documents_path TEXT;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE project_members ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;