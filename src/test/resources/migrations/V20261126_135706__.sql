DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_history (
    history_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    previous_role VARCHAR(100),
    change_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE system_settings (
    key_name VARCHAR(50) PRIMARY KEY,
    value_text VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 200000.00);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'D000';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15) DEFAULT '000-000-0000';
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10) DEFAULT 'Low';
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE audit_log ADD COLUMN user_name VARCHAR(50) DEFAULT 'system';
ALTER TABLE audit_log ADD COLUMN detail_info TEXT;
ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_history ADD COLUMN remarks VARCHAR(255);
ALTER TABLE system_settings ADD COLUMN description VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN head_manager INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'General';
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN rate_per_hour NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE audit_log ADD COLUMN session_id INTEGER;

INSERT INTO system_settings (key_name, value_text, description) VALUES ('maintenance_mode', 'false', 'Flag for system maintenance');
INSERT INTO system_settings (key_name, value_text, description) VALUES ('admin_email', 'admin@company.com', 'Main admin contact');

UPDATE departments SET internal_code = 'D001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'D002' WHERE dept_id = 2;

ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'Main Office';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN annual_salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started'