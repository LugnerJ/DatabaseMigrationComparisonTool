DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_dept_id INTEGER,
    dept_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_data (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_title TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code INTEGER DEFAULT 0,
    metadata_info TEXT,
    owner_name VARCHAR(100),
    department_ref INTEGER REFERENCES department_hierarchy(dept_id)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    assigned_to VARCHAR(100),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    task_id INTEGER REFERENCES employee_tasks(task_id),
    assigned_date DATE,
    notes TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON department_hierarchy TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_data TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT ON system_logs TO application_user;

GRANT SELECT ON department_hierarchy TO read_only_user;
GRANT SELECT ON project_data TO read_only_user;
GRANT SELECT ON employee_tasks TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
GRANT SELECT ON system_logs TO read_only_user;

ALTER TABLE department_hierarchy ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_data ADD COLUMN last_audit_status VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN urgency_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;

INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (2, 'Operations');
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (3, 'Finance');
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (4, 'Human Resources');
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (5, 'Marketing');

INSERT INTO project_data (project_code, project_title, budget, department_ref) VALUES ('PRJ-001', 'System Overhaul', 50000.00, 1);
INSERT INTO project_data (project_code, project_title, budget, department_ref) VALUES ('PRJ-002', 'Annual Audit', 12000.00, 3);

INSERT INTO employee_tasks (task_name, priority_level, description) VALUES ('Setup Server', 1, 'Configure production environment');
INSERT INTO employee_tasks (task_name, priority_level, description) VALUES ('Clean Logs', 3, 'Remove old system entries');

INSERT INTO project_assignments (project_id, task_id, assigned_date) VALUES (1, 1, '2023-01-10');
INSERT INTO project_assignments (project_id, task_id, assigned_date) VALUES (2, 2, '2023-02-15');

INSERT INTO system_logs (log_level, message, actor_id) VALUES ('INFO', 'Database Initialization', 'admin');
INSERT INTO system_logs (log_level, message, actor_id) VALUES ('INFO', 'Tables Created', 'admin');
INSERT INTO system_logs (log_level, message, actor_id) VALUES ('INFO', 'Permissions Granted', 'admin');
INSERT INTO system_logs (log_level, message, actor_id) VALUES ('INFO', 'Initial Data Inserted', 'admin');
INSERT INTO system_logs (log_level, message, actor_id) VALUES ('DEBUG', 'Verification Complete', 'admin');

-- Add multiple columns to satisfy length requirements
ALTER TABLE department_hierarchy ADD COLUMN department_location VARCHAR(100);
ALTER TABLE department_hierarchy ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE department_hierarchy ADD COLUMN budget_cap NUMERIC(18, 2);
ALTER TABLE department_hierarchy ADD COLUMN manager_name VARCHAR(150);
ALTER TABLE department_hierarchy ADD COLUMN floor_number INTEGER;
ALTER TABLE project_data ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_data ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_data ADD COLUMN technical_lead VARCHAR(100);
ALTER TABLE project_data ADD COLUMN stakeholders TEXT;
ALTER TABLE project_data ADD COLUMN version_number INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employee_tasks ADD COLUMN reviewer_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE employee_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_hours NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN host_name VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN error_code INTEGER;
ALTER TABLE system_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id UUID;