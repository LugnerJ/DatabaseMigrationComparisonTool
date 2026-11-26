DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_by INTEGER REFERENCES employees(id),
    change_description TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000, 'NY-01');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000, 'SF-02');
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 100000, 'CH-03');
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 300000, 'TX-04');
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 200000, 'FL-05');

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 'HR Director');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 'Sales Rep');

INSERT INTO projects (name, status, manager_id) VALUES ('Alpha', 'IN_PROGRESS', 3);
INSERT INTO projects (name, status, manager_id) VALUES ('Beta', 'PLANNED', 3);
INSERT INTO projects (name, status, manager_id) VALUES ('Gamma', 'COMPLETED', 1);

INSERT INTO tasks (project_id, title, priority, notes) VALUES (1, 'Database Schema', 1, 'Design core tables');
INSERT INTO tasks (project_id, title, priority, notes) VALUES (1, 'API Design', 2, 'REST endpoints');
INSERT INTO tasks (project_id, title, priority, notes) VALUES (2, 'Marketing Campaign', 1, 'Email blast');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial draft completed.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Pending review.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Approved for production.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 5, 'Sales Executive');

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN start_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE task_history ADD COLUMN summary VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;