DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit_log;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocated DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary DECIMAL(15, 2),
    role_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100)
);

CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    action_performed TEXT,
    timestamp_occured TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    row_id INTEGER
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;
GRANT SELECT ON departments TO app_user_analyst;
GRANT SELECT ON employee_details TO app_user_analyst;
GRANT SELECT ON projects TO app_user_analyst;
GRANT SELECT ON project_tasks TO app_user_analyst;
GRANT SELECT ON project_assignments TO app_user_analyst;

INSERT INTO departments (department_name, office_location, budget_allocated) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocated) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocated) VALUES ('Human Resources', 'Building C', 100000.00);

INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000.00, 'Junior Engineer');
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 65000.00, 'Marketing Lead');

INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('System Migration', 'Migrate to Postgres 16', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Q3 Campaign', 'Annual marketing push', '2023-07-01', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Database Design', 1, 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 2, 2, 80);

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Support Engineer');

INSERT INTO users_audit_log (user_name, action_performed, affected_table, row_id) VALUES ('admin', 'Created department Engineering', 'departments', 1);
INSERT INTO users_audit_log (user_name, action_performed, affected_table, row_id) VALUES ('admin', 'Created user Alice', 'employee_details', 1);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN;
ALTER TABLE users_audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_primary_lead SET DEFAULT FALSE;
ALTER TABLE users_audit_log ALTER COLUMN timestamp_occured SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments RENAME COLUMN office_location TO location_name;
ALTER TABLE projects RENAME COLUMN description TO project_summary;
ALTER TABLE employee_details RENAME COLUMN phone_number TO contact_phone;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;
ALTER TABLE project_assignments RENAME COLUMN role_in_project TO responsibility;
ALTER TABLE users_audit_log RENAME COLUMN user_name TO acting_user;