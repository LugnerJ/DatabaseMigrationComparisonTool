DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user;
CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2),
    phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE time_entries (
    entry_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_worked NUMERIC(5, 2),
    entry_date DATE DEFAULT CURRENT_DATE,
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (1, 'Admin', 10, 'Full access system administrator');
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (2, 'Manager', 5, 'Departmental manager level');
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (3, 'Employee', 1, 'Standard user level');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (20, 'Human Resources', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, role_id, salary) VALUES (1001, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 10, 2, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, role_id, salary) VALUES (1002, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 10, 3, 72000.00);
INSERT INTO projects (project_id, project_name, start_date, status, budget_allocated, dept_id) VALUES (500, 'Migration Alpha', '2023-01-01', 'Active', 100000.00, 10);
INSERT INTO tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (9001, 500, 'Database Schema Design', 1, 40);
INSERT INTO tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (9002, 500, 'Data Migration Scripting', 1, 80);
INSERT INTO time_entries (entry_id, emp_id, task_id, hours_worked, notes) VALUES (1, 1002, 9001, 8.5, 'Initial schema definition');
INSERT INTO time_entries (entry_id, emp_id, task_id, hours_worked, notes) VALUES (2, 1002, 9001, 7.0, 'Review of indexing strategy');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_in_project) VALUES (1, 1002, 500, 'Lead Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE roles ADD COLUMN can_delete_data BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN can_export_reports BOOLEAN DEFAULT TRUE;
ALTER TABLE time_entries ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE time_entries ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ALTER COLUMN phone TYPE VARCHAR(60);
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE time_entries ALTER COLUMN entry_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE roles ALTER COLUMN access_level SET DEFAULT 0;
ALTER TABLE time_entries ALTER COLUMN hours_worked SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN role_in_project SET DEFAULT 'Contributor';
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE roles ADD COLUMN is_system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE time_entries ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN creation_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE roles ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN submission_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE roles ALTER COLUMN role_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE time_entries ALTER COLUMN entry_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN active SET NOT NULL;
ALTER TABLE projects ALTER COLUMN is_confidential SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN is_completed SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET NOT NULL;
ALTER TABLE roles ALTER COLUMN access_level SET NOT NULL;
ALTER TABLE time_entries ALTER COLUMN is_billable SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN status SET NOT NULL;
ALTER TABLE employees ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE roles ADD COLUMN created_by VARCHAR(50);
ALTER TABLE roles ADD COLUMN updated_by VARCHAR(50)