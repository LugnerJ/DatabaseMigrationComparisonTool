DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_minutes INTEGER,
    note TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE,
    role VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 2500000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 80000, 'Backend Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 75000, 'Marketing Lead');

INSERT INTO projects (name, description, start_date, status, priority, budget_allocated) VALUES ('Migration Project', 'Database migration to Postgres', '2023-01-01', 'Active', 1, 100000);
INSERT INTO projects (name, description, start_date, status, priority, budget_allocated) VALUES ('UI Refresh', 'Update frontend components', '2023-02-01', 'Planning', 2, 50000);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Schema Design', 'Create tables and indexes', '2023-01-15', 40);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'Data Import', 'Write ETL scripts', '2023-01-20', 30);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (2, 3, 'Design Prototype', 'Create wireframes', '2023-02-15', 20);

INSERT INTO task_logs (task_id, duration_minutes, note) VALUES (1, 120, 'Initial setup of project tables');
INSERT INTO task_logs (task_id, duration_minutes, note) VALUES (1, 240, 'Refining index strategy');
INSERT INTO task_logs (task_id, duration_minutes, note) VALUES (2, 60, 'Writing initial migration script');

INSERT INTO project_assignments (project_id, employee_id, assignment_date, role) VALUES (1, 1, '2023-01-01', 'Lead');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role) VALUES (1, 2, '2023-01-05', 'Developer');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role) VALUES (2, 3, '2023-02-01', 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_logs ALTER COLUMN log_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Member';
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15,2);
ALTER TABLE tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10,2);
ALTER TABLE task_logs ALTER COLUMN duration_minutes TYPE NUMERIC(10,2);
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget_allocated TYPE NUMERIC(15,2);
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN role_title SET DEFAULT 'Junior Staff';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN client_name SET DEFAULT 'Internal';
ALTER TABLE tasks ALTER COLUMN description TYPE TEXT;
ALTER TABLE task_logs ALTER COLUMN note TYPE TEXT;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN due_date SET DEFAULT (CURRENT_TIMESTAMP + INTERVAL '7 days');
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'DEPT001';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN end_date SET DEFAULT (CURRENT_DATE + INTERVAL '90 days');
ALTER TABLE tasks ALTER COLUMN is_completed SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE employees ALTER COLUMN active SET NOT NULL;
ALTER TABLE task_logs ALTER COLUMN duration_minutes SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role SET NOT NULL;
ALTER TABLE departments ADD CONSTRAINT budget_positive CHECK (budget >= 0);
ALTER TABLE employees ADD CONSTRAINT salary_positive CHECK (salary >= 0);
ALTER TABLE projects ADD CONSTRAINT budget_positive_p CHECK (budget_allocated >= 0);
ALTER TABLE tasks ADD CONSTRAINT hours_positive CHECK (estimated_hours >= 0);
ALTER TABLE task_logs ADD CONSTRAINT duration_positive CHECK (duration_minutes >= 0);
ALTER TABLE projects ADD CONSTRAINT priority_check CHECK (priority >= 1 AND priority <= 5);
ALTER TABLE tasks ADD CONSTRAINT severity_check CHECK (severity_level >= 1 AND severity_level <= 3);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN role_title SET DATA TYPE VARCHAR(200);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN role SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN internal_code SET DATA TYPE VARCHAR(20);
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 2;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT TRUE;
ALTER TABLE task_logs ALTER COLUMN duration_minutes SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN client_name SET DEFAULT 'External';
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Global';
ALTER TABLE projects ALTER COLUMN end_date SET DEFAULT (CURRENT_DATE + INTERVAL '365 days');
ALTER TABLE tasks ALTER COLUMN due_date SET DEFAULT (CURRENT_TIMESTAMP + INTERVAL '14 days');
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE task_logs ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE employees ALTER COLUMN department_id SET NOT NULL