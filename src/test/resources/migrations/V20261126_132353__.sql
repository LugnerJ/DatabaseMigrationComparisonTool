DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_name VARCHAR(100),
    written_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-01');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 'UK-02');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000.00, 'DE-03');

INSERT INTO employees (first_name, last_name, email, department_id, active_status) VALUES ('John', 'Doe', 'john.doe@example.com', 1, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, active_status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, TRUE);

INSERT INTO projects (project_name, status, priority_level) VALUES ('Database Migration', 'In Progress', 5);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Frontend Redesign', 'Planned', 3);

INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Define Schema', 1, 10.5);
INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'Migration Scripts', 2, 25.0);

INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (1, 'Schema is almost done.', 'John Doe');
INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (2, 'Waiting for schema confirmation.', 'Jane Smith');

INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 50);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 2, 100);

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_departments_name ON departments(department_name);

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE task_comments ALTER COLUMN author_name SET DATA TYPE VARCHAR(150);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;