DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employee_profiles(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    notes TEXT
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employee_profiles TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE employee_profiles TO project_manager;
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Human Resources', 'HR', 'Bob Jones', 100000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Marketing', 'MKT', 'Charlie Brown', 250000.00);
INSERT INTO employee_profiles (department_id, full_name, email, hire_date, salary, job_title) VALUES (1, 'David Miller', 'david.m@company.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employee_profiles (department_id, full_name, email, hire_date, salary, job_title) VALUES (1, 'Eve Adams', 'eve.a@company.com', '2021-03-22', 88000, 'Software Developer');
INSERT INTO projects (owner_id, title, description, start_date, status) VALUES (1, 'Cloud Migration', 'Moving internal servers to AWS', '2023-05-01', 'in-progress');
INSERT INTO projects (owner_id, title, description, start_date, status) VALUES (2, 'Database Optimization', 'Query tuning and index creation', '2023-06-01', 'planned');
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Setup VPC', '2023-05-10 17:00:00', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 2, 'Migrate RDS', '2023-05-15 17:00:00', 40);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 2, 'system');
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN query_executed TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;