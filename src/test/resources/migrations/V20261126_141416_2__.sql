DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code TEXT,
    regional_headquarters TEXT,
    audit_log_enabled BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email_address TEXT UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    job_title TEXT,
    phone_number TEXT,
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    years_of_experience INTEGER,
    certification_status TEXT,
    preferred_language TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status_code TEXT,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    client_name TEXT,
    contract_value NUMERIC(15, 2),
    is_internal_project BOOLEAN DEFAULT TRUE,
    manager_employee_id INTEGER REFERENCES employee_details(employee_id),
    project_phase TEXT,
    compliance_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_assigned TEXT,
    allocation_percentage NUMERIC(5, 2),
    joined_on DATE,
    is_team_lead BOOLEAN DEFAULT FALSE,
    access_level TEXT,
    approval_status TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    assigned_to_employee_id INTEGER REFERENCES employee_details(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_weight INTEGER,
    milestone_id INTEGER,
    review_required BOOLEAN DEFAULT TRUE,
    complexity_score INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN verification_hash TEXT;
ALTER TABLE departments ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN compliance_rating INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;

ALTER TABLE employee_details ADD COLUMN middle_name TEXT;
ALTER TABLE employee_details ADD COLUMN suffix TEXT;
ALTER TABLE employee_details ADD COLUMN nationality TEXT;
ALTER TABLE employee_details ADD COLUMN blood_type TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_email TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;

INSERT INTO departments (department_id, department_name, office_location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, office_location) VALUES (2, 'Human Resources', 'Building B');
INSERT INTO departments (department_id, department_name, office_location) VALUES (3, 'Finance', 'Building C');
INSERT INTO departments (department_id, department_name, office_location) VALUES (4, 'Marketing', 'Building D');
INSERT INTO departments (department_id, department_name, office_location) VALUES (5, 'Operations', 'Building E');

INSERT INTO employee_details (employee_id, first_name, last_name, email_address, department_id) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1);
INSERT INTO employee_details (employee_id, first_name, last_name, email_address, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 2);
INSERT INTO employee_details (employee_id, first_name, last_name, email_address, department_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@company.com', 3);
INSERT INTO employee_details (employee_id, first_name, last_name, email_address, department_id) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@company.com', 4);
INSERT INTO employee_details (employee_id, first_name, last_name, email_address, department_id) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@company.com', 5);

INSERT INTO projects (project_id, project_name, department_id, manager_employee_id) VALUES (1001, 'Alpha', 1, 101);
INSERT INTO projects (project_id, project_name, department_id, manager_employee_id) VALUES (1002, 'Beta', 2, 102);
INSERT INTO projects (project_id, project_name, department_id, manager_employee_id) VALUES (1003, 'Gamma', 3, 103);
INSERT INTO projects (project_id, project_name, department_id, manager_employee_id) VALUES (1004, 'Delta', 4, 104);
INSERT INTO projects (project_id, project_name, department_id, manager_employee_id) VALUES (1005, 'Epsilon', 5, 105);

INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to_employee_id) VALUES (5001, 1001, 'Setup Database', 101);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to_employee_id) VALUES (5002, 1002, 'Draft Policies', 102);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to_employee_id) VALUES (5003, 1003, 'Budget Audit', 103);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to_employee_id) VALUES (5004, 1004, 'Ad Campaign', 104);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to_employee_id) VALUES (5005, 1005, 'Facility Audit', 105);

COMMIT;