DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    role_title VARCHAR(100),
    performance_rating INTEGER,
    office_phone VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INTEGER,
    deadline DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    description TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    hours_worked INTEGER
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, 'Senior Developer', 5, '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00, 'Lead Developer', 5, '555-0102');
INSERT INTO employees VALUES (103, 'Alice', 'Johnson', 'alice.johnson@corp.com', 2, '2019-11-05', 65000.00, 'Marketing Specialist', 4, '555-0103');
INSERT INTO tasks VALUES (5001, 101, 'Refactor Auth Module', 1, '2024-12-31', 'In Progress', 40, 'Clean up legacy code');
INSERT INTO tasks VALUES (5002, 102, 'Deploy CI/CD Pipeline', 1, '2024-12-15', 'Completed', 80, 'Automate deployment');
INSERT INTO project_assignments VALUES (9001, 101, 5001, '2024-01-01', '2024-12-31', 'Lead Architect', 120);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_level INTEGER;
ALTER TABLE tasks ADD COLUMN budget_allocation NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_segment VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN;
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(15);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET NOT NULL;
ALTER TABLE employees ADD COLUMN hire_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;