DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    action_type VARCHAR(20),
    description TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(150),
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(20),
    priority INTEGER,
    start_date DATE,
    due_date DATE,
    notes TEXT
);

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Edward', 'Norton', 'ed@company.com', 4);

INSERT INTO projects (title, description, department_id) VALUES ('Cloud Migration', 'Migrate all services to cloud', 1);
INSERT INTO projects (title, description, department_id) VALUES ('HR Portal Update', 'Internal portal maintenance', 2);
INSERT INTO projects (title, description, department_id) VALUES ('Market Research', 'Global research campaign', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (1, 'Initial Analysis', 1, 'Completed', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (1, 'Database Migration', 2, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (2, 'Fix Login Issues', 3, 'Pending', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (3, 'Survey Creation', 4, 'In Progress', 3);

INSERT INTO employee_logs (employee_id, action_type, description) VALUES (1, 'LOGIN', 'User Alice logged into the system.');
INSERT INTO employee_logs (employee_id, action_type, description) VALUES (2, 'TASK_UPDATE', 'User Bob updated task: Database Migration');
INSERT INTO employee_logs (employee_id, action_type, description) VALUES (3, 'PROFILE_UPDATE', 'User Charlie updated contact details.');
INSERT INTO employee_logs (employee_id, action_type, description) VALUES (4, 'TASK_CREATE', 'User Diana created a new task.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_logs ADD COLUMN ip_address VARCHAR(45);