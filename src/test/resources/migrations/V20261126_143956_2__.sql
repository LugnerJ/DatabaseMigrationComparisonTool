DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_groups;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_data;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app_user;

CREATE TABLE department_data (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_head VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES department_data(dept_id),
    hire_date DATE,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_groups (
    group_id INTEGER PRIMARY KEY,
    group_name VARCHAR(100),
    lead_id INTEGER REFERENCES employee_records(emp_id),
    is_active BOOLEAN
);

CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    group_id INTEGER REFERENCES project_groups(group_id),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_records(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_name VARCHAR(100),
    hours_allocated DECIMAL(10, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_affected VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON department_data TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_groups TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
GRANT SELECT, INSERT ON audit_logs TO service_app_user;

ALTER TABLE department_data ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE project_groups ADD COLUMN parent_group_id INTEGER;
ALTER TABLE project_details ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;

INSERT INTO department_data (dept_id, dept_name, dept_head, budget_code, internal_code) VALUES (1, 'Engineering', 'Alice Smith', 1001, 'ENG-01');
INSERT INTO department_data (dept_id, dept_name, dept_head, budget_code, internal_code) VALUES (2, 'Marketing', 'Bob Jones', 1002, 'MKT-01');

INSERT INTO employee_records (emp_id, full_name, email, salary_grade, dept_id, hire_date, phone_number) VALUES (101, 'John Doe', 'john.doe@org.com', 5, 1, '2023-01-15', '555-0101');
INSERT INTO employee_records (emp_id, full_name, email, salary_grade, dept_id, hire_date, phone_number) VALUES (102, 'Jane Roe', 'jane.roe@org.com', 6, 2, '2023-02-20', '555-0102');

INSERT INTO project_groups (group_id, group_name, lead_id, is_active) VALUES (10, 'Cloud Migration', 101, TRUE);
INSERT INTO project_groups (group_id, group_name, lead_id, is_active) VALUES (11, 'Brand Refresh', 102, TRUE);

INSERT INTO project_details (project_id, project_title, start_date, end_date, priority_level, group_id, security_classification) VALUES (501, 'AWS Migration', '2024-01-01', '2024-12-31', 1, 10, 'CONFIDENTIAL');
INSERT INTO project_details (project_id, project_title, start_date, end_date, priority_level, group_id, security_classification) VALUES (502, 'Logo Design', '2024-03-01', '2024-06-01', 2, 11, 'PUBLIC');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1001, 501, 'Provision VPC', 101, '2024-02-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1002, 502, 'Draft Sketches', 102, '2024-03-15', 20);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated, entry_date) VALUES (1, 501, 101, 'Lead Architect', 160.00, '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated, entry_date) VALUES (2, 502, 102, 'Designer', 80.00, '2024-03-01');

INSERT INTO audit_logs (event_type, table_affected, actor_name, severity_level) VALUES ('CREATE_TABLE', 'ALL', 'SystemAdmin', 1);
INSERT INTO audit_logs (event_type, table_affected, actor_name, severity_level) VALUES ('USER_CREATION', 'auth', 'SystemAdmin', 2);

-- Finalizing database schema structure by ensuring indices exist for performance
CREATE INDEX idx_emp_dept ON employee_records(dept_id);
CREATE INDEX idx_proj_group ON project_details(group_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id)