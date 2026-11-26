DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    project_name TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    assigned_role VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employee_details TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO db_admin_user;

INSERT INTO departments (dept_name, office_location, budget_limit) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, office_location, budget_limit) VALUES ('Marketing', 'London', 2000000.00);
INSERT INTO departments (dept_name, office_location, budget_limit) VALUES ('Sales', 'Tokyo', 3500000.00);

INSERT INTO employee_details (dept_id, first_name, last_name, email, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', 5);
INSERT INTO employee_details (dept_id, first_name, last_name, email, salary_grade) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', 4);
INSERT INTO employee_details (dept_id, first_name, last_name, email, salary_grade) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@corp.com', 3);

INSERT INTO projects (project_code, project_name, start_date, status, priority_level) VALUES ('P001', 'Cloud Migration', '2023-01-01', 'In-Progress', 1);
INSERT INTO projects (project_code, project_name, start_date, status, priority_level) VALUES ('P002', 'Market Expansion', '2023-02-15', 'Planned', 2);

INSERT INTO project_members (project_id, emp_id, assigned_role, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_members (project_id, emp_id, assigned_role, allocation_percentage) VALUES (1, 2, 'Developer', 80);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, completion_status) VALUES (1, 'Setup Kubernetes Cluster', 1, '2023-12-31 23:59:59', 40, 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, completion_status) VALUES (1, 'Configure Networking', 2, '2023-11-15 17:00:00', 20, 'In-Progress');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_details ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_deadline DATE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN status_history TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE project_members ADD COLUMN weekly_hours_planned INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;