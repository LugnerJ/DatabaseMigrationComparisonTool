DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    priority_level INTEGER,
    is_internal BOOLEAN DEFAULT FALSE,
    project_description TEXT,
    sponsor_name VARCHAR(255),
    compliance_required BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(255)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_by_user_id INTEGER,
    complexity_score SMALLINT,
    task_type VARCHAR(50),
    parent_task_id INTEGER,
    notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    join_date DATE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status_code VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO project_manager;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE tasks TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;
GRANT SELECT ON TABLE task_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_fluency VARCHAR(100);

ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_plan VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(255);

ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE tasks ADD COLUMN dependency_graph_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN script_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN log_file_location VARCHAR(500);
ALTER TABLE tasks ADD COLUMN performance_metric_target NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN peer_reviewed_by VARCHAR(255);
ALTER TABLE tasks ADD COLUMN security_clearance_level INTEGER;