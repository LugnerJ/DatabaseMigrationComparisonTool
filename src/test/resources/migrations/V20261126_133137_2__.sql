DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE,
    role_in_project VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT, UPDATE ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;

INSERT INTO departments (name, budget, location, established_date, department_code) VALUES ('Engineering', 500000.00, 'Building A', '2020-01-01', 'ENG');
INSERT INTO departments (name, budget, location, established_date, department_code) VALUES ('Marketing', 200000.00, 'Building B', '2021-05-15', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-02-01', 90000, TRUE, 'Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2020-03-01', 85000, TRUE, 'Developer');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-01-01', '2023-12-31', 100000, 'In Progress', 1, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (1, 'Setup VPC', 'Configure networking', 2, '2023-02-01', FALSE, 20, 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good so far');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (1, 1, '2023-01-01', 'Lead');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (1, 2, '2023-01-01', 'Contributor');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2022-01-01', 70000, TRUE, 'Designer');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Brand Refresh', 'New logo', '2023-06-01', '2023-09-01', 50000, 'Planned', 2, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (2, 'Draft Logo', 'Initial sketches', 3, '2023-07-01', FALSE, 40, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Starting work on this');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (2, 3, '2023-06-01', 'Owner');
INSERT INTO departments (name, budget, location, established_date, department_code) VALUES ('Human Resources', 150000.00, 'Building C', '2019-08-20', 'HR');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2019-09-01', 75000, TRUE, 'Recruiter');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (1, 'Documentation', 'Write docs', 1, '2023-11-01', FALSE, 10, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Reminder for documentation');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (1, 2, '2023-10-01', 'Technical Writer');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Team Event', 'Quarterly outing', '2023-12-01', '2023-12-01', 10000, 'Planned', 3, 3);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (3, 'Booking', 'Book venue', 3, '2023-11-15', FALSE, 5, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Checking options');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (3, 3, '2023-11-01', 'Coordinator');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Audit', 'Annual audit', '2024-01-01', '2024-02-01', 5000, 'Planned', 3, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (4, 'Compile logs', 'Gather data', 3, '2024-01-15', FALSE, 15, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 3, 'Will prepare audit file');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (4, 3, '2024-01-01', 'Internal Auditor');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Edward', 'Norton', 'ed@company.com', 1, '2021-02-01', 88000, TRUE, 'Developer');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('API Rewrite', 'Modernizing endpoints', '2024-02-01', '2024-06-01', 150000, 'Planned', 1, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (5, 'Design Specs', 'Write OAS', 4, '2024-03-01', FALSE, 25, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 4, 'Waiting for requirements');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (5, 4, '2024-02-01', 'Lead Architect');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (5, 'Auth Module', 'Implement OAuth2', 2, '2024-04-01', FALSE, 40, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 2, 'Will start soon');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (5, 2, '2024-02-01', 'Security Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 2, '2023-01-01', 65000, TRUE, 'Social Media');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Social Campaign', 'Facebook ads', '2024-03-01', '2024-05-01', 20000, 'Planned', 2, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (6, 'Create Ads', 'Graphics', 5, '2024-03-15', FALSE, 20, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 5, 'Getting images');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (6, 5, '2024-03-01', 'Creative');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (6, 'Schedule Posts', 'Hootsuite', 5, '2024-04-01', FALSE, 10, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 5, 'Ready for schedule');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (6, 5, '2024-03-01', 'Scheduling');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('George', 'Costanza', 'george@company.com', 3, '2023-06-01', 50000, TRUE, 'Admin');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Records Cleanup', 'Digitize papers', '2024-04-01', '2024-07-01', 5000, 'Planned', 3, 3);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (7, 'Scanning', 'Bulk scan', 6, '2024-05-01', FALSE, 80, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (10, 6, 'Scanning has begun');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (7, 6, '2024-04-01', 'Technician');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (7, 'Filing', 'Organize files', 6, '2024-06-01', FALSE, 20, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (11, 6, 'Still filing');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (7, 6, '2024-04-01', 'Organizer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Hannah', 'Abbott', 'hannah@company.com', 1, '2021-08-01', 92000, TRUE, 'Lead');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('DevOps Overhaul', 'CI/CD pipelines', '2024-05-01', '2024-10-01', 200000, 'Planned', 1, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (8, 'CI Pipeline', 'GitHub Actions', 7, '2024-06-01', FALSE, 40, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (12, 7, 'Configuring runners');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (8, 7, '2024-05-01', 'DevOps Lead');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (8, 'CD Pipeline', 'ArgoCD', 7, '2024-07-01', FALSE, 40, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (13, 7, 'Planning K8s integration');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (8, 7, '2024-05-01', 'Pipeline Architect');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Ian', 'Malcolm', 'ian@company.com', 1, '2022-02-01', 95000, TRUE, 'Security Consultant');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Security Review', 'Internal audit', '2024-06-01', '2024-08-01', 30000, 'Planned', 1, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (9, 'Pen Test', 'Full stack scan', 8, '2024-07-01', FALSE, 60, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (14, 8, 'Tools updated');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (9, 8, '2024-06-01', 'Lead');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (9, 'Report', 'Findings', 8, '2024-08-01', FALSE, 20, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (15, 8, 'Will start report generation');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (9, 8, '2024-06-01', 'Security Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Jenny', 'Law', 'jenny@company.com', 2, '2023-02-01', 60000, TRUE, 'Associate');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Web Redesign', 'New website', '2024-07-01', '2024-12-01', 80000, 'Planned', 2, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (10, 'Wireframes', 'UX design', 9, '2024-08-01', FALSE, 30, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (16, 9, 'Starting wireframes');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (10, 9, '2024-07-01', 'UX Designer');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (10, 'Mockups', 'Visual design', 9, '2024-09-01', FALSE, 40, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (17, 9, 'Following up with branding');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (10, 9, '2024-07-01', 'Creative Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Kevin', 'Hart', 'kevin@company.com', 3, '2023-09-01', 55000, TRUE, 'HR Assistant');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Onboarding', 'New process', '2024-08-01', '2024-09-01', 2000, 'Planned', 3, 3);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (11, 'Handbook', 'Update PDF', 10, '2024-08-15', FALSE, 10, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (18, 10, 'Reviewing policies');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (11, 10, '2024-08-01', 'Admin');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (11, 'Welcome Kit', 'Swag bags', 10, '2024-09-01', FALSE, 10, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (19, 10, 'Ordering supplies');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (11, 10, '2024-08-01', 'Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Laura', 'Palmer', 'laura@company.com', 1, '2021-11-01', 89000, TRUE, 'Developer');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('DB Tuning', 'Query optimization', '2024-09-01', '2024-11-01', 50000, 'Planned', 1, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (12, 'Slow Queries', 'Find bottlenecks', 11, '2024-10-01', FALSE, 30, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (20, 11, 'Running EXPLAIN ANALYZE');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (12, 11, '2024-09-01', 'DBA');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (12, 'Indices', 'Add indices', 11, '2024-11-01', FALSE, 20, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (21, 11, 'Testing in staging');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (12, 11, '2024-09-01', 'Backend Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, role) VALUES ('Mike', 'Wazowski', 'mike@company.com', 2, '2023-10-01', 62000, TRUE, 'Writer');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, department_id, priority_level) VALUES ('Content Calendar', 'Blog plan', '2024-10-01', '2024-12-01', 10000, 'Planned', 2, 3);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (13, 'Draft Content', 'Writing posts', 12, '2024-11-01', FALSE, 50, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (22, 12, 'Brainstorming topics');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (13, 12, '2024-10-01', 'Copywriter');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, is_completed, estimated_hours, actual_hours) VALUES (13, 'Review', 'Edit draft', 5, '2024-12-01', FALSE, 20, 0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (23, 5, 'Waiting for edits');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_in_project) VALUES (13, 5, '2024-10-01', 'Editor');