DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Chicago');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000);

INSERT INTO projects (project_name, manager_id, budget_allocated) VALUES ('Cloud Migration', 1, 200000);
INSERT INTO projects (project_name, manager_id, budget_allocated) VALUES ('Q4 Marketing Campaign', 3, 150000);

INSERT INTO tasks (project_id, task_name, assigned_to, progress_percentage) VALUES (1, 'Refactor Database Schema', 1, 50);
INSERT INTO tasks (project_id, task_name, assigned_to, progress_percentage) VALUES (1, 'Setup CI/CD Pipeline', 2, 20);
INSERT INTO tasks (project_id, task_name, assigned_to, progress_percentage) VALUES (2, 'Draft Social Media Posts', 3, 10);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting refactoring work.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Let me know if you need help with indices.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'CI/CD pipeline architecture finalized.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE employees ADD COLUMN certification_list VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating DECIMAL(3, 2);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN dependency_ids VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN resource_cost_rate INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE tasks ADD COLUMN automated_testing_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_crew_assigned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date_override DATE;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_system_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_alarm_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date_override DATE;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_owner VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN role_seniority VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;