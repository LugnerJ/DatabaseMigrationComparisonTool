DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    salary INTEGER,
    performance_rating FLOAT,
    phone_number VARCHAR(50),
    address_text TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    project_description TEXT,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours FLOAT,
    actual_hours FLOAT,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    task_priority VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated FLOAT,
    start_date DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN kpi_target FLOAT;
ALTER TABLE projects ADD COLUMN risk_assessment_score FLOAT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_funding_source VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_index FLOAT;
ALTER TABLE project_tasks ADD COLUMN resource_dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retest_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_setup_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_requirement_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate FLOAT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN certification_verified BOOLEAN;
ALTER TABLE system_logs ADD COLUMN session_id UUID;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN operation_type VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_logs ADD COLUMN server_node_name VARCHAR(100);

INSERT INTO departments (department_id, department_name, office_location) VALUES (1, 'IT Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, office_location) VALUES (2, 'Human Resources', 'Building B');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO projects (project_id, project_name, department_id) VALUES (500, 'Migration Alpha', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_employee_id) VALUES (9001, 500, 'Database Setup', 101);