DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary_level INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    priority_rank INT,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(5);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_department_id INT;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN billing_rate NUMERIC(10, 2);

ALTER TABLE tasks ADD COLUMN difficulty_score INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN last_modified_by INT;
ALTER TABLE tasks ADD COLUMN created_by INT;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Tokyo', 150000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Berlin', 300000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Paris', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 4);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-07-10', 3);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Diana', 'Evans', 'diana@company.com', 2, '2022-05-30', 4);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Edward', 'Wilson', 'edward@company.com', 3, '2018-11-12', 2);

INSERT INTO projects (project_name, start_date, manager_id, priority_rank, status) VALUES ('Migration Alpha', '2023-01-01', 1, 1, 'Active');
INSERT INTO projects (project_name, start_date, manager_id, priority_rank, status) VALUES ('Cloud Shift', '2023-06-01', 2, 2, 'Planning');
INSERT INTO projects (project_name, start_date, manager_id, priority_rank, status) VALUES ('Legacy Cleanup', '2023-09-01', 1, 3, 'On Hold');

INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date) VALUES (1, 1, 'Database Design', 'Draft initial schema', '2023-12-31');
INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date) VALUES (1, 2, 'API Implementation', 'Build core endpoints', '2024-01-15');
INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date) VALUES (2, 3, 'Security Audit', 'Review cloud permissions', '2024-02-01');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema looks solid.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Adding more tables soon.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Ready for testing.');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Backend Dev', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Security Lead', 80);