DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_limit INTEGER,
    project_status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_primary_assignee BOOLEAN DEFAULT TRUE
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Engineering', 'ENG', 500000.00, 'Core software development', 3);
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Design', 'DES', 200000.00, 'UI and UX services', 2);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 'Senior Engineer', 1, 'J', '555-0101', 'Room 301');
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 'Developer', 1, 'K', '555-0102', 'Room 302');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Cloud Migration', '2023-01-01', '2024-12-31', 100000, 'active', 1, 'Global Corp', 'North America');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (1, 'Refactor API', 'Clean up authentication controllers', '2023-11-30', 40, 'Backend');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (1, 1, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Team Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Contributor');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('HR', 'HRM', 150000.00, 'Human Resources', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Charlie', 'Brown', 'charlie@company.com', 60000, 'HR Assistant', 3, 'L', '555-0103', 'Room 101');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Office Renovation', '2023-06-01', '2023-09-01', 50000, 'completed', 2, 'Internal', 'Local');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (2, 'Paint Walls', 'Paint office floors 1-3', '2023-08-15', 80, 'Facilities');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Marketing', 'MKT', 300000.00, 'Social Media and PR', 4);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Dana', 'White', 'dana@company.com', 85000, 'Director', 4, 'M', '555-0104', 'Room 401');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Summer Promo', '2023-07-01', '2023-08-31', 25000, 'active', 3, 'Local Biz', 'Regional');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (3, 'Ad Placement', 'Buy google ad slots', '2023-07-15', 20, 'Ads');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (3, 3, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 3, 'Manager');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Legal', 'LEG', 400000.00, 'Company Law', 5);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Eve', 'Adams', 'eve@company.com', 120000, 'Attorney', 5, 'N', '555-0105', 'Room 501');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Compliance Review', '2023-10-01', '2023-12-01', 10000, 'planned', 1, 'Regulatory Board', 'National');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (4, 'Update Terms', 'Review TOS', '2023-11-01', 50, 'Legal');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (4, 4, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (4, 4, 'Consultant');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Research', 'RES', 600000.00, 'Innovation', 6);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Frank', 'Castle', 'frank@company.com', 90000, 'Analyst', 6, 'O', '555-0106', 'Room 601');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Data Discovery', '2023-09-01', '2024-03-01', 75000, 'active', 2, 'R&D Dept', 'International');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (5, 'Market Analysis', 'Survey competitors', '2023-12-15', 60, 'Research');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (5, 5, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5, 5, 'Researcher');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Support', 'SPT', 250000.00, 'Client assistance', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Grace', 'Hopper', 'grace@company.com', 55000, 'Support Agent', 7, 'P', '555-0107', 'Room 102');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Ticket System', '2023-05-01', '2023-06-01', 5000, 'completed', 3, 'Internal', 'Global');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (6, 'Bug Fix', 'Fix login error', '2023-05-15', 5, 'Tech');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (6, 6, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (6, 6, 'Agent');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Accounting', 'ACC', 450000.00, 'Financial reporting', 2);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Hank', 'Pym', 'hank@company.com', 98000, 'Accountant', 8, 'Q', '555-0108', 'Room 201');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Audits', '2023-11-01', '2024-01-01', 20000, 'planned', 2, 'Board', 'Global');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (7, 'Tax Report', 'File Q4 taxes', '2023-12-31', 40, 'Finance');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (7, 7, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (7, 7, 'Auditor');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Logistics', 'LOG', 350000.00, 'Shipping', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Ivy', 'League', 'ivy@company.com', 65000, 'Logistics Coord', 9, 'R', '555-0109', 'Room 103');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Warehouse move', '2023-08-01', '2023-10-01', 60000, 'active', 2, 'External', 'Local');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (8, 'Move Inventory', 'Relocate stock', '2023-09-01', 100, 'Operations');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (8, 8, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (8, 8, 'Manager');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Sales', 'SLS', 550000.00, 'Revenue', 5);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Jack', 'Frost', 'jack@company.com', 70000, 'Sales Rep', 10, 'S', '555-0110', 'Room 502');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Q4 Drive', '2023-10-01', '2023-12-31', 30000, 'active', 1, 'Retail', 'National');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (9, 'Cold Calling', 'Contact leads', '2023-12-01', 150, 'Sales');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (9, 9, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (9, 9, 'Sales Agent');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Support2', 'SPT2', 100000.00, 'Auxiliary', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Kate', 'Bishop', 'kate@company.com', 50000, 'Junior Tech', 11, 'T', '555-0111', 'Room 104');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Training', '2023-11-01', '2023-11-05', 2000, 'completed', 3, 'Internal', 'Local');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (10, 'Review Docs', 'Study guides', '2023-11-04', 10, 'Admin');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (10, 10, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (10, 10, 'Trainee');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Support3', 'SPT3', 50000.00, 'Support3', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Leo', 'Fitz', 'leo@company.com', 65000, 'Technician', 12, 'U', '555-0112', 'Room 105');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Maintenance', '2023-01-01', '2023-12-31', 5000, 'active', 3, 'Internal', 'Local');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (11, 'Patch Server', 'Update OS', '2023-12-01', 2, 'Tech');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (11, 11, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (11, 11, 'Tech Lead');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Support4', 'SPT4', 25000.00, 'Help', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('May', 'Parker', 'may@company.com', 45000, 'Clerk', 13, 'V', '555-0113', 'Room 106');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('File Cleanup', '2023-09-01', '2023-09-30', 1000, 'completed', 3, 'Internal', 'Local');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (12, 'Archiving', 'Archive files', '2023-09-20', 30, 'Admin');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (12, 12, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (12, 12, 'Clerk');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Testing', 'TST', 150000.00, 'Quality Assurance', 3);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Ned', 'Leeds', 'ned@company.com', 55000, 'Tester', 14, 'W', '555-0114', 'Room 303');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Beta Testing', '2023-11-01', '2023-12-01', 15000, 'active', 2, 'Internal', 'Global');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (13, 'Run Scripts', 'Automated test', '2023-11-15', 20, 'QA');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (13, 13, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (13, 13, 'Tester');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Management', 'MGT', 1000000.00, 'Corporate', 10);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Otto', 'Octavius', 'otto@company.com', 200000, 'CEO', 15, 'X', '555-0115', 'Room 1001');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Strategy', '2023-01-01', '2023-12-31', 500000, 'active', 1, 'Board', 'Global');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (14, 'Planning', 'Annual goals', '2023-01-15', 100, 'Admin');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (14, 14, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (14, 14, 'CEO');
INSERT INTO departments (dept_name, dept_code, budget, description, floor_number) VALUES ('Sec', 'SEC', 500000.00, 'Security', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id, middle_name, phone_number, office_location) VALUES ('Peter', 'Parker', 'peter@company.com', 80000, 'Guard', 16, 'Y', '555-0116', 'Room 107');
INSERT INTO projects (project_name, start_date, end_date, budget_limit, project_status, priority_level, client_name, region) VALUES ('Night Watch', '2023-01-01', '2023-12-31', 20000, 'active', 3, 'Internal', 'Local');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, task_type) VALUES (15, 'Patrol', 'Nightly rounds', '2023-12-31', 2000, 'Security');
INSERT INTO task_assignments (task_id, employee_id, is_primary_assignee) VALUES (15, 15, TRUE);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (15, 15, 'Guard');