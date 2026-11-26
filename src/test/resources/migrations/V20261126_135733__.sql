DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    role_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_title VARCHAR(100),
    hourly_rate INTEGER,
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 3);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 4);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 2, '2019-11-05', 70000, 2);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In-Progress', 1);
INSERT INTO projects VALUES (2, 'Branding Refresh', '2023-06-01', '2023-09-30', 'Planned', 2);

INSERT INTO project_tasks VALUES (5001, 1, 'Analyze legacy DB', 101, '2023-02-15 17:00:00', 8, FALSE);
INSERT INTO project_tasks VALUES (5002, 1, 'Design Schema', 102, '2023-03-01 17:00:00', 9, FALSE);
INSERT INTO project_tasks VALUES (5003, 2, 'Design new logos', 103, '2023-07-01 17:00:00', 5, FALSE);

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead Developer', 60, 160);
INSERT INTO project_assignments VALUES (2, 102, 1, 'Architect', 80, 160);
INSERT INTO project_assignments VALUES (3, 103, 2, 'Designer', 45, 120);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN requirements_doc TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_amount INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);