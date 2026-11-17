DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    salary INT,
    hired_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    security_level INT DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    is_completed BOOLEAN DEFAULT FALSE,
    priority_score INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT ALL PRIVILEGES ON task_comments TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT SELECT, INSERT, UPDATE ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON projects TO employee_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN difficulty_level INT;
ALTER TABLE task_comments ADD COLUMN visibility_level INT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;

INSERT INTO departments (name, budget, office_location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, office_location, internal_code) VALUES ('Human Resources', 150000, 'Building B', 'HR-002');
INSERT INTO departments (name, budget, office_location, internal_code) VALUES ('Marketing', 300000, 'Building C', 'MKT-003');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hired_date, phone_number) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, '2020-01-15', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hired_date, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 98000, '2019-03-22', '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hired_date, phone_number) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 2, 75000, '2021-06-10', '555-0103');

INSERT INTO projects (title, start_date, end_date, department_id, priority_score, client_name) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 10, 'Global Inc');
INSERT INTO projects (title, start_date, end_date, department_id, priority_score, client_name) VALUES ('Internal Audit', '2023-05-01', '2023-08-01', 2, 5, 'Internal');

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, difficulty_level) VALUES (1, 1, 'Setup VPC', 'Configure VPC and subnets', '2023-02-01', 3);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, difficulty_level) VALUES (1, 2, 'DB Migration', 'Migrate production data', '2023-03-01', 5);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, difficulty_level) VALUES (2, 3, 'Audit Review', 'Review quarterly logs', '2023-06-01', 2);

INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (1, 2, 'VPC configured successfully', 1);
INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (2, 1, 'Starting migration now', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Engineer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'DB Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 3, 'Audit Coordinator', 50);

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET office_building = 'Building A', remote_status = FALSE WHERE department_id = 1;
UPDATE employees SET office_building = 'Building B', remote_status = TRUE WHERE department_id = 2;
UPDATE projects SET budget_estimate = 50000, manager_id = 1 WHERE id = 1;
UPDATE projects SET budget_estimate = 10000, manager_id = 3 WHERE id = 2;
UPDATE tasks SET status = 'IN_PROGRESS', tag_category = 'Technical' WHERE id = 1;
UPDATE tasks SET status = 'OPEN', tag_category = 'Technical' WHERE id = 2;
UPDATE tasks SET status = 'COMPLETED', tag_category = 'Administrative' WHERE id = 3;
UPDATE project_assignments SET end_date = '2023-12-31' WHERE project_id = 1;
UPDATE project_assignments SET end_date = '2023-08-01' WHERE project_id = 2;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN risk_factor INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);

UPDATE projects SET risk_factor = 2, is_confidential = TRUE WHERE id = 1;
UPDATE projects SET risk_factor = 1, is_confidential = FALSE WHERE id = 2;
UPDATE task_comments SET is_pinned = TRUE WHERE id = 1;
UPDATE project_assignments SET billable_rate = 150.00 WHERE project_id = 1;
UPDATE project_assignments SET billable_rate = 100.00 WHERE project_id = 2;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO employee_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;