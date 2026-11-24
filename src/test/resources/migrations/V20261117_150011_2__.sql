DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(id)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    deadline DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE,
    participation_percentage INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 65000, 3);
INSERT INTO projects (title, description, deadline, priority_level) VALUES ('System Migration', 'Upgrade database clusters', '2025-12-31', 1);
INSERT INTO projects (title, description, deadline, priority_level) VALUES ('Cloud Infra', 'Move servers to AWS', '2025-06-30', 2);
INSERT INTO projects (title, description, deadline, priority_level) VALUES ('HR Portal', 'New employee onboarding', '2025-09-15', 3);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (1, 'Schema Setup', 'Completed', 1, 10);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (1, 'Data Backup', 'In Progress', 2, 20);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (2, 'Networking', 'Pending', 1, 40);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (3, 'UI Design', 'Pending', 3, 30);
INSERT INTO task_comments (task_id, comment_body, author_id, posted_at) VALUES (1, 'Initial schema design finished', 1, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_body, author_id, posted_at) VALUES (1, 'Looks good, proceeding', 2, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_body, author_id, posted_at) VALUES (2, 'Started backup process', 2, CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reference_link TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sequence_number INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50)