DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    hours_estimated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON office_locations TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

GRANT SELECT ON office_locations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE office_locations ADD COLUMN region VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN latitude DOUBLE PRECISION;
ALTER TABLE office_locations ADD COLUMN longitude DOUBLE PRECISION;

ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_log_active BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor DOUBLE PRECISION;
ALTER TABLE project_tasks ADD COLUMN notes_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage DOUBLE PRECISION;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_period_start DATE;
ALTER TABLE project_assignments ADD COLUMN review_period_end DATE;

INSERT INTO office_locations VALUES (1, 'New York', 'USA', 10, TRUE, 'North', '10001', 'John Doe', 'NY01', 40.7128, -74.0060);
INSERT INTO departments VALUES (1, 'Engineering', 1, 5000000.00, CURRENT_TIMESTAMP, '101', 'ENG-01', 101, 'Technical', TRUE, 50);
INSERT INTO employees VALUES (101, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2020-01-01', 95000.00, TRUE, '555-0101', 'None', '123 Tech St', 'Senior', 4, 3);
INSERT INTO projects VALUES (1, 'AI Implementation', '2023-01-01', '2023-12-31', 5, 'Internal', 101, 8, TRUE, 'Phase 1', 'github.com/project1');
INSERT INTO project_tasks VALUES (1, 1, 'Data Cleaning', 100, 'Pending', 5, '2023-06-01', 101, 1.5, 'Requires cleanup', 'Weekly');
INSERT INTO project_assignments VALUES (1, 101, 1, CURRENT_TIMESTAMP, 'Lead Developer', 100.0, 'Approved', 101, '2023-01-01', '2023-06-30');