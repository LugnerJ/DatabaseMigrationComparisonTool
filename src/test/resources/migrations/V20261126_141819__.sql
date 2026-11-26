DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT, UPDATE ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON project_tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Chicago', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Washington', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Bob', 'Johnson', 'bob.j@corp.com', 2, '2019-11-02', 70000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Alice', 'Williams', 'alice.w@corp.com', 3, '2022-05-10', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Charlie', 'Brown', 'charlie.b@corp.com', 4, '2023-01-01', 65000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-06-30', 1, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (2, 'HR Portal Update', '2024-02-01', '2024-05-15', 2, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (3, 'Marketing Campaign', '2024-03-01', '2024-08-01', 3, 'planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (4, 'Sales Optimization', '2024-04-01', '2024-09-01', 2, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (5, 'Compliance Review', '2024-05-01', '2024-12-31', 1, 'planned');

INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1001, 1, 'Setup AWS', 'Configure VPC and EC2', 101, '2024-02-15 17:00:00+00');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1002, 1, 'Migrate DB', 'Export and Import Data', 102, '2024-03-15 17:00:00+00');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1003, 2, 'Auth System', 'Update OAuth2 flow', 101, '2024-03-01 17:00:00+00');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1004, 3, 'Design Ads', 'Create visual assets', 104, '2024-04-15 17:00:00+00');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1005, 4, 'CRM Sync', 'Automate data sync', 105, '2024-05-01 17:00:00+00');

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (1, 1001, 'Initial setup looks good.', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (2, 1001, 'Confirmed, proceeded.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (3, 1002, 'Data validation failed.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (4, 1003, 'Testing phase started.', 103);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (5, 1004, 'Waiting for feedback.', 104);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 1, 102, 'Database Admin');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 2, 101, 'Senior Consultant');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (4, 3, 104, 'Design Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5, 4, 105, 'CRM Specialist');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN is_visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_tag VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN privacy_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN open_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_alert BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN legacy_system_id VARCHAR(50)