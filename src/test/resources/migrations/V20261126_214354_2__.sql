DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_admin;
DROP USER IF EXISTS analyst_reader;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    author_id INT REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE
);

CREATE USER project_manager_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_reader;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 72000, 'active');
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Database Schema Design', '2023-02-01', TRUE, 40);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours) VALUES (1, 2, 'Marketing Outreach', '2023-03-01', FALSE, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INT REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_ref_id INT;

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (1, 'Initial design looks solid.', 2, 'public');

UPDATE employees SET salary = salary * 1.05 WHERE status = 'active';
UPDATE projects SET status = 'in-progress' WHERE start_date < CURRENT_DATE;
UPDATE tasks SET severity_level = 3 WHERE is_completed = FALSE;

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM departments;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN external_reference_id INT;
ALTER TABLE projects ADD COLUMN internal_owner_id INT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN project_role_id INT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_comment_task ON task_comments(task_id);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_proj ON project_assignments(project_id);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE task_comments ADD COLUMN edited_flag BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN creator_id INT;

INSERT INTO task_attachments (task_id, file_path, file_size_bytes, checksum) VALUES (1, '/files/design.pdf', 102400, 'abc123456');

SELECT d.name, e.first_name, e.last_name FROM departments d JOIN employees e ON d.id = e.department_id;
SELECT p.title, t.task_name FROM projects p LEFT JOIN tasks t ON p.id = t.project_id WHERE p.priority = 1;
SELECT e.first_name, COUNT(pa.id) FROM employees e LEFT JOIN project_assignments pa ON e.id = pa.employee_id GROUP BY e.first_name;
SELECT t.task_name, tc.comment_text FROM tasks t JOIN task_comments tc ON t.id = tc.task_id;
SELECT * FROM employees WHERE salary > 75000 ORDER BY salary DESC;
SELECT * FROM projects WHERE budget_estimate > 10000;
SELECT task_name, estimated_hours FROM tasks WHERE estimated_hours > 10;
SELECT project_id, COUNT(*) FROM tasks GROUP BY project_id;
SELECT department_id, AVG(salary) FROM employees GROUP BY department_id;
SELECT name FROM departments WHERE budget > 200000;
SELECT * FROM tasks WHERE due_date > CURRENT_TIMESTAMP;