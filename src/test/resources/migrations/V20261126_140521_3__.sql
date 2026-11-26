DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    category VARCHAR(100)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building C', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-10', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alan', 'Turing', 'alan.t@corp.com', '2019-06-20', 120000);

INSERT INTO projects (owner_id, title, description, start_date, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 3);
INSERT INTO projects (owner_id, title, description, start_date, priority) VALUES (2, 'AI Optimization', 'Improve model latency', '2023-02-01', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, complexity_level) VALUES (1, 1, 'Setup VPC', 'Configure network settings', '2023-02-01', 20, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, complexity_level) VALUES (1, 2, 'IAM Policies', 'Define access control', '2023-02-15', 15, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, complexity_level) VALUES (2, 3, 'Data Cleaning', 'Normalize input datasets', '2023-03-01', 40, 8);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'onboarding';

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Suite 100', 300000.00, 'SLS-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Suite 200', 150000.00, 'MKT-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Legal', 'Suite 300', 200000.00, 'LEG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Suite 400', 80000.00, 'HR-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Support', 'Suite 500', 120000.00, 'SUP-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Design', 'Suite 600', 90000.00, 'DSN-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Finance', 'Suite 700', 500000.00, 'FIN-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Product', 'Suite 800', 400000.00, 'PRD-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Security', 'Suite 900', 600000.00, 'SEC-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('DevOps', 'Suite 1000', 350000.00, 'OPS-001');

UPDATE project_tasks SET priority_label = 'High' WHERE complexity_level > 5;
UPDATE project_tasks SET priority_label = 'Medium' WHERE complexity_level BETWEEN 3 AND 5;
UPDATE project_tasks SET priority_label = 'Low' WHERE complexity_level < 3;

ALTER TABLE employees RENAME COLUMN middle_name TO preferred_name;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ALTER COLUMN budget_estimate SET DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');

UPDATE employees SET preferred_name = 'Johnny' WHERE first_name = 'John';
UPDATE employees SET preferred_name = 'Janie' WHERE first_name = 'Jane';
UPDATE employees SET preferred_name = 'Alan' WHERE first_name = 'Alan';

ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 3 WHERE name = 'Research';
UPDATE departments SET manager_id = 2 WHERE name = 'Operations';

ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, complexity_level, priority_label) 
VALUES (2, 2, 'Refactor Base', 'Clean legacy core', '2023-04-01', 50, 9, 'Critical');

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_title ON projects(title);
CREATE INDEX idx_task_due ON project_tasks(due_date);

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks