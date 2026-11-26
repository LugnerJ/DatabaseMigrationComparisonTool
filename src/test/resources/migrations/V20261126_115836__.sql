DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE junior_dev;
CREATE ROLE intern_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER
);

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Manager');
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'in-progress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Import', 40);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, UPDATE (is_completed, actual_hours) ON project_tasks TO junior_dev;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO dev_user_01;
GRANT junior_dev TO dev_user_02;
GRANT intern_user TO intern_user_01;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 30000.00;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 10000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'not-started';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_mem_proj ON project_members(project_id);
CREATE INDEX idx_mem_emp ON project_members(employee_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);

UPDATE employees SET salary = 75000.00 WHERE job_title = 'Senior Engineer';
UPDATE departments SET budget = 750000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET status = 'active' WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET priority_level = 1 WHERE task_name = 'Schema Design';

DELETE FROM project_tasks WHERE actual_hours IS NULL AND due_date < '2023-01-01';
DELETE FROM project_members WHERE assigned_at < '2022-01-01';

ANALYZE employees;
ANALYZE departments;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members;