DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'London');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-10-01', 1);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_cap INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN flagged BOOLEAN;
ALTER TABLE project_members ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN external_partner VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN start_time_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN open_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN;
ALTER TABLE project_members ADD COLUMN skill_set_required TEXT;
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20)