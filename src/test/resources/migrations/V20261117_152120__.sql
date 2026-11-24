DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;
DROP ROLE IF EXISTS user_bob;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employee_profiles (first_name, last_name, email, job_title, salary) VALUES ('Alice', 'Manager', 'alice@company.com', 'CTO', 120000);
INSERT INTO employee_profiles (first_name, last_name, email, job_title, salary) VALUES ('Bob', 'Developer', 'bob@company.com', 'Senior Dev', 95000);

INSERT INTO projects (name, start_date, priority) VALUES ('Cloud Migration', '2023-01-01', 5);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Fix Login Bug', 'in-progress', 10);
INSERT INTO task_comments (comment_text) VALUES ('Initial progress update on module X');
INSERT INTO project_assignments (role_description) VALUES ('Lead Architect');

-- Ensure schema object metadata consistency
ANALYZE departments;
ANALYZE employee_profiles;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;