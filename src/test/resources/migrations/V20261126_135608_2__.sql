DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    floor_number INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    birth_date DATE,
    emergency_contact VARCHAR(255),
    social_security_number VARCHAR(11)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    budget_allocated NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    description TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0
);
CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    phase_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    notes TEXT,
    risk_level VARCHAR(20),
    resource_requirement INTEGER
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    tags TEXT,
    created_by VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER REFERENCES employees(employee_id)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_phases ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE project_phases ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_phases ADD COLUMN approval_date DATE;
ALTER TABLE project_phases ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE project_phases ADD COLUMN dependency_phase_id INTEGER;
ALTER TABLE project_phases ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN software_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN external_contractor_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN budget_variance NUMERIC(15, 2);
ALTER TABLE project_phases ADD COLUMN performance_metric_id VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN sub_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blockers TEXT;
ALTER TABLE employee_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN sign_off_date DATE;
ALTER TABLE employee_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE employee_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE employee_tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_code VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN asset_assignment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shadow_assignment_id INTEGER;