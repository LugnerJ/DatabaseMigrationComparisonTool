DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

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
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    work_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;

GRANT SELECT ON departments TO service_user_beta;
GRANT SELECT ON employees TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;

ALTER TABLE departments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'US-NY');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'US-CA');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'HR', 150000.00, 'UK-LDN');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2);

INSERT INTO projects (project_id, project_name, start_date, lead_employee_id, status, internal_code) VALUES (5001, 'Cloud Migration', '2023-01-01', 101, 'ACTIVE', 'PROJ-001');
INSERT INTO projects (project_id, project_name, start_date, lead_employee_id, status, internal_code) VALUES (5002, 'Brand Refresh', '2023-02-15', 103, 'PLANNED', 'PROJ-002');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to_employee_id, estimated_hours, actual_hours, completion_percentage) VALUES (5001, 'Design Architecture', 1, 101, 40, 35, 100);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to_employee_id, estimated_hours, actual_hours, completion_percentage) VALUES (5001, 'Data Migration', 2, 102, 80, 20, 25);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to_employee_id, estimated_hours, actual_hours, completion_percentage) VALUES (5002, 'Research Market', 1, 103, 20, 5, 10);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5001, 101, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5001, 102, 'DB Admin');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5002, 103, 'Manager');

UPDATE employees SET salary_grade = 5 WHERE employee_id = 101;
UPDATE employees SET salary_grade = 4 WHERE employee_id = 102;
UPDATE employees SET salary_grade = 6 WHERE employee_id = 103;

UPDATE projects SET is_confidential = TRUE WHERE internal_code = 'PROJ-001';

UPDATE project_tasks SET notes = 'Critical path item' WHERE priority = 1;
UPDATE project_tasks SET deadline = CURRENT_DATE + INTERVAL '30 days' WHERE project_id = 5001;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5,2);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON audit_log TO service_user_alpha;
GRANT SELECT ON audit_log TO service_user_beta;

INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'UPDATE');

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;