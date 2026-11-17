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
    department_id INT REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    deadline TIMESTAMP,
    status_code SMALLINT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    author_id INT REFERENCES employees(id),
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO developer_role;
GRANT SELECT ON TABLE projects TO developer_role;
GRANT SELECT ON TABLE employees TO developer_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN entry_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_rating SMALLINT;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE departments ADD COLUMN audit_trail_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_level INT;
ALTER TABLE task_comments ADD COLUMN encrypted_data TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INT;

INSERT INTO departments (name, budget, location_code, division_code) VALUES ('Engineering', 500000.00, 101, 'ENG-01');
INSERT INTO departments (name, budget, location_code, division_code) VALUES ('Human Resources', 150000.00, 102, 'HR-01');
INSERT INTO departments (name, budget, location_code, division_code) VALUES ('Sales', 300000.00, 103, 'SAL-01');
INSERT INTO departments (name, budget, location_code, division_code) VALUES ('Marketing', 200000.00, 104, 'MKT-01');
INSERT INTO departments (name, budget, location_code, division_code) VALUES ('Legal', 250000.00, 105, 'LEG-01');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 105000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 88000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'White', 'bob.white@example.com', 72000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 92000);

INSERT INTO projects (project_name, priority_level, client_name, estimated_hours) VALUES ('Cloud Migration', 1, 'TechCorp', 500);
INSERT INTO projects (project_name, priority_level, client_name, estimated_hours) VALUES ('API Integration', 2, 'DataFlow', 250);
INSERT INTO projects (project_name, priority_level, client_name, estimated_hours) VALUES ('Internal Portal', 3, 'Internal', 150);
INSERT INTO projects (project_name, priority_level, client_name, estimated_hours) VALUES ('Mobile App', 1, 'SoftSolutions', 600);
INSERT INTO projects (project_name, priority_level, client_name, estimated_hours) VALUES ('Database Upgrade', 2, 'InfraCo', 300);

INSERT INTO tasks (project_id, title, status_code, difficulty_rating) VALUES (1, 'Setup Instances', 1, 3);
INSERT INTO tasks (project_id, title, status_code, difficulty_rating) VALUES (1, 'Data Migration', 1, 5);
INSERT INTO tasks (project_id, title, status_code, difficulty_rating) VALUES (2, 'Read Specs', 2, 2);
INSERT INTO tasks (project_id, title, status_code, difficulty_rating) VALUES (3, 'UI Design', 3, 4);
INSERT INTO tasks (project_id, title, status_code, difficulty_rating) VALUES (4, 'Fix Bugs', 1, 4);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase completed', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Waiting for approvals', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Issues with schema', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Pending input', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Design looks good', 5);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Support', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 3, 'Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (3, 4, 'Designer', 75);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (4, 5, 'QA', 80);