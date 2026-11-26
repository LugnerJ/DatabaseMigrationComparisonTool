DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, INSERT ON tasks TO developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2);
INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Migration Alpha', 'Database overhaul', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Beta Launch', 'Global rollout', 120000.00, '2023-06-01', 1);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 40);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Security Audit', 1, 15);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'DevOps Engineer');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');
INSERT INTO departments (name, code) VALUES ('Logistics', 'LOG');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Creative', 'CRT');
INSERT INTO departments (name, code) VALUES ('Executive', 'EXEC');
INSERT INTO departments (name, code) VALUES ('Quality', 'QA');
INSERT INTO departments (name, code) VALUES ('Security', 'SEC');
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'todo';
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_reviewed TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN revision_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN blocking_issues BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN last_performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN completion_target_date DATE;
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN integration_points TEXT;
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_requirements TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_satisfaction_score INTEGER;
ALTER TABLE tasks ADD COLUMN testing_cycle_id INTEGER;
ALTER TABLE departments ADD COLUMN corporate_entity_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_anniversary_notification BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN related_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN final_output_format VARCHAR(50);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(50)