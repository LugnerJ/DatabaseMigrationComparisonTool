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
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    description TEXT,
    budget_limit NUMERIC(15, 2),
    is_internal BOOLEAN
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    category VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (name, location, budget_code) VALUES ('Design', 'Building B', 'DES-002');
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building C', 'MKT-003');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000.00, 'UX Designer');

INSERT INTO projects (project_name, status, department_id, priority, budget_limit, is_internal) VALUES ('Cloud Migration', 'Active', 1, 1, 500000.00, TRUE);
INSERT INTO projects (project_name, status, department_id, priority, budget_limit, is_internal) VALUES ('Redesign Portal', 'Planning', 2, 2, 200000.00, FALSE);

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_score, category) VALUES (1, 'Database Schema Setup', 1, '2023-12-01', 40, 8, 'Backend');
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_score, category) VALUES (1, 'Write API Documentation', 2, '2023-12-05', 20, 3, 'Documentation');
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_score, category) VALUES (2, 'Draft UI Wireframes', 3, '2023-12-10', 30, 5, 'Frontend');

INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (1, 1, 'Started working on the primary keys.', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (1, 2, 'Need access to the server environment.', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (3, 3, 'Wireframes are ready for review.', FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage, start_date) VALUES (1, 1, 'Lead Architect', 100, '2023-11-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage, start_date) VALUES (1, 2, 'Support Dev', 50, '2023-11-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage, start_date) VALUES (2, 3, 'Lead Designer', 100, '2023-11-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);