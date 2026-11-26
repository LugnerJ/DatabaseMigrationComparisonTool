DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    branch_location VARCHAR(255),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    floor_level INTEGER
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO company_branches (branch_name, branch_location, established_date) VALUES ('Headquarters', 'New York', '2000-01-01');
INSERT INTO company_branches (branch_name, branch_location, established_date) VALUES ('London Branch', 'London', '2010-05-15');
INSERT INTO company_branches (branch_name, branch_location, established_date) VALUES ('Tokyo Branch', 'Tokyo', '2015-08-20');
INSERT INTO company_branches (branch_name, branch_location, established_date) VALUES ('Berlin Branch', 'Berlin', '2018-11-02');
INSERT INTO company_branches (branch_name, branch_location, established_date) VALUES ('Sydney Branch', 'Sydney', '2020-03-10');

INSERT INTO departments (branch_id, dept_name, budget, floor_level) VALUES (1, 'Engineering', 5000000, 5);
INSERT INTO departments (branch_id, dept_name, budget, floor_level) VALUES (1, 'Human Resources', 1000000, 2);
INSERT INTO departments (branch_id, dept_name, budget, floor_level) VALUES (2, 'Sales', 2500000, 1);
INSERT INTO departments (branch_id, dept_name, budget, floor_level) VALUES (3, 'Logistics', 3000000, 3);
INSERT INTO departments (branch_id, dept_name, budget, floor_level) VALUES (4, 'Support', 800000, 1);

INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2021-01-10', 95000, 'Senior Dev');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-02-15', 98000, 'Architect');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.b@corp.com', '2020-06-20', 75000, 'Manager');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Bob', 'Wilson', 'bob.w@corp.com', '2022-03-01', 60000, 'Representative');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Charlie', 'Davis', 'c.davis@corp.com', '2023-01-05', 55000, 'Agent');

INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('AI Integration', '2023-06-01', 'Planning');
INSERT INTO projects (project_name, start_date, status) VALUES ('Mobile App Redesign', '2023-09-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Legacy Cleanup', '2024-01-01', 'On Hold');
INSERT INTO projects (project_name, start_date, status) VALUES ('Security Audit', '2024-02-01', 'Planning');

INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (1, 'Database Schema update', 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (1, 'Load Balancer setup', 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (2, 'Data Cleaning', 1, 80);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (3, 'UI Mockups', 3, 30);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (5, 'Firewall Review', 1, 50);

INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (2, 1, 'Technical Advisor');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (3, 2, 'Project Manager');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (4, 3, 'QA Tester');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (5, 5, 'Security Analyst');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE company_branches ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employee_details ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE company_branches ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
ALTER TABLE employee_details ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE company_branches ADD COLUMN manager_name VARCHAR(100);