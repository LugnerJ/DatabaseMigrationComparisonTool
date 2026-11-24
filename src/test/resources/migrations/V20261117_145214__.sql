DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES employees(id);
INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG-001', 'Floor 1');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR-001', 'Floor 2');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000, '2020-01-15', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 75000, '2021-03-22', '555-0102');
INSERT INTO projects (project_name, budget, start_date, end_date, manager_id) VALUES ('Alpha Migration', 50000.00, '2023-01-01', '2023-12-31', 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Initial Analysis', 1, 'Completed', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Analysis phase finished', 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Completion', '2023-06-01');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'HR Coordinator');
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET budget = budget * 1.1 WHERE project_name LIKE 'Alpha%';
DELETE FROM task_comments WHERE created_at < '2022-01-01';
CREATE OR REPLACE FUNCTION update_timestamp() RETURNS TRIGGER AS $$ BEGIN NEW.created_at = CURRENT_TIMESTAMP; RETURN NEW; END; $$ LANGUAGE plpgsql;
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT-001', 'Floor 3');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SAL-001', 'Floor 4');
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN-001', 'Floor 5');
INSERT INTO departments (name, code, location) VALUES ('Legal', 'LEG-001', 'Floor 6');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Alice', 'Brown', 'alice.b@example.com', 3, 65000, '2022-05-10', '555-0201');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Bob', 'Wilson', 'bob.w@example.com', 4, 70000, '2022-06-15', '555-0202');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 5, 80000, '2021-11-01', '555-0203');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Diana', 'Evans', 'diana.e@example.com', 6, 90000, '2020-09-20', '555-0204');
INSERT INTO projects (project_name, budget, start_date, end_date, manager_id) VALUES ('Beta Rollout', 30000.00, '2023-02-01', '2023-08-01', 3);
INSERT INTO projects (project_name, budget, start_date, end_date, manager_id) VALUES ('Gamma Expansion', 100000.00, '2023-09-01', '2024-09-01', 5);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Market Research', 2, 'In Progress', 3);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Campaign Strategy', 1, 'Pending', 4);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'Budget Review', 3, 'Pending', 5);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'Compliance Check', 1, 'Pending', 6);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Research underway', 3);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Need budget input', 4);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Reviewing historical data', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (5, 'Ensuring legal compliance', 6);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Marketing Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 2, 'Sales Representative');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 3, 'Finance Controller');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (6, 3, 'Legal Counsel');
ALTER TABLE employees ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'Active';
UPDATE employees SET status = 'Inactive' WHERE hire_date < '2021-01-01';
UPDATE projects SET budget = budget * 1.05 WHERE start_date > '2023-01-01';
INSERT INTO departments (name, code, location) VALUES ('Operations', 'OPS-001', 'Basement');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES ('Eve', 'Foster', 'eve.f@example.com', 7, 55000, '2023-02-10', '555-0301');
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'Daily Operations', 2, 'Active', 7);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (6, 'Monitoring flow', 7);
COMMIT;