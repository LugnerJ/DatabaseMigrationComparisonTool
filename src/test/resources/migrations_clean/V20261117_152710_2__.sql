DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    cost_center_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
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
    salary DECIMAL(15, 2),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget DECIMAL(15, 2),
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    priority VARCHAR(20)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE,
    role_description VARCHAR(255)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);

INSERT INTO departments (department_name, cost_center_code, head_of_department, budget_allocation) VALUES ('Engineering', 'ENG-001', 'Alice Smith', 500000.00);
INSERT INTO departments (department_name, cost_center_code, head_of_department, budget_allocation) VALUES ('Marketing', 'MKT-002', 'Bob Jones', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 2, 85000.00, 'Marketing Lead');
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Alpha Infrastructure', 'Cloud migration project', 100000.00, 1);
INSERT INTO tasks (project_id, task_title, due_date, assigned_to) VALUES (1, 'Database Schema Design', '2023-12-31', 1);

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_logs TO service_user_alpha;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_beta;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_logs ADD COLUMN auditor_name VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN passport_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_logs ADD COLUMN request_id UUID;
ALTER TABLE departments ADD COLUMN billing_code_prefix VARCHAR(10);
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN operating_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE departments ADD COLUMN max_employee_count INTEGER;
ALTER TABLE projects ADD COLUMN closure_date DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi DECIMAL(10, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN execution_time DECIMAL(10, 3);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN request_method VARCHAR(10);