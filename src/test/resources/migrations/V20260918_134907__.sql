DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    budget_allocated INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    commenter_id INT REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Design', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) 
VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 90000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) 
VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 85000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) 
VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2022-06-10', 70000, 'active');

INSERT INTO projects (name, description, start_date, end_date, priority, budget_allocated)
VALUES ('Alpha Project', 'Core architecture update', '2023-01-01', '2023-12-31', 1, 100000);
INSERT INTO projects (name, description, start_date, end_date, priority, budget_allocated)
VALUES ('Beta Project', 'UI redesign', '2023-02-01', '2023-08-01', 2, 50000);

INSERT INTO tasks (project_id, assigned_to, title, details, due_date, severity_level)
VALUES (1, 1, 'Setup DB', 'Initialize Postgres 16', '2023-02-15', 1);
INSERT INTO tasks (project_id, assigned_to, title, details, due_date, severity_level)
VALUES (1, 2, 'Write Queries', 'Optimize indexing', '2023-03-01', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN max_occupancy INT;
ALTER TABLE project_assignments ADD COLUMN skills_required VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN billing_rate INT;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(500);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN deadline_extension_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(500);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deployed_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INT;
ALTER TABLE project_assignments ADD COLUMN vacation_coverage_id INT;
ALTER TABLE task_comments ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_load_balance_score INT;
ALTER TABLE project_assignments ADD COLUMN peer_review_id INT;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN ip_rights_status VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_weight INT;
ALTER TABLE tasks ADD COLUMN error_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_controlled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN seniority_modifier INT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN encryption_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INT;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN partner_org VARCHAR(255);
ALTER TABLE tasks ADD COLUMN log_retention_days INT;
ALTER TABLE tasks ADD COLUMN performance_metric_id INT;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE departments ADD COLUMN parking_lot_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN equipment_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN protocol_version VARCHAR(10);