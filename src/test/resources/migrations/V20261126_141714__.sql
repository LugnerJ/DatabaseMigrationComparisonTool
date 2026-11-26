DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    hire_date DATE NOT NULL,
    salary_level INTEGER DEFAULT 1,
    office_location TEXT
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE,
    head_of_department_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2),
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority_level INTEGER DEFAULT 5
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_description TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@corp.com', 'Senior Developer');
INSERT INTO employees (user_id, first_name, last_name, hire_date) VALUES (1, 'John', 'Doe', '2020-01-01');
INSERT INTO employees (user_id, first_name, last_name, hire_date) VALUES (2, 'Jane', 'Smith', '2021-05-15');
INSERT INTO company_departments (department_name, budget_allocation, floor_number) VALUES ('Engineering', 500000.00, 3);
INSERT INTO company_departments (department_name, budget_allocation, floor_number) VALUES ('Sales', 250000.00, 1);
INSERT INTO projects (project_name, department_id, start_date) VALUES ('Database Migration', 1, '2023-10-01');
INSERT INTO tasks (project_id, task_description, assigned_to_employee_id, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (project_id, task_description, assigned_to_employee_id, estimated_hours) VALUES (1, 'Data Migration', 2, 80);
INSERT INTO project_memberships (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_memberships (project_id, employee_id, role_description) VALUES (1, 2, 'Data Engineer');

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users (username, email) VALUES ('temp1', 't1@corp.com'), ('temp2', 't2@corp.com'), ('temp3', 't3@corp.com');
INSERT INTO employees (user_id, first_name, last_name, hire_date) VALUES (3, 'A', 'B', '2023-01-01'), (4, 'C', 'D', '2023-01-02'), (5, 'E', 'F', '2023-01-03');
INSERT INTO projects (project_name, department_id) VALUES ('Sub Project A', 1), ('Sub Project B', 1), ('Maintenance', 2);
INSERT INTO tasks (project_id, task_description) VALUES (1, 'Task X'), (1, 'Task Y'), (2, 'Task Z');

UPDATE users SET bio = 'New bio description' WHERE username LIKE 'temp%';
UPDATE projects SET status = 'active' WHERE project_name = 'Database Migration';
UPDATE company_departments SET budget_allocation = budget_allocation * 1.1;

DELETE FROM employees WHERE employee_id = 5;
DELETE FROM users WHERE username = 'temp3';

SELECT * FROM users;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM project_memberships;
SELECT * FROM company_departments;

VACUUM ANALYZE users;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE company_departments;