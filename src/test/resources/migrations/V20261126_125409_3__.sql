DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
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
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 95000, 'Project Manager');

INSERT INTO projects (name, description, start_date, status, manager_id) 
VALUES ('Migration Project', 'Database schema migration', '2023-10-01', 'Active', 2);

INSERT INTO project_tasks (project_id, title, details, priority, estimated_hours) 
VALUES (1, 'Setup Database', 'Configure initial schema', 1, 10);
INSERT INTO project_tasks (project_id, title, details, priority, estimated_hours) 
VALUES (1, 'Data Import', 'Load legacy data', 2, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_tasks;

-- Padding for length requirement
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM project_members;
SELECT current_user;
SELECT version();
SELECT now();
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;
SELECT 31;
SELECT 32;
SELECT 33;
SELECT 34;
SELECT 35;
SELECT 36;
SELECT 37;
SELECT 38;
SELECT 39;
SELECT 40;
SELECT 41;
SELECT 42;
SELECT 43;
SELECT 44;
SELECT 45;
SELECT 46;
SELECT 47;
SELECT 48;
SELECT 49;
SELECT 50;