DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS internal_projects;
DROP TABLE IF EXISTS departmental_units;
DROP TABLE IF EXISTS security_logs;
DROP TABLE IF EXISTS access_records;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS audit_trails;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departmental_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    cost_center_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE internal_projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    unit_id INTEGER REFERENCES departmental_units(unit_id),
    status VARCHAR(50)
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departmental_units(unit_id),
    hiring_date DATE,
    salary_grade INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES internal_projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES internal_projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    priority_level INTEGER,
    deadline_date DATE
);

CREATE TABLE security_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(100),
    recorded_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE access_records (
    record_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    access_point VARCHAR(255),
    ip_address VARCHAR(45),
    is_authorized BOOLEAN
);

CREATE TABLE resource_allocation (
    allocation_id INTEGER PRIMARY KEY,
    resource_name VARCHAR(255),
    assigned_project_id INTEGER REFERENCES internal_projects(project_id),
    allocation_amount INTEGER,
    allocation_date DATE
);

CREATE TABLE audit_trails (
    audit_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_performed VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES internal_projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    hours_allocated NUMERIC(10, 2),
    phase_name VARCHAR(50)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departmental_units TO analyst_user;
GRANT SELECT ON internal_projects TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON resource_allocation TO analyst_user;
GRANT SELECT ON audit_trails TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON internal_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON security_logs TO manager_user;

INSERT INTO departmental_units (unit_id, unit_name, cost_center_code) VALUES (1, 'Engineering', 'ENG-001');
INSERT INTO departmental_units (unit_id, unit_name, cost_center_code) VALUES (2, 'Marketing', 'MKT-002');
INSERT INTO departmental_units (unit_id, unit_name, cost_center_code) VALUES (3, 'Finance', 'FIN-003');
INSERT INTO departmental_units (unit_id, unit_name, cost_center_code) VALUES (4, 'Operations', 'OPS-004');
INSERT INTO departmental_units (unit_id, unit_name, cost_center_code) VALUES (5, 'HR', 'HR-005');

INSERT INTO internal_projects (project_id, project_title, budget_limit, unit_id) VALUES (101, 'Cloud Migration', 50000.00, 1);
INSERT INTO internal_projects (project_id, project_title, budget_limit, unit_id) VALUES (102, 'Brand Refresh', 25000.00, 2);
INSERT INTO internal_projects (project_id, project_title, budget_limit, unit_id) VALUES (103, 'Q4 Audit', 10000.00, 3);

INSERT INTO user_profiles (user_id, full_name, email_address, department_id) VALUES (1, 'Alice Smith', 'alice@company.com', 1);
INSERT INTO user_profiles (user_id, full_name, email_address, department_id) VALUES (2, 'Bob Jones', 'bob@company.com', 2);
INSERT INTO user_profiles (user_id, full_name, email_address, department_id) VALUES (3, 'Charlie Brown', 'charlie@company.com', 3);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (5001, 101, 1, 'Configure Database', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (5002, 101, 1, 'Schema Optimization', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (5003, 102, 2, 'Design Assets', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority_level) VALUES (5004, 103, 3, 'Validate Ledgers', 1);

INSERT INTO resource_allocation (allocation_id, resource_name, assigned_project_id, allocation_amount) VALUES (1, 'Server Cluster', 101, 5);
INSERT INTO resource_allocation (allocation_id, resource_name, assigned_project_id, allocation_amount) VALUES (2, 'Design Software', 102, 10);
INSERT INTO resource_allocation (allocation_id, resource_name, assigned_project_id, allocation_amount) VALUES (3, 'Audit Tools', 103, 2);

ALTER TABLE internal_projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE security_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE departmental_units ADD COLUMN region_code VARCHAR(10) DEFAULT 'US';
ALTER TABLE resource_allocation ADD COLUMN vendor_name VARCHAR(255) DEFAULT 'Internal';
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE access_records ADD COLUMN device_type VARCHAR(50) DEFAULT 'Desktop';
ALTER TABLE audit_trails ADD COLUMN module_name VARCHAR(100) DEFAULT 'Core';
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;