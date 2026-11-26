DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_user_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE db_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;

GRANT manager_role TO db_user_admin;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Design', 'Building B', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building E', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('David', 'Davis', 'david@company.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Eve', 'Evans', 'eve@company.com', 55000, 3);

INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Alpha', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Beta', '2023-02-01', 'Planned', 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Gamma', '2023-03-01', 'Completed', 4);

INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'Database Schema', 'Design tables', 1, '2023-05-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'API Setup', 'Build REST endpoints', 2, '2023-06-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (2, 'Wireframes', 'Create UI sketches', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (3, 'Deployment', 'Release to staging', 3, '2023-08-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (3, 4, 'Manager');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE location = 'Building A';
UPDATE project_tasks SET priority = 0 WHERE is_completed = TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_emp ON project_members(emp_id);
CREATE INDEX idx_member_proj ON project_members(project_id);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

UPDATE projects SET priority_level = 1 WHERE status = 'Active';
UPDATE projects SET priority_level = 2 WHERE status = 'Planned';
UPDATE projects SET priority_level = 3 WHERE status = 'Completed';

UPDATE departments SET internal_code = 'ENG001' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'DES001' WHERE dept_name = 'Design';
UPDATE departments SET internal_code = 'HR001' WHERE dept_name = 'HR';
UPDATE departments SET internal_code = 'SAL001' WHERE dept_name = 'Sales';
UPDATE departments SET internal_code = 'MKT001' WHERE dept_name = 'Marketing';

UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 120 WHERE priority = 3;

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Frank', 'Foster', 'frank@company.com', 45000, 4);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Grace', 'Green', 'grace@company.com', 50000, 5);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Hank', 'Hill', 'hank@company.com', 55000, 2);

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);

UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 2;
UPDATE departments SET manager_id = 5 WHERE dept_id = 3;

ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planned';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;

INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 5, 'QA');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 6, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (3, 7, 'Designer');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;