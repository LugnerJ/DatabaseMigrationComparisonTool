DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_rate INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;

INSERT INTO departments (name, location_code, budget_allocation, cost_center_id) VALUES ('Engineering', 'NYC', 5000000.00, 'CC-001');
INSERT INTO departments (name, location_code, budget_allocation, cost_center_id) VALUES ('Marketing', 'SF', 2000000.00, 'CC-002');
INSERT INTO departments (name, location_code, budget_allocation, cost_center_id) VALUES ('Finance', 'LON', 1500000.00, 'CC-003');

INSERT INTO employees (first_name, last_name, email, department_id, salary, internal_rank, active_status) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000, 5, true);
INSERT INTO employees (first_name, last_name, email, department_id, salary, internal_rank, active_status) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 105000, 6, true);
INSERT INTO employees (first_name, last_name, email, department_id, salary, internal_rank, active_status) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 85000, 4, true);

INSERT INTO projects (title, priority_level, department_id, client_name, billing_rate, is_confidential) VALUES ('Cloud Migration', 1, 1, 'TechCorp', 250, true);
INSERT INTO projects (title, priority_level, department_id, client_name, billing_rate, is_confidential) VALUES ('Q4 Campaign', 2, 2, 'GlobalMedia', 180, false);

INSERT INTO tasks (project_id, title, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Schema Design', 20, 18, 1);
INSERT INTO tasks (project_id, title, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Data Import', 40, 45, 2);
INSERT INTO tasks (project_id, title, estimated_hours, actual_hours, assigned_to) VALUES (2, 'Ad Creative', 15, 12, 3);

INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, edit_count, is_pinned) VALUES (1, 'Initial design looks good.', 2, 1, 0, false);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, edit_count, is_pinned) VALUES (1, 'Updated normalization rules.', 1, 1, 2, true);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Database Admin');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Campaign Manager');