DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    client_name VARCHAR(255),
    priority_level INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    duration_minutes INTEGER,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE,
    role_description TEXT,
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Senior Dev');
INSERT INTO projects (project_name, start_date, client_name, priority_level) VALUES ('Alpha System', '2023-01-01', 'Client X', 1);
INSERT INTO tasks (project_id, title, description, status, estimated_hours) VALUES (1, 'Setup DB', 'Initialize base schemas', 'Completed', 10);
INSERT INTO task_logs (task_id, log_entry, duration_minutes) VALUES (1, 'Initial migration', 120);
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (1, 1, '2023-01-02', 'Architect');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2022-05-10', 60000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Bob', 'White', 'bob.white@corp.com', 1, '2023-02-01', 75000, 'Junior Dev');
INSERT INTO projects (project_name, start_date, client_name, priority_level) VALUES ('Beta Platform', '2023-06-01', 'Client Y', 2);
INSERT INTO tasks (project_id, title, description, status, estimated_hours) VALUES (2, 'API Design', 'Define endpoints', 'In Progress', 40);
INSERT INTO task_logs (task_id, log_entry, duration_minutes) VALUES (2, 'Design session', 180);
INSERT INTO projects (project_name, start_date, client_name, priority_level) VALUES ('Gamma Migration', '2023-09-01', 'Client Z', 3);
INSERT INTO tasks (project_id, title, description, status, estimated_hours) VALUES (3, 'Backup', 'Legacy db backup', 'Pending', 20);
INSERT INTO task_logs (task_id, log_entry, duration_minutes) VALUES (3, 'Verification', 30);
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 3, '2023-04-15', 55000, 'Manager');
INSERT INTO projects (project_name, start_date, client_name, priority_level) VALUES ('Delta Internal', '2023-10-01', 'Internal', 5);
INSERT INTO tasks (project_id, title, description, status, estimated_hours) VALUES (4, 'Policy update', 'Review compliance', 'Pending', 15);
INSERT INTO task_logs (task_id, log_entry, duration_minutes) VALUES (4, 'Drafting', 60);
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (2, 2, '2023-06-05', 'Lead');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (3, 3, '2023-09-02', 'Support');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (4, 4, '2023-10-05', 'Coordinator');