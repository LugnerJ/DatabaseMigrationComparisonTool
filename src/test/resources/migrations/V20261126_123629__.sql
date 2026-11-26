DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_roles;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20) DEFAULT 'planned',
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'todo',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000);
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 80000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Systems Architect');
INSERT INTO projects (department_id, project_name, start_date, status, priority) VALUES (1, 'Database Migration', CURRENT_DATE, 'in_progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Design Schema', 'in_progress', 20);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Setup Infrastructure', 'todo', 40);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Started working on the schema design.');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE projects SET budget_estimate = 25000.00 WHERE project_name = 'Database Migration';
UPDATE tasks SET complexity_level = 5 WHERE title = 'Design Schema';
UPDATE task_comments SET is_read = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET hours_allocated = 100 WHERE role = 'Lead';

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER
);

INSERT INTO user_roles (role_name, access_level) VALUES ('Admin', 10), ('Manager', 5), ('Staff', 1);

INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 150000);
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'Recruiter');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 90000, 'Sales Director');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 65000, 'Content Manager');

INSERT INTO projects (department_id, project_name, start_date, status, priority) VALUES (3, 'Q3 Sales Campaign', '2023-09-01', 'planned', 2);
INSERT INTO projects (department_id, project_name, start_date, status, priority) VALUES (4, 'Social Media Rebrand', '2023-10-01', 'planned', 3);

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 4, 'Draft Sales Pitch', 'todo', 15);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (3, 5, 'Update Logo Assets', 'todo', 25);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 4, 'Ready to begin.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 5, 'Need design team approval.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Lead');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE projects SET status = 'completed' WHERE project_id = 1;