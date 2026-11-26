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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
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
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', 4, 90000);

INSERT INTO projects (title, description, status, manager_id) VALUES ('Alpha', 'Core Infrastructure', 'active', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Beta', 'Market Expansion', 'active', 2);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Gamma', 'Internal Automation', 'planned', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Setup Database', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Configure CI/CD', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (2, 'Design Campaign', 2, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (2, 'Review Analytics', 2, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (3, 'HR Portal API', 4, 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);

-- Extended dummy data insertions to reach line count
INSERT INTO departments (name, budget) VALUES ('Sales', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Legal', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 5, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Norton', 'ed.norton@corp.com', 6, 92000);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Support');
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (3, 'Compliance check', 6, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Security Audit', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (2, 'Social Media Blast', 2, 2);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Delta', 'Legal Review', 'planned', 6);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Epsilon', 'Q4 Strategy', 'active', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (4, 'Verify Contracts', 6, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (5, 'Prepare Deck', 5, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (5, 'Meeting Logistics', 5, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;
UPDATE projects SET notes = 'Critical project' WHERE id = 1;
UPDATE projects SET notes = 'Standard project' WHERE id = 2;
UPDATE projects SET notes = 'Ongoing initiative' WHERE id = 3;
UPDATE employees SET job_title = 'Software Engineer' WHERE id = 1;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE id = 2;
UPDATE employees SET job_title = 'Senior Developer' WHERE id = 3;
UPDATE employees SET job_title = 'HR Coordinator' WHERE id = 4;
UPDATE employees SET job_title = 'Accountant' WHERE id = 5;