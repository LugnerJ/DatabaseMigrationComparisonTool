DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_rate INTEGER;
ALTER TABLE projects ADD COLUMN overhead_cost INTEGER;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN performance_metric INTEGER;
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'active');
INSERT INTO tasks (project_id, task_title, description, assigned_to) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial setup looks good');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');

INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Berlin', 100000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Paris', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Black', 'charlie@corp.com', 4, 80000);
INSERT INTO projects (project_name, start_date, status) VALUES ('AI Research', '2023-06-01', 'active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Data Warehouse', '2023-09-01', 'pending');
INSERT INTO projects (project_name, start_date, status) VALUES ('Web Redesign', '2023-11-01', 'planned');
INSERT INTO tasks (project_id, task_title, description, assigned_to) VALUES (2, 'Data Cleaning', 'Remove duplicates', 2);
INSERT INTO tasks (project_id, task_title, description, assigned_to) VALUES (2, 'Model Training', 'Train XGBoost model', 1);
INSERT INTO tasks (project_id, task_title, description, assigned_to) VALUES (3, 'Schema Design', 'Define table structures', 3);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Working on training');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Design ready');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Data Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Consultant');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'QA Engineer');