DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    total_budget INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    is_billable BOOLEAN,
    review_required BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    billing_rate INTEGER,
    internal_notes TEXT
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2023-02-20', 1, 95000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Website Redesign', 'Update company website', '2023-03-01', 1, 'PRJ-001');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (1, 'Design UI', 'In Progress', 2, '2023-04-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Designer');

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(200);

-- Extended dummy data for length requirement
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.b@example.com', '2023-05-10', 2, 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'White', 'bob.w@example.com', '2023-06-12', 2, 72000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Ad Campaign', 'Summer marketing', '2023-07-01', 3, 'PRJ-002');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (2, 'Social Ads', 'Planned', 3, '2023-08-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 4, 'Marketer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.g@example.com', '2023-08-15', 1, 90000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Diana', 'Black', 'diana.b@example.com', '2023-09-01', 1, 92000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('API Migration', 'Internal infrastructure', '2023-10-01', 5, 'PRJ-003');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (3, 'Db Sync', 'Planning', 6, '2023-11-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 6, 'Backend Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eve', 'Yellow', 'eve.y@example.com', '2023-10-15', 2, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Frank', 'Grey', 'frank.g@example.com', '2023-11-01', 2, 68000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Q4 Report', 'Financial summary', '2023-12-01', 7, 'PRJ-004');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (4, 'Data Aggregation', 'Planning', 8, '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 8, 'Data Analyst');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Grace', 'Pink', 'grace.p@example.com', '2024-01-05', 1, 98000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Hank', 'Blue', 'hank.b@example.com', '2024-02-01', 1, 99000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Security Audit', 'System assessment', '2024-03-01', 9, 'PRJ-005');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (5, 'Pen Testing', 'Planning', 10, '2024-04-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 10, 'Security Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Ivy', 'Purple', 'ivy.p@example.com', '2024-03-15', 2, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jack', 'Orange', 'jack.o@example.com', '2024-04-01', 2, 77000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Brand Refresh', 'Logo design', '2024-05-01', 11, 'PRJ-006');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (6, 'Design Assets', 'Planning', 12, '2024-06-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (6, 12, 'Creative Director');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Kevin', 'Red', 'kevin.r@example.com', '2024-05-15', 1, 88000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Laura', 'Violet', 'laura.v@example.com', '2024-06-01', 1, 89000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Network Upgrade', 'Hardware replacement', '2024-07-01', 13, 'PRJ-007');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (7, 'Switch Config', 'Planning', 14, '2024-08-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (7, 14, 'Network Admin');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Mike', 'Indigo', 'mike.i@example.com', '2024-07-15', 2, 71000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Nina', 'Silver', 'nina.s@example.com', '2024-08-01', 2, 73000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Customer Portal', 'Web UI', '2024-09-01', 15, 'PRJ-008');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (8, 'Auth Logic', 'Planning', 16, '2024-10-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (8, 16, 'Frontend Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Oscar', 'Gold', 'oscar.g@example.com', '2024-09-15', 1, 93000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Paul', 'Bronze', 'paul.b@example.com', '2024-10-01', 1, 94000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('DB Tuning', 'Optimization', '2024-11-01', 17, 'PRJ-009');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (9, 'Query Analysis', 'Planning', 18, '2024-12-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (9, 18, 'DBA');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Quinn', 'Copper', 'quinn.c@example.com', '2024-11-15', 2, 76000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Rose', 'Iron', 'rose.i@example.com', '2024-12-01', 2, 79000);
INSERT INTO projects (title, description, start_date, manager_id, project_code) VALUES ('Legacy Sunset', 'System decommissioning', '2025-01-01', 19, 'PRJ-010');
INSERT INTO tasks (project_id, name, status, assigned_to, due_date) VALUES (10, 'Data Backup', 'Planning', 20, '2025-02-01');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (10, 20, 'Archivist')