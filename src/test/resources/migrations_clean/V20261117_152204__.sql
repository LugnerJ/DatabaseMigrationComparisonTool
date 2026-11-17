DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE time_entries (
    entry_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    entry_date DATE,
    description TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON time_entries TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON time_entries TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000);
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (name, start_date, end_date, status, priority) VALUES ('Mobile App Redesign', '2023-06-01', '2024-06-01', 'Planned', 2);
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date, description) VALUES (1, 1, 8.0, '2023-10-01', 'Database setup');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date, description) VALUES (2, 1, 7.5, '2023-10-01', 'API development');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date, description) VALUES (3, 2, 4.0, '2023-10-02', 'UI Wireframes');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Backend Engineer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'UI Designer');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE time_entries ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN name TO project_name;
ALTER TABLE time_entries RENAME COLUMN hours_worked TO duration_hours;
ALTER TABLE project_assignments RENAME COLUMN role TO job_role;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN contact_email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE time_entries ALTER COLUMN duration_hours SET DEFAULT 0.0;
ALTER TABLE project_assignments ALTER COLUMN job_role SET DEFAULT 'General';
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE time_entries ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE time_entries ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN submitted_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE time_entries ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE time_entries ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN company_id INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE time_entries ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER REFERENCES employees(employee_id)