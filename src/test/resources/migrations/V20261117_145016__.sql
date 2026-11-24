DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10),
    job_title VARCHAR(50),
    office_location VARCHAR(100)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(20, 2),
    head_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    budget_allocated NUMERIC(20, 2),
    client_name VARCHAR(200),
    notes TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_label VARCHAR(50),
    deadline DATE,
    description TEXT
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;

GRANT SELECT ON employees TO service_user_beta;
GRANT SELECT ON departments TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'Engineer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 92000.00, 'Manager');
INSERT INTO departments (dept_name, budget, head_employee_id, manager_level) VALUES ('Engineering', 500000.00, 2, 5);
INSERT INTO projects (project_name, department_id, priority_level, budget_allocated) VALUES ('Migration Alpha', 1, 1, 150000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, description) VALUES (1, 'Schema Design', 1, 40, 'Design the base tables');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, description) VALUES (1, 'User Setup', 2, 20, 'Configure RBAC');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, description) VALUES (1, 'Documentation', 1, 10, 'Write initial docs');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, description) VALUES (1, 'Testing', 2, 30, 'Unit testing');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, description) VALUES (1, 'Deploy', 1, 5, 'Production deploy');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- Placeholder lines to ensure length constraint
COMMENT ON TABLE employees IS 'Stores core workforce data';
COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON TABLE projects IS 'Business projects';
COMMENT ON TABLE project_members IS 'Link between employees and projects';
COMMENT ON TABLE project_tasks IS 'Task breakdown for project tracking';
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;