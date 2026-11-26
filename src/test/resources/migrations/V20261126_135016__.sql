DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date DATE,
    completed_at TIMESTAMP,
    estimated_hours INTEGER
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', 75000.00);
INSERT INTO projects (title, description, department_id) VALUES ('Cloud Migration', 'Migrate servers to cloud', 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup VPC', 'In Progress', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'DB Migration', 'Pending', 40);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);

INSERT INTO departments (name, location, budget, regional_code, established_year) VALUES ('HR', 'Building C', 100000.00, 'US-NY', 2005);
INSERT INTO employees (first_name, last_name, email, salary, office_building) VALUES ('Charlie', 'Brown', 'charlie@example.com', 65000.00, 'Building C');
INSERT INTO projects (title, description, client_name, internal_code) VALUES ('Global Recruitment', 'Hiring project', 'Global Co', 'HR-001');
INSERT INTO project_tasks (project_id, title, status, difficulty_level) VALUES (2, 'Job Board Posting', 'New', 'Low');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET progress_percentage = 10 WHERE title LIKE 'Cloud%';
UPDATE project_tasks SET status = 'Completed' WHERE status = 'Done' OR status = 'Finished';
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';

-- Dummy log for audit trails
CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, action TEXT, performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action) VALUES ('Migration initialized');
INSERT INTO audit_logs (action) VALUES ('Tables created');
INSERT INTO audit_logs (action) VALUES ('Users permissions updated');
INSERT INTO audit_logs (action) VALUES ('Initial data seeded');
INSERT INTO audit_logs (action) VALUES ('Structural modifications applied');
INSERT INTO audit_logs (action) VALUES ('Final synchronization complete');