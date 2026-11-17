DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_rank INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO junior_developer_user;
GRANT SELECT ON employees TO junior_developer_user;
GRANT SELECT ON projects TO junior_developer_user;
GRANT SELECT ON project_tasks TO junior_developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 100000, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES (5002, 'Mobile App UI', '2023-03-15', '2023-09-30', 2, 50000, 103);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5001, 101, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5001, 102, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5002, 103, 'Lead Designer');

INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5001, 102, 'Setup DB Cluster', '2023-05-01 17:00:00', 40, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5001, 102, 'Configure Load Balancer', '2023-05-15 17:00:00', 20, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5002, 103, 'Wireframe Home Page', '2023-04-01 17:00:00', 15, 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_extension INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'David', 'Miller', 'david@company.com', 4, 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, 72000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES (5003, 'Q4 Sales Growth', '2023-10-01', '2023-12-31', 1, 20000, 104);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5003, 105, 'Client Outreach', '2023-11-01 17:00:00', 100, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5003, 105, 'Prepare Reports', '2023-11-15 17:00:00', 50, 2);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5003, 104, 'Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5003, 105, 'Associate');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (106, 'Frank', 'Wilson', 'frank@company.com', 2, 65000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (107, 'Grace', 'Moore', 'grace@company.com', 2, 68000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES (5004, 'Brand Refresh', '2023-06-01', '2023-12-01', 3, 30000, 103);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5004, 106, 'Update Logos', '2023-07-01 17:00:00', 30, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5004, 107, 'Design Brochures', '2023-07-15 17:00:00', 25, 2);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Marketing', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (108, 'Hank', 'Taylor', 'hank@company.com', 5, 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES (5005, 'Holiday Campaign', '2023-11-01', '2023-12-25', 2, 40000, 108);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5005, 108, 'Social Media Blast', '2023-11-10 17:00:00', 20, 1);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (109, 'Ivy', 'Clark', 'ivy@company.com', 3, 55000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (110, 'Jack', 'Lewis', 'jack@company.com', 3, 58000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES (5006, 'Office Renovation', '2023-08-01', '2023-10-01', 3, 80000, 109);
INSERT INTO project_tasks (project_id, assigned_to, task_description, deadline, estimated_hours, severity_rank) VALUES (5006, 110, 'Floor Plans', '2023-08-15 17:00:00', 30, 3);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5004, 106, 'Junior Designer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5004, 107, 'Junior Designer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5005, 108, 'Campaign Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5006, 109, 'HR Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (5006, 110, 'Operations Assistant')