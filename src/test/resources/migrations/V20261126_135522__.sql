DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS app_admin_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(500),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE TABLE users_audit (
    audit_id SERIAL PRIMARY KEY,
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    action_performed TEXT
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;

INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (3, 'HR', 'San Francisco', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (4, 'Sales', 'Berlin', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_limit) VALUES (5, 'Support', 'Tokyo', 100000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 72000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-06-10', 65000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 4, '2023-02-14', 78000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (5002, 'Brand Refresh', '2024-04-01', '2024-09-30', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (5003, 'Staff Training', '2024-05-01', '2024-08-01', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status) VALUES (9001, 5001, 'Setup AWS environment', 101, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status) VALUES (9002, 5001, 'Database configuration', 102, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status) VALUES (9003, 5002, 'Design new logo', 103, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status) VALUES (9004, 5003, 'Schedule seminars', 104, 'Not Started');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1, 101, 5001, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (2, 102, 5001, 'Database Admin', 120);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (3, 103, 5002, 'Graphic Designer', 80);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (4, 104, 5003, 'HR Coordinator', 40);

INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Initialized initial database structure');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Inserted baseline department records');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Inserted employee records');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Assigned staff to initial projects');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Granted permissions to database roles');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employee_details SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employee_details SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;

UPDATE project_tasks SET due_date = '2024-06-30' WHERE task_id = 9001;
UPDATE project_tasks SET due_date = '2024-07-15' WHERE task_id = 9002;
UPDATE project_tasks SET due_date = '2024-08-30' WHERE task_id = 9003;
UPDATE project_tasks SET due_date = '2024-09-01' WHERE task_id = 9004;

UPDATE projects SET is_confidential = TRUE WHERE project_id = 5001;

INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Applied schema evolution updates');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Updated phone numbers for all active employees');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Populated management links for departments');
INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Set project deadlines and confidentiality statuses');

UPDATE employee_details SET middle_name = 'J.' WHERE emp_id = 101;
UPDATE employee_details SET middle_name = 'A.' WHERE emp_id = 102;
UPDATE employee_details SET middle_name = 'B.' WHERE emp_id = 103;
UPDATE employee_details SET middle_name = 'C.' WHERE emp_id = 104;
UPDATE employee_details SET middle_name = 'D.' WHERE emp_id = 105;

INSERT INTO users_audit (changed_by, action_performed) VALUES ('admin', 'Populated missing middle names for staff');

SELECT * FROM departments;
SELECT * FROM employee_details;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_assignments;
SELECT * FROM users_audit;

COMMIT;