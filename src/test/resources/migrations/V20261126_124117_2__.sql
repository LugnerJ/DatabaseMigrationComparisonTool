DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS db_read_only_user;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    is_operational BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(50)
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    assignment_date DATE,
    notes TEXT
);
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON office_locations TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON departments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO db_admin_user;
GRANT SELECT ON office_locations TO db_read_only_user;
GRANT SELECT ON departments TO db_read_only_user;
GRANT SELECT ON employees TO db_read_only_user;
GRANT SELECT ON employee_tasks TO db_read_only_user;
GRANT SELECT ON project_assignments TO db_read_only_user;
INSERT INTO office_locations (location_id, location_name, city, country) VALUES (1, 'HQ', 'New York', 'USA');
INSERT INTO office_locations (location_id, location_name, city, country) VALUES (2, 'EU Branch', 'Berlin', 'Germany');
INSERT INTO departments (dept_id, dept_name, location_id, budget) VALUES (10, 'Engineering', 1, 500000);
INSERT INTO departments (dept_id, dept_name, location_id, budget) VALUES (20, 'Sales', 2, 300000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (1001, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 10, 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (1002, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 10, 92000, 'Architect');
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority_level, status) VALUES (501, 1001, 'System upgrade', 1, 'In Progress');
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority_level, status) VALUES (502, 1002, 'API integration', 2, 'Pending');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_in_project) VALUES (9001, 'Alpha', 1001, 'Lead');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_in_project) VALUES (9002, 'Beta', 1002, 'Support');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN office_square_footage INTEGER;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE office_locations ADD COLUMN is_high_security BOOLEAN;
ALTER TABLE office_locations ADD COLUMN renovation_year INTEGER;
ALTER TABLE office_locations ADD COLUMN primary_utility_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE office_locations ADD COLUMN solar_panels_installed BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN union_represented BOOLEAN;
ALTER TABLE departments ADD COLUMN satellite_office_id INTEGER;
ALTER TABLE departments ADD COLUMN diversity_index_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN required_compliance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN training_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_research_oriented BOOLEAN;
ALTER TABLE departments ADD COLUMN project_management_tool_url VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN requires_peer_review BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN time_spent_so_far INTEGER;
ALTER TABLE employee_tasks ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blocker_status VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN resource_dependency_ids TEXT;
ALTER TABLE employee_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN estimated_contribution_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours_accrued INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_management_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_feedback_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN primary_tech_stack_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_tech_stack_id INTEGER