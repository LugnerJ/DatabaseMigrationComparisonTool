DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO employee_user;

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'New York', 500000.00), ('Design', 'San Francisco', 250000.00), ('Sales', 'Chicago', 300000.00), ('Marketing', 'Austin', 200000.00), ('HR', 'Seattle', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, 'Senior Engineer'), ('Bob', 'Jones', 'bob.jones@corp.com', 2, 'Lead Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_manager_email VARCHAR(150);
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

ALTER TABLE employees RENAME COLUMN job_title TO job_role;
ALTER TABLE projects RENAME COLUMN project_name TO name;
ALTER TABLE tasks RENAME COLUMN title TO task_title;
ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE project_assignments RENAME COLUMN role_description TO description;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;

ALTER TABLE tasks ADD COLUMN severity_index INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN metadata_data TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);

ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN job_role SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(250);
ALTER TABLE tasks ALTER COLUMN task_title SET DATA TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN body SET DATA TYPE TEXT;

ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN kanban_column VARCHAR(50) DEFAULT 'TO-DO';
ALTER TABLE departments ADD COLUMN profit_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN working_mode VARCHAR(20) DEFAULT 'REMOTE';
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);

ALTER TABLE employees ADD COLUMN access_key UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER DEFAULT 100;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;

ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN accounting_unit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachments_available BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN years_of_service INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN access_permissions VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN encrypted_body TEXT;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM task_comments;

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE departments;
VACUUM ANALYZE project_assignments;
VACUUM ANALYZE task_comments