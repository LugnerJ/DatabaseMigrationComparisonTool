DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    metadata_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(50),
    tags TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_company VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN last_update_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notification_sent BOOLEAN;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_metadata TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES ('HR', 'Human Resources', 'New York', 500000.00);
INSERT INTO departments VALUES ('IT', 'Information Technology', 'San Francisco', 2000000.00);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-01', 75000.00, TRUE, 'IT', 'Quincy', '555-0101', 101, 5, '2023-10-01 10:00:00', 'Jane Doe', '555-0102', 'Full-Time', 'P123', 'H456');
INSERT INTO projects VALUES (10, 'Migration Project', '2024-01-01', '2024-12-31', 1, 'In Progress', 'Corporate', 'TechCo', 'http://wiki.local', 100000.00, 20000.00, 'USD', 'PROJ-001', 9, 2, 1);
INSERT INTO project_tasks VALUES (100, 10, 'Setup Database', 1, '2024-02-01', FALSE, 10, NULL, 40, 5, TRUE, 1, 'Initial setup', '/path/to/doc', 'admin', FALSE);
INSERT INTO project_assignments VALUES (1000, 10, 1, 'Lead Developer', 160);