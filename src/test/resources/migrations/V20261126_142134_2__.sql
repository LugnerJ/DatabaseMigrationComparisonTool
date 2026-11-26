DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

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
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    assignment_code VARCHAR(50),
    description TEXT,
    allocated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-05-15', 95000);
INSERT INTO projects (title, start_date, deadline, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Cleaning', 2, 2);
INSERT INTO project_assignments (assignment_code, description, allocated_hours) VALUES ('PRJ-001', 'Initial setup and testing', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(2048);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN project_id INTEGER REFERENCES projects(id);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN;

ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_emp_email ON employees(email);

ALTER TABLE departments RENAME COLUMN internal_mail_stop TO mail_station;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN documentation_url TO wiki_link;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE project_members RENAME COLUMN clearance_level TO security_clearance;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planned';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN allocated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_remote SET DEFAULT FALSE;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Active' WHERE id = 1;
UPDATE project_tasks SET priority = 1 WHERE priority IS NULL;
UPDATE departments SET budget = budget + 5000 WHERE name = 'Engineering';
UPDATE project_assignments SET status = 'Active' WHERE assignment_code = 'PRJ-001';

DELETE FROM project_tasks WHERE complexity_score IS NULL AND id > 100;
DELETE FROM project_assignments WHERE status = 'Archived';
DELETE FROM employees WHERE active = FALSE AND hire_date < '2010-01-01';
DELETE FROM projects WHERE status = 'Cancelled';
DELETE FROM departments WHERE id = 999;