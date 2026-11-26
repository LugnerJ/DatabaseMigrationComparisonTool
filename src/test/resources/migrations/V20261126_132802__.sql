DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON employees, departments, projects, project_members, project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO project_manager;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 82000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 91000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 72000.00);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Chicago', 150000.00);

INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Website Redesign', '2023-03-15', 2, 'Planning');
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Employee Portal', '2023-06-01', 3, 'Completed');

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (1, 'Database Schema Setup', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (1, 'Server Config', 2, '2023-02-15', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (2, 'Logo Design', 3, '2023-04-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (2, 'Content Strategy', 4, '2023-04-15', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (3, 'Auth Implementation', 5, '2023-06-20', 1);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50) DEFAULT 'Main';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10) DEFAULT 'N/A';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN team_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE departments ADD COLUMN utility_cost_estimate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN janitorial_schedule VARCHAR(100);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN key_card_access_restricted BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN impact_analysis_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE employees ADD COLUMN home_office_allowance NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN mail_room_identifier VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_dependency BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_defined BOOLEAN DEFAULT FALSE;