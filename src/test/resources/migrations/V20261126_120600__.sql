DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    address VARCHAR(255),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    social_security_number VARCHAR(11)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'Building E', 400000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2020-02-01', 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2020-03-01', 2);
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', '2020-04-01', 3);
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', '2020-05-01', 4);

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects VALUES (2, 'Beta', '2023-02-01', '2023-11-30', 'Active', 2);
INSERT INTO projects VALUES (3, 'Gamma', '2023-03-01', '2023-10-31', 'Planning', 3);

INSERT INTO project_tasks VALUES (1, 1, 'Design Architecture', 101, '2023-03-01', TRUE);
INSERT INTO project_tasks VALUES (2, 1, 'Implement API', 102, '2023-04-01', FALSE);
INSERT INTO project_tasks VALUES (3, 2, 'Market Research', 103, '2023-05-01', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN comment_field TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_code INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN branch_city VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE employee_details ADD COLUMN residential_area VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_pin INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reassign_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE departments ADD COLUMN manager_email_alias VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_leader_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(15);
ALTER TABLE departments ADD COLUMN utility_cost_estimate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN milestone_date DATE;