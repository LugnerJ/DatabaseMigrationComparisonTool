DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated NUMERIC(5, 2)
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 82000.00, 2);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 150000.00, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (501, 101, 'Setup AWS', 1, '2023-06-01', 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (1001, 101, 1, 'Lead', 40.00);
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN complexity_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (3, 'Alice', 'Brown', 'alice.b@corp.com', '2022-05-10', 95000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (4, 'Bob', 'White', 'bob.w@corp.com', '2022-07-22', 68000.00, 2);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'Chicago', 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (102, 'Brand Refresh', '2023-04-01', '2024-04-01', 200000.00, 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (502, 102, 'Logo Design', 2, '2023-08-01', 2);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (1002, 102, 2, 'Consultant', 20.00);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN department_id DROP DEFAULT;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (5, 'Charlie', 'Green', 'c.green@corp.com', '2023-01-15', 72000.00, 3);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (4, 'Finance', 'New York', 250000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (103, 'Audit 2023', '2023-09-01', '2023-12-01', 50000.00, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (503, 103, 'Financial Review', 1, '2023-10-01', 5);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (1003, 103, 5, 'Analyst', 80.00);
REVOKE ALL PRIVILEGES ON TABLE employees FROM report_user;
GRANT SELECT (employee_id, first_name, last_name, email) ON employees TO report_user;
REVOKE ALL PRIVILEGES ON TABLE projects FROM report_user;
GRANT SELECT ON projects TO report_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role SET NOT NULL;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (6, 'David', 'Blue', 'd.blue@corp.com', '2023-02-20', 88000.00, 4);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (5, 'Sales', 'Los Angeles', 400000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (104, 'CRM Upgrade', '2023-10-01', '2024-01-01', 120000.00, 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (504, 104, 'Data Mapping', 2, '2023-11-01', 6);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (1004, 104, 6, 'Developer', 60.00);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN website VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME TO company_units;
ALTER TABLE projects RENAME TO business_projects;
ALTER TABLE project_tasks RENAME TO task_list;
ALTER TABLE project_assignments RENAME TO assignment_records;
ALTER TABLE staff_members ADD CONSTRAINT check_salary_positive CHECK (salary > 0);
ALTER TABLE business_projects ADD CONSTRAINT check_budget_positive CHECK (budget >= 0);
ALTER TABLE task_list ADD CONSTRAINT check_priority_range CHECK (priority BETWEEN 1 AND 5);
ALTER TABLE assignment_records ADD CONSTRAINT check_hours_nonnegative CHECK (hours_allocated >= 0);
ALTER TABLE company_units ADD CONSTRAINT check_budget_nonnegative CHECK (budget >= 0)