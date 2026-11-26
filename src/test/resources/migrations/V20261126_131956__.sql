DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status_code VARCHAR(50),
    deadline_ts TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performance_rating INTEGER
);

CREATE TABLE audit_records (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_at TIMESTAMP,
    actor_name VARCHAR(100)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_details TEXT,
    log_severity INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO manager_role;
GRANT SELECT ON audit_records TO manager_role;
GRANT SELECT, INSERT ON project_logs TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_assignments TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Engineering', 101, 500000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Human Resources', 102, 200000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Marketing', 103, 350000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Sales', 104, 400000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Support', 105, 150000.00);

INSERT INTO employee_details (dept_id, first_name, last_name, email_address, hire_date, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 5);
INSERT INTO employee_details (dept_id, first_name, last_name, email_address, hire_date, salary_grade) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 4);
INSERT INTO employee_details (dept_id, first_name, last_name, email_address, hire_date, salary_grade) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-20', 3);
INSERT INTO employee_details (dept_id, first_name, last_name, email_address, hire_date, salary_grade) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-02-01', 6);
INSERT INTO employee_details (dept_id, first_name, last_name, email_address, hire_date, salary_grade) VALUES (4, 'Edward', 'Norton', 'edward@company.com', '2023-01-01', 4);

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Alpha', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Beta', '2024-02-01', '2024-06-01', 2, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Gamma', '2024-03-01', '2024-09-01', 3, 4);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, status_code, deadline_ts) VALUES (1, 'Database Migration', 40, 'OPEN', '2024-04-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status_code, deadline_ts) VALUES (1, 'API Design', 80, 'IN_PROGRESS', '2024-05-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status_code, deadline_ts) VALUES (2, 'UI Prototyping', 20, 'PENDING', '2024-03-15 12:00:00');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status_code, deadline_ts) VALUES (3, 'Market Analysis', 60, 'OPEN', '2024-04-15 17:00:00');

INSERT INTO task_assignments (task_id, emp_id, performance_rating) VALUES (1, 2, 5);
INSERT INTO task_assignments (task_id, emp_id, performance_rating) VALUES (2, 2, 4);
INSERT INTO task_assignments (task_id, emp_id, performance_rating) VALUES (3, 3, 5);
INSERT INTO task_assignments (task_id, emp_id, performance_rating) VALUES (4, 4, 3);

INSERT INTO audit_records (table_name, action_type, changed_at, actor_name) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_records (table_name, action_type, changed_at, actor_name) VALUES ('employee_details', 'INSERT', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_records (table_name, action_type, changed_at, actor_name) VALUES ('task_assignments', 'INSERT', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_records (table_name, action_type, changed_at, actor_name) VALUES ('project_tasks', 'INSERT', CURRENT_TIMESTAMP, 'admin');

INSERT INTO project_logs (project_id, log_details, log_severity) VALUES (1, 'Initial migration setup completed', 1);
INSERT INTO project_logs (project_id, log_details, log_severity) VALUES (2, 'UI review meeting scheduled', 2);
INSERT INTO project_logs (project_id, log_details, log_severity) VALUES (3, 'Data collection started', 1);

ALTER TABLE employee_details ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE audit_records ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN log_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE task_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;

ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN review_notes TEXT;
ALTER TABLE audit_records ADD COLUMN record_count INTEGER;
ALTER TABLE employee_details ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;

UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;
UPDATE projects SET is_confidential = FALSE WHERE project_id = 2;
UPDATE employee_details SET bio = 'Senior Engineer' WHERE emp_id = 1;
UPDATE employee_details SET bio = 'Junior Developer' WHERE emp_id = 2;
UPDATE project_tasks SET priority_weight = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_weight = 5 WHERE task_id = 2;
UPDATE task_assignments SET completion_percentage = 100 WHERE assignment_id = 1;
UPDATE task_assignments SET completion_percentage = 50 WHERE assignment_id = 2;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 2;

UPDATE projects SET project_phase = 'DEVELOPMENT' WHERE project_id = 1;
UPDATE projects SET project_phase = 'PLANNING' WHERE project_id = 2;
UPDATE project_tasks SET is_automated = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_automated = FALSE WHERE task_id = 2;
UPDATE project_logs SET log_source = 'SYSTEM_AUTO' WHERE log_id = 1;
UPDATE project_logs SET log_source = 'USER_MANUAL' WHERE log_id = 2;
UPDATE audit_records SET record_count = 1 WHERE audit_id = 1;
UPDATE audit_records SET record_count = 5 WHERE audit_id = 2;
UPDATE employee_details SET security_clearance = 'LEVEL_1' WHERE emp_id = 1;
UPDATE employee_details SET security_clearance = 'LEVEL_2' WHERE emp_id = 2;