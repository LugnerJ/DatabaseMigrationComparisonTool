DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_location TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    skills TEXT[],
    emergency_contact VARCHAR(255),
    work_phone VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    budget_allocated INTEGER,
    team_lead_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE TABLE employee_logs (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    action_performed TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20),
    ip_address VARCHAR(45)
);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_logs_emp ON employee_logs(employee_id);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON employee_logs TO service_app;
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Manager');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Human Resources', 'HR', 100000.00, 'Bob Lead');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Sales', 'SLS', 250000.00, 'Charlie Chief');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Marketing', 'MKT', 150000.00, 'David Director');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 'Senior Engineer');
INSERT INTO projects (title, description, start_date, status, client_name) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-01-01', 'in-progress', 'Acme Corp');
INSERT INTO projects (title, description, start_date, status, client_name) VALUES ('HR Portal', 'New portal for staff', '2023-06-01', 'planned', 'Internal');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE employee_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN is_remote SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employee_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN office_desk VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN facilities_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employee_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE employee_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(5);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN renewal_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_budget NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN actual_budget NUMERIC(12,2);
ALTER TABLE employee_logs ADD COLUMN access_method VARCHAR(20);
ALTER TABLE employee_logs ADD COLUMN client_ip_range VARCHAR(50);