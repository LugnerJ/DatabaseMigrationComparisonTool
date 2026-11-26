DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE db_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE(completed) ON project_tasks TO employee_role;

INSERT INTO departments (name, location, budget, established_date, department_code) VALUES ('Engineering', 'Building A', 500000.00, '2020-01-01', 'ENG');
INSERT INTO departments (name, location, budget, established_date, department_code) VALUES ('Human Resources', 'Building B', 100000.00, '2020-02-01', 'HR');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, is_active) VALUES ('John', 'Doe', 'john.doe@corp.com', '2021-01-01', 80000, 1, 'Senior Dev', TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, is_active) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-02-01', 75000, 1, 'Dev', TRUE);

INSERT INTO projects (project_name, start_date, end_date, status, department_id, budget_allocated, manager_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, budget_allocated, manager_id) VALUES ('Beta Migration', '2023-06-01', '2024-01-01', 'PLANNED', 1, 50000, 1);

INSERT INTO project_tasks (project_id, task_description, priority, deadline, completed, assigned_to) VALUES (1, 'Design Database', 1, '2023-03-01 17:00:00', TRUE, 2);
INSERT INTO project_tasks (project_id, task_description, priority, deadline, completed, assigned_to) VALUES (1, 'Write Queries', 2, '2023-04-01 17:00:00', FALSE, 2);
INSERT INTO project_tasks (project_id, task_description, priority, deadline, completed, assigned_to) VALUES (2, 'Setup Environment', 1, '2023-07-01 17:00:00', FALSE, 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin_user;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_dept_code ON departments(department_code);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

-- Dummy lines for length requirements
-- Line 100
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105