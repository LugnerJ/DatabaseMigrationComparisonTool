DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON users TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('john_doe', 'john@company.com');
INSERT INTO users (username, email) VALUES ('jane_smith', 'jane@company.com');
INSERT INTO users (username, email) VALUES ('bob_jones', 'bob@company.com');
INSERT INTO users (username, email) VALUES ('alice_w', 'alice@company.com');

INSERT INTO employee_details (user_id, department_id, first_name, last_name, salary) VALUES (1, 1, 'Admin', 'User', 90000);
INSERT INTO employee_details (user_id, department_id, first_name, last_name, salary) VALUES (2, 1, 'John', 'Doe', 85000);
INSERT INTO employee_details (user_id, department_id, first_name, last_name, salary) VALUES (3, 2, 'Jane', 'Smith', 75000);
INSERT INTO employee_details (user_id, department_id, first_name, last_name, salary) VALUES (4, 3, 'Bob', 'Jones', 70000);
INSERT INTO employee_details (user_id, department_id, first_name, last_name, salary) VALUES (5, 4, 'Alice', 'Williams', 95000);

INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 'In Progress');
INSERT INTO projects (title, description, status) VALUES ('HR Portal', 'New employee portal', 'Planning');
INSERT INTO projects (title, description, status) VALUES ('Campaign 2024', 'Marketing blast', 'Completed');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Migration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Design UI', 1);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Consultant');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employee_details ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN office_room VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employee_details ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN tracking_id VARCHAR(50)