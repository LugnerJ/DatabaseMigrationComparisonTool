DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    complexity_level INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON employee_assignments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE projects ADD COLUMN status_code VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN verifier_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employee_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN billing_rate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE employee_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN legal_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN internal_ranking INTEGER;
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN meeting_link VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN organizer_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN availability_calendar_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN time_zone VARCHAR(50);