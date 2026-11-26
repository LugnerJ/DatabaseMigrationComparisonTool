DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    department_id INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    title VARCHAR(200),
    description TEXT,
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 65000);

INSERT INTO projects (name, department_id, start_date, status) VALUES ('Alpha migration', 1, '2023-01-01', 'Active');
INSERT INTO projects (name, department_id, start_date, status) VALUES ('Beta launch', 3, '2023-06-01', 'Planned');

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Schema Design', 'Create core tables', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Import', 'Load legacy data', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Campaign Setup', 'Define marketing channels', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN anniversary DATE;
ALTER TABLE projects ADD COLUMN total_budget INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reference_url TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_security_suffix VARCHAR(4);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN iteration_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_percentage INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN impact_area VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN goal_description TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE departments ADD COLUMN shipping_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_skill_count INTEGER;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN entry_date DATE;
ALTER TABLE projects ADD COLUMN success_metric VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE departments ADD COLUMN service_level_agreement_days INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN release_date DATE;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20)