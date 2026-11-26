DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER,
    status VARCHAR(50),
    FOREIGN KEY (lead_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (author_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    hours_allocated INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;
GRANT SELECT, INSERT, UPDATE ON task_comments TO team_lead;
GRANT SELECT ON employees TO team_lead;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, '2021-03-22', 72000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 1, '2019-11-05', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 3, '2022-07-10', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 4, '2018-05-30', 110000);
INSERT INTO projects (project_name, start_date, end_date, lead_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status) VALUES ('New Website', '2023-02-15', '2023-08-01', 3, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status) VALUES ('HR Portal', '2023-04-01', '2023-10-15', 4, 'Pending');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status) VALUES ('Sales Audit', '2023-06-01', '2023-09-30', 5, 'Active');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status) VALUES ('Mobile App', '2023-09-01', '2024-03-01', 1, 'Planned');
INSERT INTO project_tasks (project_id, assigned_to, description, priority, due_date) VALUES (1, 1, 'Setup Server', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, priority, due_date) VALUES (1, 3, 'Configure Databases', 1, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, priority, due_date) VALUES (2, 3, 'Frontend Assets', 2, '2023-05-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, priority, due_date) VALUES (3, 4, 'Define Requirements', 3, '2023-05-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, description, priority, due_date) VALUES (4, 5, 'Financial Report', 1, '2023-07-01 17:00:00');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Database configuration starting.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Frontend assets ready for review.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Requirements document drafted.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 5, 'Audit findings shared with stakeholders.');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Manager', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 3, 'Developer', 120);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 3, 'Lead Designer', 80);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 4, 'HR Specialist', 40);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (4, 5, 'Financial Analyst', 60);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;