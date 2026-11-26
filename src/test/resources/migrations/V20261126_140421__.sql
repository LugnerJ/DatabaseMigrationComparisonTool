DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary_grade INTEGER DEFAULT 1,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 3
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_description TEXT,
    assignment_start DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    due_date TIMESTAMP,
    status_code VARCHAR(20) DEFAULT 'PENDING'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_id INTEGER,
    allocation_percentage INTEGER DEFAULT 100,
    assignment_type VARCHAR(50)
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employee_profiles TO manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;

ALTER TABLE projects ADD COLUMN status_history TEXT DEFAULT 'INITIALIZED';
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_department_id INTEGER;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employee_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN access_level VARCHAR(10) DEFAULT 'STANDARD';
ALTER TABLE employee_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;

ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN external_vendor_name VARCHAR(100);

INSERT INTO departments (department_name, location_code) VALUES ('Engineering', 'HQ-A');
INSERT INTO departments (department_name, location_code) VALUES ('Human Resources', 'HQ-B');
INSERT INTO departments (department_name, location_code) VALUES ('Operations', 'OFF-1');
INSERT INTO departments (department_name, location_code) VALUES ('Marketing', 'OFF-2');
INSERT INTO departments (department_name, location_code) VALUES ('Finance', 'HQ-C');

INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'jdoe@company.com', '2020-01-01');
INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jsmith@company.com', '2021-03-15');
INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('Bob', 'Johnson', 'bjohnson@company.com', '2022-07-20');
INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('Alice', 'Brown', 'abrown@company.com', '2023-05-10');
INSERT INTO employee_profiles (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Davis', 'cdavis@company.com', '2024-02-01');

INSERT INTO projects (project_title, start_date, budget) VALUES ('Migration Alpha', '2024-01-01', 50000.00);
INSERT INTO projects (project_title, start_date, budget) VALUES ('System Beta', '2024-06-01', 75000.00);
INSERT INTO projects (project_title, start_date, budget) VALUES ('Cloud Shift', '2024-09-01', 120000.00);
INSERT INTO projects (project_title, start_date, budget) VALUES ('Database Upgrade', '2024-11-01', 30000.00);
INSERT INTO projects (project_title, start_date, budget) VALUES ('Security Audit', '2024-12-01', 45000.00);

INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (1, 'Requirement Analysis', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (1, 'Schema Design', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (2, 'Infrastructure Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (3, 'Data Migration', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status_code) VALUES (5, 'Vulnerability Scan', 'PENDING');