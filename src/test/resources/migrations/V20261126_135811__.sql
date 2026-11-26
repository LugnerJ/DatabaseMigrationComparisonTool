DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER,
    priority INTEGER,
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id),
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_to FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 150000.00, 'Chicago');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 95000, 1, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 85000, 1, 'Software Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', '2019-07-10', 70000, 2, 'Marketing Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 'In Progress', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority) VALUES (2, 'Website Redesign', '2023-09-01', '2023-12-31', 'Planning', 103, 2);

INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1, 101, 'Manager', '2023-06-01');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1, 102, 'Developer', '2023-06-05');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (2, 103, 'Lead', '2023-09-01');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Infrastructure Setup', 102, '2023-07-01', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 1, 'Data Migration', 102, '2023-08-01', FALSE, 120);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (3, 2, 'UI Design', 103, '2023-10-01', FALSE, 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_role_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_checkin_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN military_service BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(255);
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTERVAL;
ALTER TABLE project_tasks ADD COLUMN blocking_issues TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_report TEXT;
ALTER TABLE project_members ADD COLUMN certification_level INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN design_doc_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN janitorial_service_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN visitor_policy VARCHAR(255);
ALTER TABLE projects ADD COLUMN legal_terms_summary TEXT;
ALTER TABLE projects ADD COLUMN patent_disclosure_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN architectural_impact_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_privacy_level VARCHAR(50);