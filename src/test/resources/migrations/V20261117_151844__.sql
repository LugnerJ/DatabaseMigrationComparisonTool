DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    due_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', 1, 'Active');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Schema Design', 'Create tables for migration', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE employees ADD COLUMN previous_salary INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN branch_office VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN direct_report_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN floor_access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN escalation_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN rework_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN uptime_requirement VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN template_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN kanban_column_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_id VARCHAR(50)