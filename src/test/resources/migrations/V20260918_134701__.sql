DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_auditor;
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
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO system_auditor;
GRANT SELECT ON employees TO system_auditor;
GRANT SELECT ON projects TO system_auditor;
GRANT SELECT ON tasks TO system_auditor;
GRANT SELECT ON task_comments TO system_auditor;
GRANT SELECT ON project_assignments TO system_auditor;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'Marketing', 'Building B', 250000.00, 'MKT');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active, phone_number, emergency_contact) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, TRUE, '555-0101', 'Bob Smith');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active, phone_number, emergency_contact) VALUES (102, 'Charlie', 'Brown', 'charlie@company.com', 2, '2021-03-22', 60000.00, TRUE, '555-0102', 'Lucy Brown');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, kpi_target) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1, 95.50);
INSERT INTO tasks (task_id, project_id, task_description, due_date, status, assigned_to, estimated_hours, actual_hours) VALUES (1001, 500, 'Setup Database Server', '2023-02-01', 'IN_PROGRESS', 101, 40, 35);
INSERT INTO tasks (task_id, project_id, task_description, due_date, status, assigned_to, estimated_hours, actual_hours) VALUES (1002, 500, 'Configure Firewall', '2023-02-15', 'PENDING', 101, 20, 0);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_date) VALUES (5001, 500, 101, 'Lead Engineer', '2023-01-01');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Base setup completed.', 101);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 500;
UPDATE tasks SET status = 'COMPLETED' WHERE task_id = 1001;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(150);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_name) VALUES (3, 'HR', 'Building C', 150000.00, 'HRD', 'Jane Doe');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active, phone_number, emergency_contact, office_floor) VALUES (103, 'David', 'Miller', 'david@company.com', 3, '2022-05-10', 55000.00, TRUE, '555-0103', 'Sarah Miller', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, kpi_target, budget_approved) VALUES (501, 'Recruitment Drive', '2023-06-01', '2023-09-01', 103, 3, 80.00, TRUE);
INSERT INTO tasks (task_id, project_id, task_description, due_date, status, assigned_to, estimated_hours, actual_hours, priority_weight) VALUES (1003, 501, 'Review Resumes', '2023-06-15', 'OPEN', 103, 10, 0, 5);
UPDATE tasks SET actual_hours = 12 WHERE task_id = 1001;
UPDATE employees SET office_floor = 1 WHERE dept_id = 1;
UPDATE employees SET office_floor = 2 WHERE dept_id = 2;
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 1003, 'Starting screening process.', 103);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_date) VALUES (5002, 501, 103, 'HR Lead', '2023-06-01');
ALTER TABLE projects ADD COLUMN department_reference INTEGER;
UPDATE projects SET department_reference = 1 WHERE project_id = 500;
UPDATE projects SET department_reference = 3 WHERE project_id = 501;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
UPDATE employees SET nationality = 'USA' WHERE emp_id IN (101, 102, 103);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
UPDATE departments SET head_count_limit = 50 WHERE dept_id = 1;
UPDATE departments SET head_count_limit = 30 WHERE dept_id = 2;
UPDATE departments SET head_count_limit = 10 WHERE dept_id = 3;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'LOW' WHERE task_id = 1003;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(8,2);
UPDATE project_assignments SET hourly_rate = 150.00 WHERE employee_id = 101;
UPDATE project_assignments SET hourly_rate = 100.00 WHERE employee_id = 103;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
UPDATE employees SET remote_work_status = TRUE WHERE emp_id = 101;
UPDATE employees SET remote_work_status = FALSE WHERE emp_id = 102;
UPDATE employees SET remote_work_status = FALSE WHERE emp_id = 103;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
UPDATE departments SET building_id = 10 WHERE dept_id = 1;
UPDATE departments SET building_id = 20 WHERE dept_id = 2;
UPDATE departments SET building_id = 30 WHERE dept_id = 3;
INSERT INTO tasks (task_id, project_id, task_description, due_date, status, assigned_to, estimated_hours, actual_hours, priority_weight, severity_level) VALUES (1004, 500, 'Code Review', '2023-03-01', 'BACKLOG', 101, 15, 0, 8, 'MEDIUM');
UPDATE projects SET project_name = 'Cloud Infrastructure Migration' WHERE project_id = 500;
UPDATE departments SET dept_name = 'Global Engineering' WHERE dept_id = 1;
UPDATE employees SET last_name = 'Smith-Jones' WHERE emp_id = 101;
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9003, 1004, 'Scheduled for next sprint.', 101);
UPDATE projects SET kpi_target = 98.00 WHERE project_id = 500;
UPDATE employees SET salary = salary * 1.02 WHERE dept_id = 2;
UPDATE departments SET budget = budget * 1.1 WHERE dept_id = 3;
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active, phone_number, emergency_contact, office_floor, nationality, remote_work_status) VALUES (104, 'Eva', 'Green', 'eva@company.com', 1, '2023-07-01', 90000.00, TRUE, '555-0104', 'Mark Green', 1, 'UK', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, assigned_date, hourly_rate) VALUES (5003, 500, 104, 'Senior Architect', '2023-07-01', 200.00);
UPDATE tasks SET status = 'IN_PROGRESS' WHERE task_id = 1004;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 1004;
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);
UPDATE tasks SET category_tag = 'Infrastructure' WHERE project_id = 500;
UPDATE tasks SET category_tag = 'Administrative' WHERE project_id = 501;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
UPDATE projects SET tags = 'Cloud,Database' WHERE project_id = 500;
UPDATE projects SET tags = 'Recruitment' WHERE project_id = 501;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
UPDATE employees SET profile_summary = 'Expert in Database systems.' WHERE emp_id = 101;
UPDATE employees SET profile_summary = 'General HR specialist.' WHERE emp_id = 103;
UPDATE employees SET profile_summary = 'Junior Cloud Architect.' WHERE emp_id = 104;