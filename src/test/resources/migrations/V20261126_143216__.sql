DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Design', 'Building B', 250000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Marketing', 'Building C', 300000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, manager_id, priority_level) VALUES (501, 'Migration Project', '2023-01-01', '2023-12-31', 100000, 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, manager_id, priority_level) VALUES (502, 'Rebrand Initiative', '2023-06-01', '2023-12-01', 50000, 103, 2);

INSERT INTO project_tasks (task_id, project_id, title, description, deadline, is_completed, estimated_hours) VALUES (1001, 501, 'Database Design', 'Setup primary schema', '2023-02-01', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, title, description, deadline, is_completed, estimated_hours) VALUES (1002, 501, 'API Development', 'Build REST endpoints', '2023-05-01', FALSE, 120);
INSERT INTO project_tasks (task_id, project_id, title, description, deadline, is_completed, estimated_hours) VALUES (1003, 502, 'Logo Design', 'Create vector assets', '2023-07-01', FALSE, 60);

INSERT INTO project_members (assignment_id, project_id, emp_id, role, assigned_date) VALUES (1, 501, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members (assignment_id, project_id, emp_id, role, assigned_date) VALUES (2, 501, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members (assignment_id, project_id, emp_id, role, assigned_date) VALUES (3, 502, 103, 'Designer', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE projects RENAME COLUMN budget_allocated TO total_budget;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO man_hours;
ALTER TABLE employees RENAME COLUMN dept_id TO department_id;
ALTER TABLE project_tasks RENAME COLUMN deadline TO completion_date;
ALTER TABLE project_members RENAME COLUMN emp_id TO employee_id;
ALTER TABLE project_members RENAME COLUMN assigned_date TO joined_on;
ALTER TABLE projects RENAME COLUMN manager_id TO primary_lead_id;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_tasks RENAME COLUMN description TO task_details;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE employees RENAME COLUMN salary TO annual_pay;
ALTER TABLE departments RENAME COLUMN location TO building_site;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_score;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_no;
ALTER TABLE projects RENAME COLUMN start_date TO kick_off_date;
ALTER TABLE projects RENAME COLUMN end_date TO wrap_up_date;
ALTER TABLE departments RENAME COLUMN budget TO funding_amount;
ALTER TABLE project_tasks RENAME COLUMN is_completed TO finished;
ALTER TABLE employees RENAME COLUMN home_address TO residence;
ALTER TABLE employees ALTER COLUMN annual_pay TYPE NUMERIC(15,2);
ALTER TABLE projects ALTER COLUMN urgency_score TYPE SMALLINT;
ALTER TABLE project_tasks ALTER COLUMN man_hours TYPE NUMERIC(10,2);
ALTER TABLE projects ALTER COLUMN progress_percentage TYPE SMALLINT;
ALTER TABLE departments ALTER COLUMN funding_amount TYPE NUMERIC(20,2);
ALTER TABLE employees ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_status TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN priority_value TYPE VARCHAR(50);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN contact_no TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(400);
ALTER TABLE project_tasks ALTER COLUMN task_details TYPE VARCHAR(1000);
ALTER TABLE employees ALTER COLUMN residence TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN building_site TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN finished TYPE BOOLEAN;
ALTER TABLE employees ALTER COLUMN joined_date TYPE DATE;
ALTER TABLE projects ALTER COLUMN kick_off_date TYPE DATE;
ALTER TABLE projects ALTER COLUMN wrap_up_date TYPE DATE;
ALTER TABLE project_tasks ALTER COLUMN completion_date TYPE DATE;
ALTER TABLE project_members ALTER COLUMN joined_on TYPE TIMESTAMP;
ALTER TABLE employees ALTER COLUMN department_id TYPE INTEGER;
ALTER TABLE projects ALTER COLUMN primary_lead_id TYPE INTEGER;
ALTER TABLE project_members ALTER COLUMN project_id TYPE INTEGER;
ALTER TABLE project_members ALTER COLUMN employee_id TYPE INTEGER;
ALTER TABLE project_tasks ALTER COLUMN project_id TYPE INTEGER;
ALTER TABLE departments ALTER COLUMN manager_name TYPE VARCHAR(250)