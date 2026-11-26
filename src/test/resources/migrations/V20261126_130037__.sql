DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    budget_allocated INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assignee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Product', 'Building A', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 85000, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 5, '2019-11-10', 105000, 'Product Owner');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 4, '2022-06-01', 75000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 3, '2023-01-05', 65000, 'HR Coordinator');

INSERT INTO projects (name, description, start_date, budget_allocated, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2024-01-01', 50000, 'active');
INSERT INTO projects (name, description, start_date, budget_allocated, status) VALUES ('Web App Redesign', 'Update UI/UX', '2024-02-01', 30000, 'planned');
INSERT INTO projects (name, description, start_date, budget_allocated, status) VALUES ('Customer Portal', 'New portal for clients', '2024-03-01', 45000, 'in-progress');

INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, estimated_hours, completed) VALUES (1, 'Design Architecture', 1, '2024-02-15', 40, TRUE);
INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, estimated_hours, completed) VALUES (1, 'Database Migration', 1, '2024-03-01', 80, FALSE);
INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, estimated_hours, completed) VALUES (2, 'Market Research', 2, '2024-02-20', 20, TRUE);
INSERT INTO project_tasks (project_id, task_name, assignee_id, due_date, estimated_hours, completed) VALUES (3, 'Wireframe Prototype', 3, '2024-04-10', 60, FALSE);

INSERT INTO audit_logs (action_type, table_name, executed_by, details) VALUES ('INSERT', 'departments', 'admin', 'Created Engineering department');
INSERT INTO audit_logs (action_type, table_name, executed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added John Doe');
INSERT INTO audit_logs (action_type, table_name, executed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Created Cloud Migration project');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN company_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'SAL-001' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'PRD-001' WHERE name = 'Product';

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 2 WHERE id = 2;
UPDATE projects SET manager_id = 3 WHERE id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE audit_logs SET severity_level = 'LOW';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Account Manager');

UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE id = 2;
UPDATE project_tasks SET priority_level = 1 WHERE id = 3;
UPDATE project_tasks SET priority_level = 3 WHERE id = 4;

DELETE FROM audit_logs WHERE id = 0;

INSERT INTO audit_logs (action_type, table_name, executed_by, details, severity_level) VALUES ('UPDATE', 'employees', 'admin', 'Updated phone numbers', 'MEDIUM');
INSERT INTO audit_logs (action_type, table_name, executed_by, details, severity_level) VALUES ('UPDATE', 'projects', 'admin', 'Updated manager assignments', 'MEDIUM');
INSERT INTO audit_logs (action_type, table_name, executed_by, details, severity_level) VALUES ('UPDATE', 'departments', 'admin', 'Added internal codes', 'LOW');