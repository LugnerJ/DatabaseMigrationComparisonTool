DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    employment_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    status TEXT DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_name TEXT,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 60000);

INSERT INTO projects (project_name, deadline, priority, description) VALUES ('Cloud Migration', '2025-12-31', 3, 'Migrate all legacy servers to cloud');
INSERT INTO projects (project_name, deadline, priority, description) VALUES ('Employee Portal', '2025-06-30', 2, 'Build a new UI for employee records');

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Analyze Infrastructure', 'completed', 40);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Configure VPC', 'in_progress', 80);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 3, 'Design DB Schema', 'pending', 60);

INSERT INTO task_comments (task_id, author_name, comment_text) VALUES (1, 'Alice Smith', 'Infrastructure analysis complete.');
INSERT INTO task_comments (task_id, author_name, comment_text) VALUES (2, 'Bob Jones', 'VPC configuration is ongoing.');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'DevOps Engineer');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;

UPDATE projects SET progress_percentage = 50 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE tasks SET severity_level = 'high' WHERE id = 1;
UPDATE tasks SET severity_level = 'medium' WHERE id = 2;
UPDATE tasks SET severity_level = 'low' WHERE id = 3;

CREATE TABLE system_audit_logs (
    id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table TEXT
);

INSERT INTO system_audit_logs (event_type, affected_table) VALUES ('TABLE_CREATION', 'all');
INSERT INTO system_audit_logs (event_type, affected_table) VALUES ('USER_CREATION', 'roles');
INSERT INTO system_audit_logs (event_type, affected_table) VALUES ('INITIAL_DATA_LOAD', 'employees');

CREATE TABLE feature_flags (
    id SERIAL PRIMARY KEY,
    flag_name TEXT UNIQUE,
    is_enabled BOOLEAN DEFAULT FALSE
);

INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('enable_email_notifications', TRUE);
INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('enable_dark_mode', FALSE);
INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('enable_api_access', TRUE);

ALTER TABLE feature_flags ADD COLUMN description TEXT;
UPDATE feature_flags SET description = 'Enables automated email alerts' WHERE flag_name = 'enable_email_notifications';
UPDATE feature_flags SET description = 'Enables system dark mode' WHERE flag_name = 'enable_dark_mode';
UPDATE feature_flags SET description = 'Allows third party API access' WHERE flag_name = 'enable_api_access';

CREATE TABLE office_locations (
    id SERIAL PRIMARY KEY,
    city TEXT,
    building_name TEXT,
    capacity INTEGER
);

INSERT INTO office_locations (city, building_name, capacity) VALUES ('New York', 'Tower A', 500);
INSERT INTO office_locations (city, building_name, capacity) VALUES ('London', 'Office B', 300);

CREATE TABLE hardware_inventory (
    id SERIAL PRIMARY KEY,
    item_name TEXT,
    assigned_to_employee_id INTEGER REFERENCES employees(id),
    purchase_date DATE
);

INSERT INTO hardware_inventory (item_name, assigned_to_employee_id, purchase_date) VALUES ('Laptop Pro', 1, '2023-01-10');
INSERT INTO hardware_inventory (item_name, assigned_to_employee_id, purchase_date) VALUES ('Monitor 4K', 2, '2023-02-15');

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 1 WHERE id = 2;

CREATE TABLE project_dependencies (
    id SERIAL PRIMARY KEY,
    main_project_id INTEGER REFERENCES projects(id),
    depends_on_project_id INTEGER REFERENCES projects(id)
);

INSERT INTO project_dependencies (main_project_id, depends_on_project_id) VALUES (2, 1);

CREATE TABLE department_stats (
    dept_id INTEGER REFERENCES departments(id),
    total_employees INTEGER,
    average_salary NUMERIC(12, 2)
);

INSERT INTO department_stats (dept_id, total_employees, average_salary) VALUES (1, 2, 90000.00);
INSERT INTO department_stats (dept_id, total_employees, average_salary) VALUES (2, 1, 60000.00);

ALTER TABLE employees ADD COLUMN skills TEXT;
UPDATE employees SET skills = 'Java, SQL, Docker' WHERE id = 1;
UPDATE employees SET skills = 'Python, AWS, Terraform' WHERE id = 2;
UPDATE employees SET skills = 'Management, HR, Excel' WHERE id = 3;

COMMIT;