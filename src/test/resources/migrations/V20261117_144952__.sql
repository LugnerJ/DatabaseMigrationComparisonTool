DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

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
    salary NUMERIC(15, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(id)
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
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, '2021-06-10', 2);

INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Brand Refresh', '2023-02-01', '2023-08-30', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');

INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Setup AWS', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Migrate DB', 2, 'Pending', 2);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'New Logo', 1, 'Completed', 3);

ALTER TABLE employees RENAME COLUMN salary TO current_salary;
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO departments (name, location, annual_budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, current_salary, hire_date, department_id) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 60000, '2022-09-01', 4);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

ALTER TABLE project_tasks ADD COLUMN tags TEXT[];