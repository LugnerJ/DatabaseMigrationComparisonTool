DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS manager_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_details (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    priority_level INTEGER,
    risk_factor FLOAT8,
    last_review_date DATE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours FLOAT8,
    actual_hours FLOAT8,
    completion_percentage INTEGER
);

INSERT INTO departments (department_name) VALUES ('Engineering'), ('Marketing'), ('HR'), ('Sales'), ('Operations');

INSERT INTO employees (full_name, email, dept_id, salary) VALUES 
('Alice Smith', 'alice@company.com', 1, 95000),
('Bob Jones', 'bob@company.com', 1, 85000),
('Charlie Brown', 'charlie@company.com', 2, 75000),
('Diana Prince', 'diana@company.com', 3, 70000),
('Edward Norton', 'edward@company.com', 4, 80000);

INSERT INTO projects (project_code, title, budget) VALUES 
('PRJ-001', 'Cloud Migration', 500000),
('PRJ-002', 'Mobile App', 250000),
('PRJ-003', 'Database Optimization', 150000);

INSERT INTO project_details (project_id, description, priority_level, risk_factor) VALUES 
(1, 'Migrate legacy infrastructure to AWS', 1, 0.25),
(2, 'Develop new iOS and Android application', 2, 0.15),
(3, 'Refactor complex SQL queries for performance', 3, 0.40);

INSERT INTO project_members (project_id, employee_id, role_title) VALUES 
(1, 1, 'Lead Architect'),
(1, 2, 'Backend Developer'),
(2, 2, 'Frontend Developer'),
(3, 1, 'Database Administrator');

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES 
(1, 1, 'Network Setup', 'In Progress', 40.5),
(1, 2, 'Database Migration', 'Pending', 120.0),
(2, 2, 'UI Components', 'Completed', 80.0),
(3, 1, 'Index Optimization', 'In Progress', 30.0);

GRANT SELECT ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_details ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_details ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN grade_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_review_score INTEGER;
ALTER TABLE project_details ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_members ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_details ADD COLUMN security_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_details ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_details ADD COLUMN delivery_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating FLOAT8;
ALTER TABLE project_details ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE project_members ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN career_path_track VARCHAR(100);
ALTER TABLE project_details ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_anniversary_date DATE;
ALTER TABLE project_details ADD COLUMN project_goals TEXT;
ALTER TABLE project_members ADD COLUMN performance_bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost FLOAT8;
ALTER TABLE departments ADD COLUMN fiscal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE project_details ADD COLUMN resource_planning_notes TEXT;
ALTER TABLE project_members ADD COLUMN project_start_access_date DATE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_details ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_owner VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_details ADD COLUMN legacy_system_dependencies TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN global_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN third_party_vendors TEXT;
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_outcome_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_details ADD COLUMN regulatory_compliance_notes TEXT;
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(50)