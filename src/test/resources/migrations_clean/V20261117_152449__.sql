DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100)
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    assigned_role VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_details TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_manager;
GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employee_details TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_members TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 250000, 'London');
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Active');
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 75000, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, priority_level) VALUES (2, 'Social Campaign', '2023-06-01', '2023-11-30', 102, 2);
INSERT INTO project_members (member_id, project_id, emp_id, assigned_role) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, emp_id, assigned_role) VALUES (2, 2, 102, 'Marketing Head');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed) VALUES (1001, 1, 'Setup AWS environment', 101, '2023-02-01 09:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed) VALUES (1002, 2, 'Design ad banners', 102, '2023-07-15 17:00:00', FALSE);
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
INSERT INTO departments (dept_id, dept_name, budget, location, contact_email, internal_code) VALUES (3, 'HR', 150000, 'Berlin', 'hr@company.com', 'HR-001');
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status, performance_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 3, 60000, 'Active', 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, priority_level, project_tags) VALUES (3, 'Internal Training', '2023-09-01', '2023-09-30', 103, 3, 'training,education');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, priority, estimated_hours) VALUES (1003, 3, 'Prepare HR slides', 103, '2023-09-10 12:00:00', FALSE, 'Medium', 20);
ALTER TABLE departments ADD COLUMN region_code CHAR(3);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_details ADD COLUMN office_desk VARCHAR(50);