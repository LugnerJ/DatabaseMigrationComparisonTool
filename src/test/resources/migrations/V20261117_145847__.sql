DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority_level INT
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    status VARCHAR(50),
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
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_info TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status_code INT;
ALTER TABLE projects ADD COLUMN configuration_string TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000, 102);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 85000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, status, estimated_hours) VALUES (1, 'Schema Design', 'Create tables', 2, 'In Progress', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting schema work.');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 200000, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 300000, 104);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@example.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bwhite@example.com', 4, 75000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Q4 Marketing', '2023-10-01', '2023-12-31', 3, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, status, estimated_hours) VALUES (2, 'Ad Campaign', 'Launch ads', 3, 'Pending', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Waiting for assets.');
INSERT INTO project_assignments (project_id, employee_id, assignment_date) VALUES (1, 1, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, assignment_date) VALUES (1, 2, '2023-01-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (1, 'Design Phase', '2023-03-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (1, 'Testing Phase', '2023-06-01', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (2, 'Creative Review', '2023-11-01', FALSE);
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 400000, 105);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Black', 'cblack@example.com', 5, 65000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Year End Sales', '2023-09-01', '2023-12-31', 5, 3);
INSERT INTO tasks (project_id, title, description, assigned_to, status, estimated_hours) VALUES (3, 'Closing Deals', 'Close Q4 deals', 5, 'Planned', 100);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Aiming for quota.');
INSERT INTO project_assignments (project_id, employee_id, assignment_date) VALUES (3, 5, '2023-09-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (3, 'Sales Review', '2023-12-15', FALSE);
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 250000, 106);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Green', 'dgreen@example.com', 6, 90000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Operational Audit', '2023-11-01', '2023-12-31', 6, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, status, estimated_hours) VALUES (4, 'Inventory Check', 'Check assets', 6, 'Pending', 60);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 6, 'Starting audit.');
INSERT INTO project_assignments (project_id, employee_id, assignment_date) VALUES (4, 6, '2023-11-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (4, 'Report Submission', '2023-12-20', FALSE);
INSERT INTO departments (name, budget, location_code) VALUES ('Legal', 100000, 107);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Blue', 'eblue@example.com', 7, 95000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_level) VALUES ('Compliance Check', '2023-12-01', '2023-12-31', 7, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, status, estimated_hours) VALUES (5, 'Review Docs', 'Legal review', 7, 'Pending', 30);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 7, 'Beginning review.');
INSERT INTO project_assignments (project_id, employee_id, assignment_date) VALUES (5, 7, '2023-12-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date, completed) VALUES (5, 'Final Sign-off', '2023-12-30', FALSE);