DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS viewer_role;
DROP USER IF EXISTS data_scientist_user;
DROP USER IF EXISTS intern_user;

CREATE ROLE analyst_role;
CREATE ROLE viewer_role;

CREATE USER data_scientist_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO data_scientist_user;
GRANT viewer_role TO intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER,
    office_phone VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    affected_row_id INTEGER,
    changed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    role_description VARCHAR(255)
);

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO analyst_role;
GRANT SELECT ON audit_logs TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON employees TO viewer_role;
GRANT SELECT ON tasks TO viewer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_level) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 4);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_level) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2022-07-01', 3);

INSERT INTO tasks (employee_id, title, description, priority, status, estimated_hours) VALUES (1, 'Setup DB', 'Initialize main database schema', 1, 'In Progress', 20);
INSERT INTO tasks (employee_id, title, description, priority, status, estimated_hours) VALUES (1, 'API Documentation', 'Draft OpenAPI specs', 2, 'Pending', 10);
INSERT INTO tasks (employee_id, title, description, priority, status, estimated_hours) VALUES (2, 'Refactor UI', 'Clean up component library', 3, 'Done', 40);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Please ensure indices are created.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Acknowledged.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'This is looking great.');

INSERT INTO project_assignments (employee_id, project_name, start_date, role_description) VALUES (1, 'Migration Project', '2023-01-01', 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_name, start_date, role_description) VALUES (2, 'Migration Project', '2023-01-01', 'Support');

INSERT INTO audit_logs (table_name, operation, affected_row_id, changed_by) VALUES ('employees', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, operation, affected_row_id, changed_by) VALUES ('tasks', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, operation, affected_row_id, changed_by) VALUES ('tasks', 'UPDATE', 3, 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN contractual_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);