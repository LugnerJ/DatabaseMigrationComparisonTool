DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    PRIMARY KEY (project_id, employee_id)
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

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Product', 'Building B', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 85000);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Migration Alpha', '2024-01-01', 'active', 2);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema design', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'User creation', 2, 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase complete.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Working on user permissions.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks RENAME COLUMN description TO details;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees DROP COLUMN is_active;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ALTER COLUMN content TYPE TEXT;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects DROP COLUMN budget_estimate;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'low';
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'in-progress';
ALTER TABLE tasks ADD COLUMN internal_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks DROP COLUMN internal_flag;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN iso_country_code VARCHAR(2);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ALTER COLUMN region_code SET DEFAULT 'NA';
ALTER TABLE projects RENAME COLUMN category TO project_type;
ALTER TABLE tasks DROP COLUMN recurrence_rule;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments DROP COLUMN iso_country_code;
ALTER TABLE projects ALTER COLUMN archived SET DEFAULT FALSE;
ALTER TABLE tasks RENAME COLUMN details TO full_description;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments DROP COLUMN tax_id;
ALTER TABLE projects ALTER COLUMN cost_center SET DEFAULT 'UNKNOWN';
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN customer_id INTEGER;
ALTER TABLE tasks RENAME COLUMN tags TO label_set;
ALTER TABLE employees ALTER COLUMN language_preference SET DEFAULT 'en';
ALTER TABLE departments DROP COLUMN web_url;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN linked_profile_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects DROP COLUMN internal_notes;
ALTER TABLE tasks ALTER COLUMN risk_score SET DEFAULT 0;
ALTER TABLE employees RENAME COLUMN linked_profile_url TO public_profile;
ALTER TABLE departments ALTER COLUMN external_id SET DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE tasks DROP COLUMN label_set;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_unit VARCHAR(50);
ALTER TABLE projects ALTER COLUMN quality_gate_status SET DEFAULT 'pending';
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments DROP COLUMN operating_unit;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE tasks ALTER COLUMN external_reference_id SET DEFAULT 'NONE';
ALTER TABLE employees ALTER COLUMN time_zone SET DEFAULT 'UTC';
ALTER TABLE departments ADD COLUMN managed_by_id INTEGER;
ALTER TABLE projects DROP COLUMN sponsor_id;
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE employees DROP COLUMN work_station_id;
ALTER TABLE departments ALTER COLUMN managed_by_id SET DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN validation_status SET DEFAULT 'draft';
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments DROP COLUMN managed_by_id;
ALTER TABLE projects DROP COLUMN compliance_flag;
ALTER TABLE tasks ADD COLUMN modification_count INTEGER DEFAULT 0;
ALTER TABLE employees ALTER COLUMN clearance_level SET DEFAULT 1;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN total_budget_allocated INTEGER;
ALTER TABLE tasks DROP COLUMN modification_count;
ALTER TABLE employees DROP COLUMN clearance_level;
ALTER TABLE departments ALTER COLUMN fiscal_year_start_month SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN total_budget_allocated SET DEFAULT 0;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER DEFAULT 0;
ALTER TABLE departments DROP COLUMN fiscal_year_start_month;
ALTER TABLE projects DROP COLUMN total_budget_allocated;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN years_of_experience SET DEFAULT 0;