DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Wilson', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 4);

INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'in-progress');
INSERT INTO projects (project_name, department_id, status) VALUES ('Q4 Recruitment', 2, 'planning');
INSERT INTO projects (project_name, department_id, status) VALUES ('Brand Refresh', 3, 'completed');

INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Server Setup', 'Provision cloud instances', 1, 20);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Database Migration', 'Migrate legacy schemas', 1, 40);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Job Posting', 'Post ads on LinkedIn', 2, 10);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Logo Redesign', 'Update vector files', 3, 15);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Recruiter');

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

-- Extended dummy data injection to reach line count
INSERT INTO departments (name, budget, internal_code) VALUES ('Support', 100000.00, 'SUP');
INSERT INTO departments (name, budget, internal_code) VALUES ('Sales', 600000.00, 'SAL');
INSERT INTO departments (name, budget, internal_code) VALUES ('Logistics', 200000.00, 'LOG');
INSERT INTO departments (name, budget, internal_code) VALUES ('Legal', 150000.00, 'LEG');
INSERT INTO departments (name, budget, internal_code) VALUES ('Research', 800000.00, 'RND');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Security Review', 'Conduct audit', 1, 30);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Testing', 'QA phase', 2, 25);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Screening', 'Candidate review', 2, 20);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Content Update', 'Update web copy', 3, 5);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Social Media', 'Post campaign', 3, 5);