DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    role VARCHAR(50),
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT,
    manager_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255),
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Engineering', 'ENG', 'Berlin', 500000.00);
INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Human Resources', 'HR', 'Munich', 100000.00);
INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Marketing', 'MKT', 'Hamburg', 250000.00);
INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Finance', 'FIN', 'Frankfurt', 300000.00);
INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Sales', 'SAL', 'Berlin', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role, salary) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 'Lead Engineer', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role, salary) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-10', 'Developer', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role, salary) VALUES (2, 'Alice', 'Brown', 'a.brown@company.com', '2019-11-20', 'HR Manager', 65000);

INSERT INTO projects (name, start_date, manager_id, internal_code) VALUES ('Cloud Migration', '2023-01-01', 1, 'PRJ-001');
INSERT INTO projects (name, start_date, manager_id, internal_code) VALUES ('Employee Portal', '2023-06-01', 2, 'PRJ-002');

INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Setup VPC', 2, 'in-progress', 20);
INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Database Migration', 2, 'pending', 40);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'VPC configuration started', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;