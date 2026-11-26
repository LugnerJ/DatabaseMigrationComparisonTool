DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    description TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_by INTEGER REFERENCES employees(id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    change_date TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON task_history TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_history ADD COLUMN summary_text TEXT;
ALTER TABLE task_history ADD COLUMN severity_impact INTEGER;
ALTER TABLE task_history ADD COLUMN machine_name VARCHAR(255);
ALTER TABLE task_history ADD COLUMN system_log_id VARCHAR(100);
ALTER TABLE task_history ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO departments (name, budget, description, internal_code, location_city) VALUES ('Engineering', 500000.00, 'Development team', 'ENG', 'New York');
INSERT INTO departments (name, budget, description, internal_code, location_city) VALUES ('Marketing', 250000.00, 'Ad campaigns', 'MKT', 'Chicago');
INSERT INTO employees (first_name, last_name, email, salary, employee_type) VALUES ('John', 'Doe', 'john.doe@company.com', 85000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, salary, employee_type) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 92000, 'Full-time');
INSERT INTO projects (name, status, total_budget) VALUES ('Alpha Project', 'Active', 100000.00);
INSERT INTO projects (name, status, total_budget) VALUES ('Beta Project', 'Pending', 75000.00);
INSERT INTO tasks (title, priority, description, category) VALUES ('Initial Setup', 1, 'Configure database', 'Dev');
INSERT INTO tasks (title, priority, description, category) VALUES ('Audit', 2, 'Financial review', 'Finance');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started migration', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for data', 2);
INSERT INTO task_history (task_id, old_status, new_status, summary_text) VALUES (1, 'Backlog', 'In Progress', 'Transitioned to work');
INSERT INTO task_history (task_id, old_status, new_status, summary_text) VALUES (2, 'Queued', 'Pending', 'Waiting for client');
INSERT INTO project_assignments (employee_id, project_id, role_name, is_lead) VALUES (1, 1, 'Lead Dev', TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_name, is_lead) VALUES (2, 2, 'Analyst', FALSE);