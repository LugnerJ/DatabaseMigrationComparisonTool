DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level SMALLINT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_members TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Sales', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'HR', 'Building C');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Marketing', 'Building D');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Operations', 'Building E');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (101, 'Alice', 'Smith', 1, 'alice.smith@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (102, 'Bob', 'Jones', 1, 'bob.jones@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (103, 'Charlie', 'Brown', 2, 'charlie.brown@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (104, 'Diana', 'Prince', 3, 'diana.prince@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (105, 'Edward', 'Norton', 4, 'edward.norton@corp.com');
INSERT INTO projects (project_id, project_name, manager_id) VALUES (501, 'Cloud Migration', 101);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (502, 'Sales CRM', 103);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (503, 'HR Portal', 104);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (504, 'Brand Awareness', 105);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (505, 'Internal Audit', 102);
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1001, 501, 'Setup cloud infrastructure');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1002, 501, 'Configure security groups');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1003, 502, 'Design database schema');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1004, 503, 'Develop employee dashboard');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1005, 504, 'Create marketing collateral');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1006, 505, 'Review operational costs');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1007, 501, 'Run load tests');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1008, 502, 'Integrate email API');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1009, 503, 'Add leave request system');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1010, 504, 'Launch social campaign');