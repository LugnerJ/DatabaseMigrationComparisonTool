DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'HR', 100000.00, 'LON');

INSERT INTO employees (employee_id, first_name, last_name, department_id, email, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, department_id, email, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob@company.com', 85000.00);

INSERT INTO projects (project_id, project_name, start_date, lead_employee_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', 101, 'ACTIVE');

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1, 1, 'Architecture Design', '2023-03-01');

INSERT INTO project_tasks (task_id, milestone_id, task_description, priority) VALUES (1, 1, 'Setup VPCs', 1);
INSERT INTO project_tasks (task_id, milestone_id, task_description, priority) VALUES (2, 1, 'Configure Load Balancers', 2);

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (1, 1, 'Starting VPC setup', 102);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'DevOps Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN weight_factor DECIMAL(5,2);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_image_url TEXT;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN sso_identifier VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN creator_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_score DECIMAL(4,2);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN janitor_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN printer_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN color_hex VARCHAR(7);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN notification_group_id INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE employees ADD COLUMN fitness_points INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN icon_name VARCHAR(50)