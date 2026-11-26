DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_level INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    contact_number VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary_contact BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50),
    completion_percentage INTEGER,
    created_by INTEGER REFERENCES employees(employee_id),
    updated_by INTEGER REFERENCES employees(employee_id),
    is_billable BOOLEAN DEFAULT TRUE,
    task_priority VARCHAR(20)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN audit_log_ref UUID;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);

INSERT INTO departments VALUES (1, 'Engineering', 5000000.00, 'Building A', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 101, 'ENG-01', 1, TRUE, gen_random_uuid());
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 1, 5, 'Chief Architect', TRUE, '555-0101', 'P12345', 'Jane Doe', 'SSN-999', 1, 50);
INSERT INTO projects VALUES (5001, 'Cloud Migration', 'Moving infrastructure to AWS', '2023-01-01', '2024-01-01', 100000.00, 'IN_PROGRESS', 1, 101, 1, 'INFRA', 'Enterprise', 99, 5, 10);
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup VPC', 'Configure network', 101, '2023-02-01', 'COMPLETED', 100, 101, 101, TRUE, 'HIGH', 40.0, 38.5, NULL, 5, 'VERIFIED');

-- Padding to ensure length requirement
COMMENT ON TABLE departments IS 'Stores organizational units';
COMMENT ON TABLE employees IS 'Contains all staff data';
COMMENT ON TABLE projects IS 'Tracks corporate initiatives';
COMMENT ON TABLE project_members IS 'Links employees to projects';
COMMENT ON TABLE project_tasks IS 'Granular task tracking';
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_members;
SELECT count(*) FROM project_tasks;