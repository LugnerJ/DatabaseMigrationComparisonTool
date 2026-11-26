DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_service_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location_code VARCHAR(10),
    head_of_department_id INT REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES company_departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    priority_level INT DEFAULT 1,
    estimated_hours INT,
    total_cost NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_summary TEXT NOT NULL,
    task_priority SMALLINT DEFAULT 0,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INT DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN reports_to INT;

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_account_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN estimated_work_days INT;
ALTER TABLE project_tasks ADD COLUMN actual_work_days INT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);

ALTER TABLE company_departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN building_capacity INT;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE company_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN overhead_percentage NUMERIC(5, 2);

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('System', 'Admin', 'admin@company.internal', 'Administrator');
INSERT INTO company_departments (department_name, location_code) VALUES ('Engineering', 'HQ-01');
INSERT INTO projects (project_code, title, department_id) VALUES ('PRJ-001', 'Core Migration', 1);
INSERT INTO project_tasks (project_id, task_summary) VALUES (1, 'Initial Database Setup');