DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON project_members TO staff_member;
GRANT SELECT, UPDATE(completed, notes) ON project_tasks TO staff_member;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);

INSERT INTO projects (title, status, lead_id, priority) VALUES ('Core System Refactor', 'active', 1, 10);
INSERT INTO projects (title, status, lead_id, priority) VALUES ('Cloud Migration', 'planned', 2, 8);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Project Lead');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Indexing', 1, '2024-12-01', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'API Documentation', 2, '2024-12-15', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Infrastructure Setup', 2, '2025-01-10', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);

UPDATE employees SET middle_name = 'Middle', phone_number = '555-0101', internal_code = 'EMP-001' WHERE id = 1;
UPDATE employees SET middle_name = 'Anne', phone_number = '555-0102', internal_code = 'EMP-002' WHERE id = 2;
UPDATE employees SET middle_name = 'Marie', phone_number = '555-0103', internal_code = 'EMP-003' WHERE id = 3;

UPDATE projects SET description = 'Rewrite the legacy codebase', budget_estimate = 50000.00, project_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET description = 'Move servers to the cloud', budget_estimate = 75000.00, project_code = 'PROJ-002' WHERE id = 2;

UPDATE departments SET contact_email = 'eng-dept@corp.com' WHERE id = 1;
UPDATE departments SET contact_email = 'hr-dept@corp.com' WHERE id = 2;
UPDATE departments SET contact_email = 'mkt-dept@corp.com' WHERE id = 3;

UPDATE project_tasks SET priority_level = 1, category = 'Backend' WHERE id = 1;
UPDATE project_tasks SET priority_level = 2, category = 'Documentation' WHERE id = 2;
UPDATE project_tasks SET priority_level = 1, category = 'Infrastructure' WHERE id = 3;