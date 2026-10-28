DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
DROP USER IF EXISTS reporting_user;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    title VARCHAR(200),
    status VARCHAR(20),
    due_date TIMESTAMP
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON task_logs TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON task_logs TO dev_user_02;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_02;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_logs TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE task_logs ALTER COLUMN details SET DEFAULT 'No details provided';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ADD COLUMN manager_emp_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN difficulty_level INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_logs ADD COLUMN entry_author VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN machine_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN submission_date DATE;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE projects ADD COLUMN department_owner INT;
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE task_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_level_required INT;
ALTER TABLE projects ADD COLUMN project_category_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE employees ADD COLUMN skill_level_rating INT;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE projects ADD COLUMN quarterly_target_amount NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN log_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_branch_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE tasks ADD COLUMN priority_level_override INT;
ALTER TABLE task_logs ADD COLUMN app_version VARCHAR(20)