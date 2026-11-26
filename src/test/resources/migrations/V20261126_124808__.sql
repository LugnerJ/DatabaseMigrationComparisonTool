DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS project_staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    description TEXT,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    task_category VARCHAR(50),
    complexity_score INTEGER,
    review_required BOOLEAN,
    approval_status VARCHAR(20),
    notes TEXT,
    milestone_id INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;

GRANT SELECT ON TABLE departments TO project_staff_user;
GRANT SELECT ON TABLE employees TO project_staff_user;
GRANT SELECT ON TABLE projects TO project_staff_user;
GRANT SELECT ON TABLE project_members TO project_staff_user;
GRANT SELECT, UPDATE(completion_percentage, actual_hours, notes) ON TABLE project_tasks TO project_staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000, 1);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 'In Progress', 101);
INSERT INTO project_tasks VALUES (1001, 1, 'Infrastructure Setup', 102, '2023-08-01', 1, 40, 10, 25, 'Configure VPC', 'Admin', 'Admin', TRUE, 'DevOps', 5, FALSE, 'Pending', 'Initial setup', 1);
INSERT INTO project_tasks VALUES (1002, 1, 'Database Migration', 102, '2023-09-01', 1, 80, 0, 0, 'Migrate RDS', 'Admin', 'Admin', TRUE, 'Database', 8, TRUE, 'Pending', 'Migration planning', 1);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_comment TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_delegated BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_time INTERVAL;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN utility_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN visitor_access_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;