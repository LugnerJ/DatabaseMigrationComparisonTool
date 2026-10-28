DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_worker;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON project_members TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;

GRANT manager_role TO alice_admin;
GRANT staff_role TO bob_worker;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 65000.00);

INSERT INTO projects (project_name, department_id, start_date, status, priority) VALUES ('Cloud Migration', 1, '2024-01-01', 'in-progress', 5);
INSERT INTO projects (project_name, department_id, start_date, status, priority) VALUES ('Brand Refresh', 2, '2024-02-01', 'planned', 3);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_name, description, deadline, assigned_employee_id) VALUES (1, 'Database Setup', 'Initialize PostgreSQL 16 cluster', '2024-03-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, deadline, assigned_employee_id) VALUES (1, 'API Design', 'Define REST endpoints', '2024-03-15', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

COMMENT ON TABLE employees IS 'Core employee data including contact and personal details';
COMMENT ON TABLE departments IS 'Company departmental hierarchy and budget allocation';
COMMENT ON TABLE projects IS 'Project tracking and management entity';
COMMENT ON COLUMN employees.salary IS 'Current annual base salary in USD';
COMMENT ON COLUMN projects.priority IS 'Priority scale from 1 to 10';

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_employee ON project_tasks(assigned_employee_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 70000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 68000.00);

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE deadline < '2024-02-01';

DELETE FROM project_tasks WHERE task_name = 'Placeholder Task';