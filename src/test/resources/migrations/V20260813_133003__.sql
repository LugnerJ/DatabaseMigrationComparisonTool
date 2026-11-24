DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    department_code CHAR(5) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    date_of_birth DATE,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(255),
    project_lead_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    notes TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date DATE,
    priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    dependency_task_id INTEGER,
    milestone_name VARCHAR(100),
    status_flag INTEGER DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT, UPDATE(is_completed, actual_hours, comments) ON project_tasks TO junior_dev;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50) DEFAULT 'English';
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(100);
ALTER TABLE projects ADD COLUMN database_engine VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN staging_url TEXT;
ALTER TABLE projects ADD COLUMN production_url TEXT;
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE projects ADD COLUMN build_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN hardware_requirement TEXT;
ALTER TABLE project_tasks ADD COLUMN software_dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_environment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
INSERT INTO departments (name, budget, location, department_code) VALUES ('Development', 500000.00, 'Building A', 'DEV01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Human Resources', 150000.00, 'Building B', 'HR001');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Operations', 300000.00, 'Building C', 'OPS01');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-15', 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2022-05-20', 1, 'Junior Developer');
INSERT INTO projects (title, status, priority, department_id) VALUES ('Core Migration', 'Active', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 'High', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 'Medium', 80);
UPDATE employees SET salary = 95000 WHERE job_title = 'Senior Developer';
UPDATE employees SET salary = 65000 WHERE job_title = 'Junior Developer';
UPDATE projects SET budget_allocated = 200000 WHERE title = 'Core Migration';
UPDATE departments SET description = 'All software development and infrastructure tasks' WHERE name = 'Development';
UPDATE departments SET description = 'Hiring and employee relations' WHERE name = 'Human Resources';
UPDATE departments SET description = 'Building maintenance and logistics' WHERE name = 'Operations';
CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, user_id INTEGER, action_performed TEXT, timestamp_log TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN table_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN record_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE audit_logs ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN approved_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN resource_uri TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN debug_info TEXT;
ALTER TABLE audit_logs ADD COLUMN flag_priority INTEGER DEFAULT 0;