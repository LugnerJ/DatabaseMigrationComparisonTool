DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(500) NOT NULL,
    deadline DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON companies TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO companies (name, tax_id) VALUES ('Global Tech Corp', 'TX123456');
INSERT INTO departments (company_id, name, budget, location) VALUES (1, 'Engineering', 500000, 'Berlin');
INSERT INTO departments (company_id, name, budget, location) VALUES (1, 'Marketing', 200000, 'New York');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@tech.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@tech.com', 92000);
INSERT INTO projects (department_id, title, deadline, priority) VALUES (1, 'Cloud Migration', '2025-12-31', 3);
INSERT INTO project_tasks (project_id, description, status, estimated_hours, assigned_to) VALUES (1, 'Setup Kubernetes', 'Pending', 40, 1);
INSERT INTO project_tasks (project_id, description, status, estimated_hours, assigned_to) VALUES (1, 'Configure Database', 'In Progress', 20, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN headquarters_city VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage SMALLINT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE employees ALTER COLUMN internal_rank SET DEFAULT 'Junior';
ALTER TABLE companies ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN difficulty_level SET DEFAULT 'Medium';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Backlog';

INSERT INTO companies (name, tax_id, website_url, headquarters_city) VALUES ('Logistics Pros', 'TX998877', 'https://logistics.example.com', 'London');
INSERT INTO departments (company_id, name, budget, location, description) VALUES (2, 'Operations', 750000, 'London', 'Handling global shipping');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number, internal_rank) VALUES (2, 'Alice', 'Wonder', 'alice.w@logistics.com', 95000, '111-222-3333', 'Senior');
INSERT INTO projects (department_id, title, deadline, priority, budget_estimate, progress_percentage) VALUES (2, 'Fleet Update', '2026-06-30', 2, 150000, 10);
INSERT INTO project_tasks (project_id, description, status, estimated_hours, assigned_to, due_date, difficulty_level) VALUES (2, 'Procure New Vehicles', 'Backlog', 100, 3, '2025-05-01', 'High');
INSERT INTO project_tasks (project_id, description, status, estimated_hours, assigned_to, due_date, difficulty_level) VALUES (2, 'Fleet Audit', 'In Progress', 50, 3, '2025-04-15', 'Medium');