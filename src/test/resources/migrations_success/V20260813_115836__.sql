DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT,
    status_code VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON tasks TO task_analyst;
GRANT SELECT ON task_comments TO task_analyst;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2);
INSERT INTO projects (project_name, start_date, department_id, priority_level, status_code) VALUES ('Cloud Migration', '2023-01-01', 1, 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 'Define tables and relationships', 1, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE tasks ADD COLUMN severity_level INT DEFAULT 3;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INT;

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started the database migration process.');

ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(3);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);

GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;

COMMIT;