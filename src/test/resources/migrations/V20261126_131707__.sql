DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title)
VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000, '2020-01-15', 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title)
VALUES (1, 'Bob', 'Jones', 'bob@example.com', 80000, '2021-03-10', 'Junior Developer');

INSERT INTO projects (name, manager_id, budget, start_date, status)
VALUES ('Cloud Migration', 1, 500000, '2023-06-01', 'In Progress');

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours)
VALUES (1, 'Setup VPC', 'Configure network architecture', 1, '2023-07-01', 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours)
VALUES (1, 'DB Setup', 'Migrate production database', 2, '2023-07-15', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_code ON departments(code);

GRANT manager_role TO junior_dev;

INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Design', 'DES');

INSERT INTO projects (name, manager_id, budget, start_date, status) VALUES ('Q3 Audit', 1, 10000, '2023-09-01', 'Planned');
INSERT INTO projects (name, manager_id, budget, start_date, status) VALUES ('Product Launch', 1, 250000, '2023-10-01', 'Planned');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1 AND end_date < CURRENT_DATE;

DELETE FROM project_tasks WHERE estimated_hours < 5;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Draft';

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;