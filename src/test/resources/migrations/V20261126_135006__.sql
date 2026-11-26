DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(200),
    performance_rating INTEGER,
    previous_company VARCHAR(100),
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(200),
    budget_limit DECIMAL(15, 2),
    owner_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    tags VARCHAR(500),
    is_internal BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours DECIMAL(6, 2),
    actual_hours DECIMAL(6, 2),
    completion_percentage INTEGER,
    due_date DATE,
    task_priority VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    resolution_notes TEXT,
    created_by VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    hours_allocated DECIMAL(6, 2),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER,
    access_granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(100);
ALTER TABLE projects ADD COLUMN hosting_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_hub BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN procurement_policy_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN compliance_officer_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_access_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN training_budget DECIMAL(15, 2);
ALTER TABLE departments ADD COLUMN corporate_strategy_alignment VARCHAR(500)