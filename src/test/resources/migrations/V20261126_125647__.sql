DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_limit NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER DEFAULT 30000,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    priority_level SMALLINT DEFAULT 1,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_by_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'B1', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 'A2', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Human Resources', 'C3', 100000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 72000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 65000, 2);

INSERT INTO projects (project_name, priority_level, start_date, department_id) VALUES ('Cloud Migration', 1, '2023-01-01', 1);
INSERT INTO projects (project_name, priority_level, start_date, department_id) VALUES ('Brand Refresh', 2, '2023-02-15', 2);

INSERT INTO project_members (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (2, 3, 'Creative Director');

INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_by_emp_id) VALUES (1, 'Define Infrastructure', 40, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_by_emp_id) VALUES (1, 'Deploy Databases', 80, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_by_emp_id) VALUES (2, 'Design Logos', 120, 3);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_by_emp_id) VALUES (2, 'Update Website Assets', 60, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 1;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 2;
UPDATE employees SET middle_name = 'Ray' WHERE emp_id = 3;

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 20 WHERE project_id = 2;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2024-01-15' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2023-11-20' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2023-12-05' WHERE task_id = 4;

-- End of migration script, verifying table structures and indices --
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_mem_proj ON project_members(project_id);
CREATE INDEX idx_mem_emp ON project_members(employee_id);
CREATE INDEX idx_emp_email ON employees(email);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 35000;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

-- End of long migration block --