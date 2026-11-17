DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    office_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    total_estimated_hours INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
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
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_assignment_date DATE;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, DEFAULT, DEFAULT, 'ENG-001');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, DEFAULT, DEFAULT, 'MKT-001');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, TRUE, 5, '555-0101', 'AB123456');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, TRUE, 3, '555-0102', 'CD789012');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In-Progress', 2000, 1);
INSERT INTO tasks VALUES (1001, 1, 'Configure Load Balancers', 1, '2023-06-01', 102, 3, 'Use cloud native tools');
INSERT INTO task_comments VALUES (5001, 1001, 102, 'Load balancer configuration completed.', DEFAULT, TRUE);
INSERT INTO project_assignments VALUES (1, 1, 102, 'Lead Developer', 100, '2023-01-01');
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code CHAR(3);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_assignment_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN open_to_public BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN tags_array TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;