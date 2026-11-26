DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS reporting_user_01;

CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    skills VARCHAR(200),
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user_01;

GRANT SELECT ON departments TO reporting_user_01;
GRANT SELECT ON employees TO reporting_user_01;
GRANT SELECT ON projects TO reporting_user_01;
GRANT SELECT ON project_tasks TO reporting_user_01;
GRANT SELECT ON project_assignments TO reporting_user_01;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Human Resources', 'Building D', 100000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Finance', 'Building E', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (103, 'Bob', 'Brown', 'bob.brown@example.com', 78000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (104, 'Alice', 'White', 'alice.white@example.com', 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (105, 'Charlie', 'Green', 'charlie.green@example.com', 72000.00);

INSERT INTO projects (project_id, title, dept_id, status) VALUES (501, 'Cloud Migration', 1, 'active');
INSERT INTO projects (project_id, title, dept_id, status) VALUES (502, 'Brand Refresh', 2, 'planning');
INSERT INTO projects (project_id, title, dept_id, status) VALUES (503, 'Q4 Audit', 5, 'active');

INSERT INTO project_tasks (task_id, project_id, description, priority) VALUES (901, 501, 'Setup DB Cluster', 1);
INSERT INTO project_tasks (task_id, project_id, description, priority) VALUES (902, 501, 'Migrate Data', 2);
INSERT INTO project_tasks (task_id, project_id, description, priority) VALUES (903, 502, 'Design new logo', 3);

INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (1, 101, 901);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (2, 102, 901);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (3, 103, 902);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(15);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_reference_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_hours NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_description TEXT;