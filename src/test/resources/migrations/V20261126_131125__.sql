DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_security;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_security (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    email_address VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_login_date TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_manager_id INTEGER REFERENCES users_security(user_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users_security(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_employees (
    link_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users_security(user_id),
    hire_date DATE
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON department_employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO users_security (username, hashed_password, email_address) VALUES ('admin', 'iAmAHighlySecure!Password!1', 'admin@corp.com');
INSERT INTO users_security (username, hashed_password, email_address) VALUES ('jdoe', 'iAmAHighlySecure!Password!1', 'jdoe@corp.com');
INSERT INTO projects (project_id, project_title, start_date, end_date, priority_level, assigned_manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_title, start_date, end_date, priority_level, assigned_manager_id) VALUES (102, 'Data Warehouse', '2023-06-01', '2024-06-01', 2, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours) VALUES (1, 101, 'Setup environment', 40.0, 35.5);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours) VALUES (2, 101, 'Data sync', 80.0, 78.0);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours) VALUES (3, 102, 'Table definition', 20.0, 15.0);
INSERT INTO project_assignments (assignment_id, user_id, project_id, role_description) VALUES (1, 2, 101, 'Lead Developer');
INSERT INTO department_employees (link_id, dept_id, user_id, hire_date) VALUES (1, 1, 1, '2020-01-15');
INSERT INTO department_employees (link_id, dept_id, user_id, hire_date) VALUES (2, 1, 2, '2021-03-22');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_security ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE department_employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE users_security ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comment_field TEXT;
ALTER TABLE department_employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN classification_tier VARCHAR(10);
ALTER TABLE users_security ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE department_employees ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE users_security ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE department_employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE users_security ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_external_client_funded BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE department_employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE users_security ADD COLUMN security_question_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_virtual_office BOOLEAN DEFAULT FALSE;
ALTER TABLE users_security ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN developer_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE department_employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN branch_office_id INTEGER;
ALTER TABLE users_security ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE department_employees ADD COLUMN emergency_contact_name VARCHAR(255)