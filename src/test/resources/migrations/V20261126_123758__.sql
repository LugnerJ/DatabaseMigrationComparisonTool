DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS task_dependency_map;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS analytics_reader;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_hierarchy (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    parent_department_id INTEGER,
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES department_hierarchy(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade SMALLINT
);
CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    project_title TEXT,
    start_date DATE,
    estimated_end_date DATE,
    manager_id INTEGER REFERENCES employee_records(employee_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employee_records(employee_id),
    due_date TIMESTAMP,
    status_code VARCHAR(20)
);
CREATE TABLE task_dependency_map (
    dependency_id SERIAL PRIMARY KEY,
    preceding_task_id INTEGER REFERENCES project_tasks(task_id),
    succeeding_task_id INTEGER REFERENCES project_tasks(task_id),
    lag_days INTEGER DEFAULT 0
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    review_date DATE,
    performance_score FLOAT,
    reviewer_comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    role_description VARCHAR(100),
    allocation_percentage FLOAT
);
INSERT INTO department_hierarchy (department_id, department_name, budget_allocation) VALUES (1, 'Engineering', 5000000.00);
INSERT INTO department_hierarchy (department_id, department_name, budget_allocation) VALUES (2, 'Sales', 2000000.00);
INSERT INTO employee_records (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 5);
INSERT INTO project_metadata (project_code, project_title, priority_level) VALUES ('ALPHA', 'Cloud Migration', 1);
INSERT INTO project_tasks (project_id, task_description, status_code) VALUES (1, 'Setup Terraform', 'OPEN');
INSERT INTO employee_performance_logs (employee_id, review_date, performance_score) VALUES (1, '2023-01-01', 9.5);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
GRANT SELECT ON department_hierarchy TO analytics_reader;
GRANT SELECT ON employee_records TO analytics_reader;
GRANT SELECT ON project_metadata TO analytics_reader;
GRANT SELECT ON project_tasks TO analytics_reader;
GRANT SELECT ON task_dependency_map TO analytics_reader;
GRANT SELECT ON employee_performance_logs TO analytics_reader;
GRANT SELECT ON project_assignments TO analytics_reader;
GRANT ALL PRIVILEGES ON TABLE department_hierarchy TO application_svc;
GRANT ALL PRIVILEGES ON TABLE employee_records TO application_svc;
GRANT ALL PRIVILEGES ON TABLE project_metadata TO application_svc;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_svc;
GRANT ALL PRIVILEGES ON TABLE task_dependency_map TO application_svc;
GRANT ALL PRIVILEGES ON TABLE employee_performance_logs TO application_svc;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_svc;
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN internal_budget DECIMAL(15, 2);
ALTER TABLE project_metadata ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_metadata ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN architectural_style VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE department_hierarchy ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE department_hierarchy ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE department_hierarchy ADD COLUMN is_remote_capable BOOLEAN;
ALTER TABLE department_hierarchy ADD COLUMN facility_floor INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN max_headcount INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employee_performance_logs ADD COLUMN kv_data_json TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN training_hours_completed FLOAT;
ALTER TABLE employee_performance_logs ADD COLUMN promotion_recommendation BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN bonus_percentage FLOAT;
ALTER TABLE task_dependency_map ADD COLUMN transition_type VARCHAR(20);
ALTER TABLE task_dependency_map ADD COLUMN required_skill_id INTEGER;
ALTER TABLE task_dependency_map ADD COLUMN dependency_note TEXT;
ALTER TABLE task_dependency_map ADD COLUMN system_auto_generated BOOLEAN;
ALTER TABLE task_dependency_map ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employee_records ALTER COLUMN salary_grade SET DEFAULT 1;
ALTER TABLE project_metadata ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'PENDING';
ALTER TABLE department_hierarchy ALTER COLUMN is_remote_capable SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN overtime_eligible SET DEFAULT FALSE;
ALTER TABLE employee_performance_logs ALTER COLUMN performance_score SET DEFAULT 0.0;
ALTER TABLE task_dependency_map ALTER COLUMN system_auto_generated SET DEFAULT FALSE;
ALTER TABLE task_dependency_map ALTER COLUMN approval_required SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN qa_passed SET DEFAULT FALSE;
ALTER TABLE employee_records ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_metadata ALTER COLUMN risk_assessment_score SET DEFAULT 0;