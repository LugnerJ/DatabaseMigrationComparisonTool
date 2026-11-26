DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(200) NOT NULL,
    due_date TIMESTAMP,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    allocation_percentage INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 5000000);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 2000000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 90000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-06-15', 1, 95000, 'Lead Engineer');
INSERT INTO projects (project_name, department_id, status) VALUES ('Project Alpha', 1, 'In Progress');
INSERT INTO projects (project_name, department_id, status) VALUES ('Project Beta', 2, 'Planning');
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial schema migration completed.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Looks good, please proceed with indices.');
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (1, 1, 'Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (1, 2, 'Manager', 50);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-03-01', 2, 75000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-04-10', 2, 72000, 'Coordinator');
INSERT INTO projects (project_name, department_id, status) VALUES ('Marketing Campaign 2024', 2, 'Planning');
INSERT INTO tasks (project_id, task_name, priority) VALUES (2, 'Market Research', 1);
INSERT INTO tasks (project_id, task_name, priority) VALUES (2, 'Social Media Strategy', 2);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 3, 'Drafting initial demographics.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 4, 'Ready for review.');
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (2, 3, 'Analyst', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (2, 4, 'Coordinator', 80);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET tags = 'infrastructure' WHERE task_id = 1;
UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Beta Group' WHERE project_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-15', 1, 65000, 'Junior Dev');
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Unit Testing', 3);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (5, 5, 'Tests are running.');
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percentage) VALUES (1, 5, 'Junior Developer', 100);
UPDATE employees SET manager_id = 2 WHERE employee_id = 1;
UPDATE employees SET manager_id = 2 WHERE employee_id = 5;
UPDATE tasks SET last_updated_by = 1 WHERE task_id = 1;
UPDATE tasks SET last_updated_by = 2 WHERE task_id = 2;
UPDATE tasks SET last_updated_by = 3 WHERE task_id = 3;
UPDATE tasks SET last_updated_by = 4 WHERE task_id = 4;
UPDATE tasks SET last_updated_by = 5 WHERE task_id = 5;
UPDATE departments SET updated_at = CURRENT_TIMESTAMP;
UPDATE employees SET is_active = FALSE WHERE employee_id = 5;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;
UPDATE tasks SET approval_required = TRUE WHERE project_id = 1;
UPDATE tasks SET notes = 'Need security review.' WHERE project_id = 1;
UPDATE projects SET description = 'Main platform build.' WHERE project_id = 1;
UPDATE projects SET description = 'New annual campaign.' WHERE project_id = 2;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id < 10;
UPDATE employees SET national_id = 'ABC-123' WHERE employee_id = 1;
UPDATE employees SET national_id = 'DEF-456' WHERE employee_id = 2;
UPDATE employees SET national_id = 'GHI-789' WHERE employee_id = 3;
UPDATE employees SET national_id = 'JKL-012' WHERE employee_id = 4;
UPDATE employees SET national_id = 'MNO-345' WHERE employee_id = 5;
UPDATE departments SET budget = 6000000 WHERE department_id = 1;
UPDATE departments SET budget = 2500000 WHERE department_id = 2;
UPDATE projects SET contract_value = 500000 WHERE project_id = 1;
UPDATE projects SET contract_value = 250000 WHERE project_id = 2;
UPDATE tasks SET actual_hours = 40 WHERE task_id = 1;
UPDATE tasks SET actual_hours = 20 WHERE task_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE employees SET date_of_birth = '1990-01-01' WHERE employee_id = 1;
UPDATE employees SET date_of_birth = '1985-05-15' WHERE employee_id = 2;
UPDATE employees SET date_of_birth = '1992-07-20' WHERE employee_id = 3;
UPDATE employees SET date_of_birth = '1988-11-12' WHERE employee_id = 4;
UPDATE employees SET date_of_birth = '1995-02-25' WHERE employee_id = 5;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE employee_id = 1;
UPDATE employees SET emergency_contact = 'John Smith' WHERE employee_id = 2;
UPDATE employees SET emergency_contact = 'Mark Brown' WHERE employee_id = 3;
UPDATE employees SET emergency_contact = 'Lucy White' WHERE employee_id = 4;
UPDATE employees SET emergency_contact = 'Sam Davis' WHERE employee_id = 5;
UPDATE tasks SET blocker_task_id = 1 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 4 WHERE task_id = 3;
UPDATE tasks SET complexity_score = 2 WHERE task_id = 4;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 5;
UPDATE projects SET security_clearance_required = 'High' WHERE project_id = 1;
UPDATE projects SET security_clearance_required = 'Low' WHERE project_id = 2;
UPDATE departments SET office_location = 'Building A-Wing' WHERE department_id = 1;
UPDATE departments SET office_location = 'Building B-Wing' WHERE department_id = 2