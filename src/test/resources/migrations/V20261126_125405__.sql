DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    role_name VARCHAR(50),
    last_login TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT junior_dev TO developer_role;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Marketing', 'Building E', 150000.00);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Alice', 'Brown', 'alice.brown@company.com', 2, '2019-11-10', 78000);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@company.com', 4, '2022-05-05', 65000);
INSERT INTO projects (project_id, title, description, start_date, status) VALUES (1, 'Cloud Migration', 'Moving infra to AWS', '2023-01-01', 'In Progress');
INSERT INTO projects (project_id, title, description, start_date, status) VALUES (2, 'New Website', 'Redesign UI', '2023-02-01', 'Planning');
INSERT INTO projects (project_id, title, description, start_date, status) VALUES (3, 'Internal Tools', 'Admin panel improvements', '2023-03-01', 'Active');
INSERT INTO projects (project_id, title, description, start_date, status) VALUES (4, 'Mobile App', 'iOS and Android', '2023-04-01', 'Backlog');
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (10, 1, 'Setup VPC', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (11, 1, 'Database Migration', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (12, 2, 'Design Mockups', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (13, 3, 'Fix Login Bug', 3);
INSERT INTO project_assignments (assignment_id, employee_id, task_id) VALUES (1, 101, 10);
INSERT INTO project_assignments (assignment_id, employee_id, task_id) VALUES (2, 102, 11);
INSERT INTO project_assignments (assignment_id, employee_id, task_id) VALUES (3, 103, 12);
INSERT INTO project_assignments (assignment_id, employee_id, task_id) VALUES (4, 101, 13);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users_auth ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employee_details RENAME COLUMN first_name TO given_name;
ALTER TABLE employee_details RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('admin_user', 'hash_value_1', 'admin');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('manager_user', 'hash_value_2', 'manager');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('dev_user', 'hash_value_3', 'developer');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('hr_user', 'hash_value_4', 'hr');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('sales_user', 'hash_value_5', 'sales');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('marketing_user', 'hash_value_6', 'marketing');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('intern_user', 'hash_value_7', 'intern');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('support_user', 'hash_value_8', 'support');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('qa_user', 'hash_value_9', 'qa');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('legal_user', 'hash_value_10', 'legal');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users_auth ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE employee_details ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE users_auth ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_assigned VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE users_auth ADD COLUMN preferences_theme VARCHAR(20) DEFAULT 'Light';