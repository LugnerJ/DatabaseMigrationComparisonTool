DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    is_remote BOOLEAN DEFAULT FALSE,
    office_room_number INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name TEXT,
    budget_allocation NUMERIC(15, 2),
    status TEXT,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_employee_id INTEGER REFERENCES employees(id),
    task_name TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    priority TEXT,
    notes TEXT,
    estimated_hours INTEGER
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, UPDATE ON project_tasks TO editor_user;
GRANT SELECT ON projects TO editor_user;
INSERT INTO departments (name, code, budget, location, manager_name) VALUES ('Engineering', 'ENG-01', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (name, code, budget, location, manager_name) VALUES ('Marketing', 'MKT-01', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@company.com', 1, '2023-01-15', 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Roe', 'jroe@company.com', 1, '2023-02-20', 95000, 'Senior Engineer');
INSERT INTO projects (project_name, start_date, end_date, priority_level, client_name, budget_allocation, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'Tech Corp', 100000.00, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, is_completed, completion_percentage, priority, estimated_hours) VALUES (1, 1, 'Refactor Database', '2024-06-01', FALSE, 50, 'High', 40);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN tax_id TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN internal_audit_reference TEXT;
ALTER TABLE projects ADD COLUMN secondary_client TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_code TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN secondary_manager TEXT;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN elevator_access BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archiver_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_link TEXT;
UPDATE departments SET regional_code = 'US-EAST' WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE project_tasks SET completion_percentage = 100, is_completed = TRUE WHERE task_name = 'Refactor Database';
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO editor_user;