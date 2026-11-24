DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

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
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_salaries (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    base_salary NUMERIC(12, 2),
    bonus NUMERIC(10, 2),
    effective_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON projects TO staff_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(id);
ALTER TABLE employee_salaries ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE employee_salaries ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN project_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', '2023-01-15');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', '2023-02-20');
INSERT INTO projects (title, status, budget_estimate) VALUES ('Cloud Migration', 'IN_PROGRESS', 150000.00);
INSERT INTO projects (title, status, budget_estimate) VALUES ('App Redesign', 'PLANNING', 75000.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Refactor DB', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Update APIs', 2, 60);
INSERT INTO employee_salaries (employee_id, base_salary, effective_date) VALUES (1, 95000.00, '2023-01-15');
INSERT INTO employee_salaries (employee_id, base_salary, effective_date) VALUES (2, 85000.00, '2023-02-20');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

GRANT manager_role TO alice_user;
GRANT staff_role TO bob_user;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_salary_emp ON employee_salaries(employee_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_proj_deadline ON projects(deadline);
CREATE INDEX idx_emp_hire ON employees(hire_date);