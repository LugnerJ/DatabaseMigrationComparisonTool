DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    employment_date DATE NOT NULL,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_logs TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, employment_date, salary_grade) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 5);
INSERT INTO employees (department_id, first_name, last_name, email, employment_date, salary_grade) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 6);
INSERT INTO projects (manager_id, title, description, start_date, status) VALUES (1, 'Database Migration', 'Migrate old system', '2023-10-01', 'IN_PROGRESS');
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, complexity_score) VALUES (1, 2, 'Schema Design', '2023-11-01', 8);
INSERT INTO task_logs (task_id, log_entry, user_performed) VALUES (1, 'Initial phase started', 'admin');
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (2, 1, 'Lead Developer', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN duration_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN auto_assign_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE task_logs ADD COLUMN modification_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE task_logs ADD COLUMN environment_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(50)