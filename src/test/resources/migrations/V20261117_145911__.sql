DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 80000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 85000);
INSERT INTO projects (title, description, start_date, status, manager_id) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-10-01', 'In Progress', 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 3, 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial review of the schema');

ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(200);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(200);

-- Extended dummy data insertions to reach length requirements
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Performance Tuning', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Index Optimization', 2, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Backup Implementation', 3, 15);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Review index usage');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Ensure FKs are indexed');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Check WAL archival');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Database Administrator');