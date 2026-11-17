DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_john;
DROP ROLE IF EXISTS user_jane;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_john WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_jane WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO user_john;
GRANT developer_role TO user_jane;

INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 85000);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta', 'Planning', 2);
INSERT INTO tasks (project_id, task_title, description, assigned_to, estimated_hours) VALUES (1, 'Database Schema', 'Design normalized tables', 1, 40);
INSERT INTO tasks (project_id, task_title, description, assigned_to, estimated_hours) VALUES (1, 'API Integration', 'Connect to payment gateway', 2, 80);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Reviewing the schema now.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for API keys.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN reactions VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN blockers VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN business_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN governance_board VARCHAR(100);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE tasks ADD COLUMN bug_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_assigned VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_man_days INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN spam_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_ready BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active_project_count INTEGER;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN energy_usage_metric NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE departments ADD COLUMN parking_spaces_assigned INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN seniority_level VARCHAR(20);