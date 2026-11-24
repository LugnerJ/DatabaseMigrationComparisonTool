DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, task_comments, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (name, description, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 1);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Initial Analysis', 'completed', 20);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Server Setup', 'in_progress', 40);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Analysis finished.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Setting up base infrastructure.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Infrastructure Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10) UNIQUE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_url TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN audit_log TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN signature_data TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN issue_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN automated_test_results TEXT;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN deleted_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20)