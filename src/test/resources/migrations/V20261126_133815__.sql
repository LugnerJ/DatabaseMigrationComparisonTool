DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, '2023-03-22', 75000);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, details, priority, deadline, is_completed) VALUES (1, 'Inventory Setup', 'Setup inventory DB', 1, '2024-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, details, priority, deadline, is_completed) VALUES (1, 'API Design', 'Design internal API', 2, '2024-03-01', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Completed initial setup.');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, start_date, end_date) VALUES (2, 1, 40, '2024-02-05', '2024-02-28');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN bug_fixes INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN total_staff_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN migration_tool VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50)