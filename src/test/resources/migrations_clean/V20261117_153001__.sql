DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary_level INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500),
    priority INT,
    deadline TIMESTAMP,
    assigned_to INT REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('HR', 150000.00, 102);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 200000.00, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 300000.00, 104);
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 400000.00, 105);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 4);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 3);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('David', 'Davis', 'david@company.com', 3, '2022-06-10', 4);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Eve', 'Wilson', 'eve@company.com', 4, '2023-01-20', 5);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Website Redesign', '2024-02-01', '2024-08-30', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('HR Portal', '2024-03-01', '2024-09-01', 3, 'Active');

INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Setup Database', 1, '2024-02-01 10:00:00', 1);
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Configure Load Balancer', 2, '2024-02-15 10:00:00', 2);
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (2, 'Design Mockups', 1, '2024-03-01 17:00:00', 4);
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (3, 'Employee Record Sync', 2, '2024-04-01 12:00:00', 3);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Waiting for security approval', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Blocked by network issue', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Need client feedback', 4);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 2, 'UI Designer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 3, 'HR Consultant');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;