DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    complexity_score INTEGER DEFAULT 0,
    estimated_hours INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    entry_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL,
    description TEXT,
    approved BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON time_entries TO report_user;
GRANT SELECT ON project_assignments TO report_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, '2019-06-10', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Williams', 'bob.w@company.com', 3, '2022-09-01', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'c.brown@company.com', 4, '2023-01-05', 75000);

INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-05-01', 1, 3);
INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('New Hire Portal', 'Redesign HR onboarding', '2023-06-01', 2, 2);
INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Global Sales Campaign', 'Targeting new markets', '2023-07-01', 4, 1);
INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Office Renovation', 'Update physical workspace', '2023-08-01', 5, 1);
INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Social Media Audit', 'Analyze brand presence', '2023-09-01', 3, 2);

INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours) VALUES (1, 1, 'Set up AWS', 5, 40);
INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours) VALUES (1, 2, 'Data migration', 8, 80);
INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours) VALUES (2, 3, 'UI Design', 4, 30);
INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours) VALUES (3, 5, 'Email list prep', 3, 20);
INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours) VALUES (4, 4, 'Vendor selection', 6, 25);

INSERT INTO time_entries (task_id, employee_id, entry_date, hours_worked, approved) VALUES (1, 1, '2023-05-05', 8.0, TRUE);
INSERT INTO time_entries (task_id, employee_id, entry_date, hours_worked, approved) VALUES (2, 2, '2023-05-06', 7.5, TRUE);
INSERT INTO time_entries (task_id, employee_id, entry_date, hours_worked, approved) VALUES (3, 3, '2023-06-10', 4.0, TRUE);
INSERT INTO time_entries (task_id, employee_id, entry_date, hours_worked, approved) VALUES (4, 5, '2023-07-15', 6.0, FALSE);
INSERT INTO time_entries (task_id, employee_id, entry_date, hours_worked, approved) VALUES (5, 4, '2023-08-20', 5.5, TRUE);

INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (2, 3, 'HR Consultant', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (3, 5, 'Sales Exec', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (4, 4, 'Operations Manager', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE time_entries ADD COLUMN billing_rate NUMERIC(10, 2) DEFAULT 0.0;