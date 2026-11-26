DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE app_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    role_type VARCHAR(50),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON employee_details TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;

GRANT SELECT ON departments TO app_reader;
GRANT SELECT ON app_users TO app_reader;
GRANT SELECT ON employee_details TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_members TO app_reader;
GRANT SELECT ON project_tasks TO app_reader;

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'LOC-001', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Marketing', 'LOC-002', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (3, 'HR', 'LOC-003', 150000.00);

INSERT INTO app_users (user_id, username, email, role_type, is_admin) VALUES (101, 'admin_user', 'admin@corp.com', 'SUPERUSER', TRUE);
INSERT INTO app_users (user_id, username, email, role_type, is_admin) VALUES (102, 'dev_user', 'dev@corp.com', 'DEVELOPER', FALSE);
INSERT INTO app_users (user_id, username, email, role_type, is_admin) VALUES (103, 'marketer_user', 'mkt@corp.com', 'MARKETER', FALSE);

INSERT INTO employee_details (emp_id, user_id, dept_id, first_name, last_name, salary) VALUES (1, 101, 1, 'John', 'Doe', 90000.00);
INSERT INTO employee_details (emp_id, user_id, dept_id, first_name, last_name, salary) VALUES (2, 102, 1, 'Jane', 'Smith', 85000.00);
INSERT INTO employee_details (emp_id, user_id, dept_id, first_name, last_name, salary) VALUES (3, 103, 2, 'Alice', 'Brown', 75000.00);

INSERT INTO projects (project_id, project_name, status, budget_allocated, manager_id) VALUES (500, 'Cloud Migration', 'IN-PROGRESS', 100000.00, 101);
INSERT INTO projects (project_id, project_name, status, budget_allocated, manager_id) VALUES (501, 'Social Media Campaign', 'PLANNED', 50000.00, 103);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority) VALUES (1001, 500, 2, 'Setup Terraform', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority) VALUES (1002, 500, 2, 'Configure AWS', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority) VALUES (1003, 501, 3, 'Design Creative', 2);

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS status_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

UPDATE employee_details SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 3 WHERE priority > 3;
UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE is_admin = TRUE;
UPDATE departments SET budget = budget + 10000 WHERE dept_id = 2;
UPDATE project_members SET role_description = 'Lead' WHERE role_description IS NULL;

INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (999, 500, 1, 'Project Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (998, 500, 2, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (997, 501, 3, 'Designer');