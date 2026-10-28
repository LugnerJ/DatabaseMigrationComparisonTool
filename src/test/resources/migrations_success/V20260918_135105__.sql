DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT,
    contact_info JSON
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT,
    allocated_funds NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_title VARCHAR(255),
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    submitted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'London', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'San Francisco', 350000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Berlin', 400000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'Tokyo', 600000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 85000, TRUE, 4.8, '{"phone": "555-0101"}');
INSERT INTO employees VALUES (102, 'Bob Jones', 'bob@company.com', 1, '2021-03-22', 92000, TRUE, 4.9, '{"phone": "555-0102"}');
INSERT INTO employees VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, '2019-11-05', 65000, TRUE, 4.2, '{"phone": "555-0103"}');
INSERT INTO employees VALUES (104, 'David White', 'david@company.com', 3, '2022-07-10', 70000, TRUE, 4.5, '{"phone": "555-0104"}');
INSERT INTO employees VALUES (105, 'Eve Black', 'eve@company.com', 4, '2023-01-20', 75000, TRUE, 4.7, '{"phone": "555-0105"}');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 'Active', 'Moving services to cloud', 150000.00);
INSERT INTO projects VALUES (5002, 'Internal HR Portal', '2024-02-01', '2024-08-31', 2, 'In Progress', 'Building internal HR site', 50000.00);
INSERT INTO projects VALUES (5003, 'Global Sales Campaign', '2024-03-15', '2024-11-30', 1, 'Planning', 'Marketing initiative', 100000.00);
INSERT INTO projects VALUES (5004, 'Security Audit', '2024-04-01', '2024-06-30', 3, 'On Hold', 'Reviewing infrastructure', 25000.00);
INSERT INTO projects VALUES (5005, 'Data Warehouse', '2024-05-01', '2025-05-01', 1, 'Active', 'Centralizing data', 200000.00);

INSERT INTO tasks VALUES (9001, 5001, 101, 'Setup AWS environment', '2024-02-01', 100, 'Done');
INSERT INTO tasks VALUES (9002, 5001, 102, 'Data migration testing', '2024-04-01', 50, 'Ongoing');
INSERT INTO tasks VALUES (9003, 5002, 103, 'Requirements gathering', '2024-03-01', 100, 'Done');
INSERT INTO tasks VALUES (9004, 5003, 104, 'Ad campaign creation', '2024-05-01', 25, 'Ongoing');
INSERT INTO tasks VALUES (9005, 5005, 101, 'Schema design', '2024-06-01', 10, 'In progress');

ALTER TABLE employees ADD COLUMN seniority_rank TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE tasks ADD COLUMN priority_label TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location_city SET DEFAULT 'Unknown';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN allocated_funds SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN submitted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees RENAME COLUMN full_name TO display_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN task_title TO summary;
ALTER TABLE departments RENAME COLUMN dept_name TO label;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_role;