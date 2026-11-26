DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Tokyo', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 92000);

INSERT INTO projects (title, status, department_id) VALUES ('Alpha Phase', 'In Progress', 1);
INSERT INTO projects (title, status, department_id) VALUES ('Beta Migration', 'Planning', 1);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Design', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Legacy Cleanup', 3, 40);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Tester');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Architect');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

-- Extended dummy data insertions to increase length
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Adams', 'eve@company.com', 3, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank@company.com', 1, 99000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Hopper', 'grace@company.com', 1, 120000);
INSERT INTO projects (title, status, department_id) VALUES ('Security Audit', 'Review', 1);
INSERT INTO projects (title, status, department_id) VALUES ('Brand Refresh', 'On Hold', 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Patch Vulns', 1, 50);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Design Mockups', 2, 30);
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Security Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 4, 'Creative Lead');

-- Ensure schema consistency for standard business reporting
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Berlin', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Pym', 'hank@company.com', 4, 110000);
INSERT INTO projects (title, status, department_id) VALUES ('Q4 Reporting', 'Active', 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Audit Accounts', 1, 60);

-- Finalizing database schema operations
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;