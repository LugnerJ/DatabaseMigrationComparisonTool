DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    salary_level INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    allocated_percentage INT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN transaction_id INT;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000, 'Building B', 'MKT-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 300000, 'Building C', 'FIN-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 150000, 'Building D', 'HR-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 400000, 'Building E', 'SAL-01');

INSERT INTO employees (first_name, last_name, email, department_id, salary_level, phone_number) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 5, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary_level, phone_number) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 4, '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary_level, phone_number) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, 3, '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary_level, phone_number) VALUES ('David', 'Wilson', 'david@company.com', 3, 5, '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, salary_level, phone_number) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 2, '555-0105');

INSERT INTO projects (title, description, manager_id, status, priority_level) VALUES ('Cloud Migration', 'Moving infra to AWS', 1, 'In Progress', 1);
INSERT INTO projects (title, description, manager_id, status, priority_level) VALUES ('Q3 Campaign', 'Global marketing initiative', 2, 'Planning', 2);
INSERT INTO projects (title, description, manager_id, status, priority_level) VALUES ('Budget Audit', 'Internal financial review', 4, 'Pending', 3);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Data Backup', 1, 3, 20);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'VPC Setup', 2, 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (2, 'Ad Creative', 1, 2, 60);

INSERT INTO task_comments (task_id, author_id, comment_text, is_public) VALUES (1, 1, 'Backup started successfully', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_public) VALUES (2, 3, 'VPC configuration in progress', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_public) VALUES (3, 2, 'Creative assets pending approval', FALSE);

INSERT INTO audit_logs (table_name, operation_type, changed_by, transaction_id) VALUES ('projects', 'INSERT', 'admin', 1001);
INSERT INTO audit_logs (table_name, operation_type, changed_by, transaction_id) VALUES ('project_tasks', 'UPDATE', 'alice', 1002);
INSERT INTO audit_logs (table_name, operation_type, changed_by, transaction_id) VALUES ('employees', 'DELETE', 'admin', 1003);
INSERT INTO audit_logs (table_name, operation_type, changed_by, transaction_id) VALUES ('departments', 'INSERT', 'admin', 1004);
INSERT INTO audit_logs (table_name, operation_type, changed_by, transaction_id) VALUES ('projects', 'UPDATE', 'bob', 1005);

INSERT INTO project_assignments (project_id, employee_id, allocated_percentage) VALUES (1, 1, 50);
INSERT INTO project_assignments (project_id, employee_id, allocated_percentage) VALUES (1, 3, 100);
INSERT INTO project_assignments (project_id, employee_id, allocated_percentage) VALUES (2, 2, 80);
INSERT INTO project_assignments (project_id, employee_id, allocated_percentage) VALUES (3, 4, 30);
INSERT INTO project_assignments (project_id, employee_id, allocated_percentage) VALUES (2, 5, 20);

ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN start_time TIME;