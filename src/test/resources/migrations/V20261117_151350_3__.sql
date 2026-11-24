DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    location_city VARCHAR(100),
    budget_code VARCHAR(50),
    is_operational BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES company_departments(department_id),
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 92000.00);
INSERT INTO company_departments (department_name, manager_id, location_city) VALUES ('Engineering', 1, 'New York');
INSERT INTO projects (project_name, start_date, lead_id, department_id, status) VALUES ('Migration Alpha', '2023-01-01', 2, 1, 'Active');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level, estimated_hours) VALUES (1, 1, 'Setup DB', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level, estimated_hours) VALUES (1, 2, 'Design Schema', 2, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level, estimated_hours) VALUES (1, 1, 'Review Constraints', 3, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level, estimated_hours) VALUES (1, 2, 'Index Optimization', 1, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level, estimated_hours) VALUES (1, 1, 'User Testing', 2, 40);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN creation_log TEXT;
ALTER TABLE project_tasks ADD COLUMN task_metadata VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT DEFAULT 1.0;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_window VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN change_request_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN business_justification TEXT;
ALTER TABLE project_tasks ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_key VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE project_tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN patch_version_required VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_step TEXT;
ALTER TABLE project_tasks ADD COLUMN support_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_updated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN hardware_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN software_license_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN debug_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN performance_impact VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN capacity_plan_ref VARCHAR(100)