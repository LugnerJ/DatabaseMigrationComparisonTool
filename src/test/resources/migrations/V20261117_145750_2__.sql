DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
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
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, UPDATE ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;

GRANT employee_role TO service_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('HR', 'HRD', 'Building B', 100000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 75000, 2);

INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Database Migration', 'Migrate to PG16', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, end_date, department_id, status) VALUES ('Cloud Infrastructure', 'Setup AWS', '2023-06-01', '2024-06-01', 1, 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completed, due_date, estimated_hours) VALUES (1, 'Schema Design', 5, 1, TRUE, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completed, due_date, estimated_hours) VALUES (1, 'Data Migration', 5, 2, FALSE, '2023-11-01', 120);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;

-- Ensure constraints and indexes are stable
CREATE INDEX idx_employee_dept ON employees(department_id);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

-- Final vacuuming of logical cleanup
ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_members;
ANALYZE project_tasks;