DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    office_number INTEGER,
    floor_level INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE,
    salary DECIMAL(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    status VARCHAR(20),
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    milestone_date DATE,
    client_name VARCHAR(150),
    contract_type VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(20),
    estimated_hours DECIMAL(5, 2),
    actual_hours DECIMAL(5, 2),
    category VARCHAR(50),
    comments TEXT,
    dependencies VARCHAR(255),
    created_by VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN access_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_date DATE;
ALTER TABLE project_members ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_run_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, DEFAULT, DEFAULT, 'John Doe', 101, 1, 'ENG01', 99, 101, TRUE, '9-5');
INSERT INTO employees VALUES (101, 'Jane', 'Smith', 'jane.smith@corp.com', '2020-01-15', 85000.00, 1, 'Senior Developer', '555-0101', '123 Main St', 'Tech City', '12345', 'Active', 'Mom', 'A123', 'jane.s@alt.com', 'url_a', 'Java, SQL', 'O+');
INSERT INTO projects VALUES (5001, 'Migration Project', '2023-01-01', '2024-01-01', 100000.00, 'In Progress', 1, 101, 1, 'DB Migration', '2023-12-01', 'Global Corp', 'Fixed Price', 'Grant X', 5, 'Tag A', 'Group 1', 10);
INSERT INTO project_tasks VALUES (9001, 5001, 'Schema Design', 101, '2023-06-01', FALSE, 'High', 40.0, 10.0, 'Technical', 'Initial phase', 'None', 'Admin', TRUE, 0, 1, 'None', 999);