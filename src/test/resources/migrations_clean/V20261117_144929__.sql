DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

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
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_analyst;
GRANT SELECT ON employees TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-05-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-03-20', 2);

INSERT INTO projects (project_code, title, start_date, manager_id, priority) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_code, title, start_date, manager_id, priority) VALUES ('PRJ-002', 'Website Redesign', '2023-02-01', 2, 2);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');

INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup Kubernetes', '2023-06-01', 2, 40);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Database Schema Design', '2023-06-15', 1, 20);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (2, 'Branding Guidelines', '2023-07-01', 3, 30);

INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'IAM Role Configuration', '2023-06-20', 2, 15);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'VPC Peering', '2023-06-25', 1, 10);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (2, 'User Persona Research', '2023-07-10', 3, 25);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (2, 'Competitor Analysis', '2023-07-15', 3, 20);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Logging Setup', '2023-06-30', 2, 12);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Backup Strategy', '2023-07-05', 1, 18);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (2, 'Drafting Copy', '2023-07-20', 3, 15);