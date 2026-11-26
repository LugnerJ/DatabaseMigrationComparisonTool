DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 88000);
INSERT INTO projects (title, department_id, start_date, priority) VALUES ('Cloud Migration', 1, '2023-05-01', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Setup VPC', 'Configure network rules', 1, '2023-06-01');
INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO audit_logs (table_name, action, record_id, changed_by) VALUES ('projects', 'INSERT', 1, 'admin');
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON audit_logs TO data_analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE audit_logs ALTER COLUMN changed_by SET DEFAULT 'system';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_assignments ADD COLUMN note TEXT;
ALTER TABLE audit_logs ADD COLUMN severity INTEGER DEFAULT 1;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN description SET DEFAULT 'No description provided';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(150);
ALTER TABLE audit_logs ALTER COLUMN table_name TYPE VARCHAR(150);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE task_assignments ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_work_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100)