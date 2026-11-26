DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level SMALLINT,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed_percentage SMALLINT,
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(completed_percentage) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Research', 'Building B', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22', 1);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (5001, 'System Migration', '2023-01-01', '2023-12-31', 101, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (5002, 'Database Optimization', '2023-06-01', '2023-09-01', 101, 2, 'Planning');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, completed_percentage, deadline) VALUES (9001, 5001, 102, 'Define schema requirements', 40, 100, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, completed_percentage, deadline) VALUES (9002, 5001, 102, 'Setup migration scripts', 80, 50, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, completed_percentage, deadline) VALUES (9003, 5002, 102, 'Identify slow queries', 20, 0, '2023-07-01 17:00:00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;

UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 101;
UPDATE employees SET internal_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET emergency_contact = 'John Smith' WHERE emp_id = 101;
UPDATE projects SET project_notes = 'High priority initiative' WHERE project_id = 5001;
UPDATE projects SET project_tags = 'infrastructure,migration,legacy' WHERE project_id = 5001;
UPDATE project_tasks SET priority_label = 'Critical' WHERE task_id = 9001;
UPDATE project_tasks SET quality_score = 95 WHERE task_id = 9001;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 400000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Marketing', 'Building E', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, middle_name) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 70000, '2022-05-10', 3, 'Alan');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, middle_name) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 90000, '2021-11-20', 4, 'Lynn');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, middle_name) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 75000, '2023-01-05', 5, 'Jack');

UPDATE employees SET internal_phone = '555-0103' WHERE emp_id = 103;
UPDATE employees SET internal_phone = '555-0104' WHERE emp_id = 104;
UPDATE employees SET internal_phone = '555-0105' WHERE emp_id = 105;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN progress_log TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status, visibility_setting) VALUES (5003, 'Client Portal', '2023-08-01', '2024-01-01', 101, 3, 'Planning', 'Public');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, completed_percentage, deadline, is_flagged) VALUES (9004, 5003, 102, 'Mockup design', 30, 0, '2023-09-01 17:00:00', FALSE);

UPDATE project_tasks SET is_flagged = TRUE WHERE task_id = 9002;
UPDATE project_tasks SET block_reason = 'Waiting for database access' WHERE task_id = 9002;

ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Developer' WHERE emp_id = 102;
UPDATE employees SET job_title = 'HR Specialist' WHERE emp_id = 103;
UPDATE employees SET job_title = 'Sales Associate' WHERE emp_id = 104;
UPDATE employees SET job_title = 'Marketing Analyst' WHERE emp_id = 105;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_expenditure NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewed_by_emp_id INTEGER;

UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 5001;
UPDATE projects SET actual_expenditure = 45000.00 WHERE project_id = 5001;
UPDATE project_tasks SET review_status = 'Pending' WHERE task_id = 9001;
UPDATE project_tasks SET reviewed_by_emp_id = 101 WHERE task_id = 9001;

INSERT INTO departments (dept_id, dept_name, office_location, budget, parent_dept_id) VALUES (6, 'DevOps', 'Building A', 150000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, job_title) VALUES (106, 'Frank', 'Castle', 'frank@company.com', 92000, '2023-02-15', 6, 'DevOps Engineer');

ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET city = 'New York' WHERE emp_id = 101;
UPDATE employees SET city = 'San Francisco' WHERE emp_id = 102;
UPDATE employees SET city = 'Chicago' WHERE emp_id = 103;
UPDATE employees SET city = 'Austin' WHERE emp_id = 104;
UPDATE employees SET city = 'Seattle' WHERE emp_id = 105;
UPDATE employees SET city = 'Denver' WHERE emp_id = 106;

UPDATE projects SET archive_flag = FALSE WHERE project_id IN (5001, 5002, 5003);
UPDATE project_tasks SET review_status = 'Approved' WHERE task_id = 9001;

ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
UPDATE project_tasks SET complexity_level = 'High' WHERE task_id = 9001;
UPDATE project_tasks SET complexity_level = 'Medium' WHERE task_id = 9002;
UPDATE project_tasks SET complexity_level = 'Low' WHERE task_id = 9003;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name, changed_by) VALUES ('INIT', 'All', 'Admin');