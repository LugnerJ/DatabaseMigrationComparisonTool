DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_account_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER service_account_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON audit_logs TO service_account_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000);
INSERT INTO projects (title, description, status, priority) VALUES ('Migration V1', 'Database migration project', 'IN_PROGRESS', 2);
INSERT INTO tasks (proj_id, assigned_to, title, description, estimated_hours) VALUES (1, 1, 'Schema design', 'Drafting tables', 20);
INSERT INTO tasks (proj_id, assigned_to, title, description, estimated_hours) VALUES (1, 2, 'Data import', 'Loading initial data', 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial review completed');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 2, 'Contributor');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET manager_id = 1 WHERE proj_id = 1;
UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO service_account_user;

-- End of migration script logic structure --