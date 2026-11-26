DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(employee_id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments VALUES (1, 'Engineering', 5000000.00, 'Building A', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 2000000.00, 'Building B', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 1000000.00, 'Building C', CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000, TRUE);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 98000, TRUE);
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-07-10', 85000, TRUE);

INSERT INTO projects VALUES (501, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (502, 102, 'AI Chatbot', '2023-06-01', '2024-06-01', 'PLANNING', 2);

INSERT INTO project_members VALUES (501, 101, 'Lead Architect');
INSERT INTO project_members VALUES (501, 102, 'Backend Developer');
INSERT INTO project_members VALUES (502, 102, 'Project Lead');

INSERT INTO project_tasks VALUES (1001, 501, 101, 'Design Database Schema', 'Refactor current legacy database', 40, '2023-02-01', FALSE);
INSERT INTO project_tasks VALUES (1002, 501, 102, 'Setup Microservices', 'Deploy to Kubernetes', 80, '2023-03-15', FALSE);
INSERT INTO project_tasks VALUES (1003, 502, 102, 'Research LLMs', 'Analyze GPT models', 20, '2023-07-01', FALSE);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(1000);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role_description TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(500);