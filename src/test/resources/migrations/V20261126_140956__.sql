DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate servers to AWS', 'IN_PROGRESS');
INSERT INTO projects (title, description, status) VALUES ('Website Redesign', 'New frontend design', 'PLANNED');

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup VPC', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Configure IAM', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Backup', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Draft Wireframes', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Client Review', 10);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

COMMENT ON TABLE projects IS 'Main tracking table for company projects';
COMMENT ON COLUMN projects.status IS 'Status could be PLANNED, IN_PROGRESS, COMPLETED, ON_HOLD';

UPDATE projects SET progress_percentage = 0 WHERE status = 'PLANNED';
UPDATE projects SET progress_percentage = 50 WHERE status = 'IN_PROGRESS';

DELETE FROM project_tasks WHERE estimated_hours < 5;

-- Placeholder for additional complexity requirements
SELECT count(*) FROM employees WHERE salary > 80000;
SELECT avg(salary) FROM employees;
SELECT name, budget FROM departments ORDER BY budget DESC;
SELECT t.task_name, p.title FROM project_tasks t JOIN projects p ON t.project_id = p.id;
SELECT e.first_name, e.last_name, d.name FROM employees e LEFT JOIN departments d ON e.department_id = d.id;
SELECT count(id) FROM projects GROUP BY status;
SELECT * FROM employees WHERE is_active = TRUE;
SELECT id, title FROM projects WHERE end_date IS NULL;
SELECT id, task_name FROM project_tasks WHERE is_completed = FALSE;
SELECT sum(budget) FROM departments;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;
SELECT count(distinct department_id) FROM employees;
SELECT * FROM departments LIMIT 10;
SELECT first_name FROM employees WHERE first_name LIKE 'A%';
SELECT last_name FROM employees WHERE last_name LIKE '%n';
SELECT * FROM project_members ORDER BY project_id ASC;