DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    description TEXT,
    owner_id INT REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Chicago');

INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Alice', 'Smith', 1, 'alice@company.com', 95000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Bob', 'Johnson', 1, 'bob@company.com', 85000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Charlie', 'Davis', 2, 'charlie@company.com', 75000);

INSERT INTO projects (title, priority, description) VALUES ('Database Migration', 1, 'Migrate to PostgreSQL 16');
INSERT INTO projects (title, priority, description) VALUES ('Cloud Deployment', 2, 'Move services to AWS');

INSERT INTO tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Schema Design', 'Define table structures');
INSERT INTO tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Data Import', 'Transfer legacy data');
INSERT INTO tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Infrastructure Setup', 'Configure terraform scripts');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN severity_score INT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE departments ADD COLUMN opening_year INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN progress_percent INT;
ALTER TABLE tasks ADD COLUMN dependency_id INT;
ALTER TABLE task_comments ADD COLUMN edited_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_bool BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE tasks ADD COLUMN retry_count INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE project_assignments ADD COLUMN availability_start TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE employees ADD COLUMN parking_spot INT;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE tasks ADD COLUMN automated_test_run BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_count INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN logs_link VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN sentiment_index REAL;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN bug_ticket_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN signature_text TEXT;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone_id INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sender_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN clearance_level INT;
ALTER TABLE departments ADD COLUMN meeting_room_capacity INT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN workspace_desk_id INT;