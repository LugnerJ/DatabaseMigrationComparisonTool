DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    department_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    complexity_score INTEGER,
    feedback_notes TEXT
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT ON employees TO manager_user;
GRANT SELECT ON departments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);

ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN tech_stack_id INTEGER;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verified_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_entry_id BIGINT;

ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN description_text TEXT;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building B', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('John', 'Doe', 'john.doe@corp.com', 'ENG01');
INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'OPS01');
INSERT INTO projects (project_name, priority_level) VALUES ('Cloud Migration', 1);
INSERT INTO projects (project_name, priority_level) VALUES ('Database Upgrade', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Migrate S3 buckets', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Update DNS', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Dump Data', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Apply Patches', 4);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'DBA Specialist');
UPDATE employees SET is_active = TRUE WHERE employee_id = 1;
UPDATE projects SET status_code = 'ACTIVE' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 1;
ALTER TABLE employees ADD COLUMN temp_data_field VARCHAR(10);
ALTER TABLE employees DROP COLUMN temp_data_field;
ALTER TABLE projects ADD COLUMN temp_data_field VARCHAR(10);
ALTER TABLE projects DROP COLUMN temp_data_field;
ALTER TABLE project_tasks ADD COLUMN temp_data_field VARCHAR(10);
ALTER TABLE project_tasks DROP COLUMN temp_data_field;
ALTER TABLE departments ADD COLUMN temp_data_field VARCHAR(10);
ALTER TABLE departments DROP COLUMN temp_data_field;
ALTER TABLE project_members ADD COLUMN temp_data_field VARCHAR(10);
ALTER TABLE project_members DROP COLUMN temp_data_field;