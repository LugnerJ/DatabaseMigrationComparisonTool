DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(id),
    objectives TEXT,
    milestones TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    feedback_notes TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commented_by INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE,
    attachment_path VARCHAR(500)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 100000, 'Building B');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 250000, 'Building C');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SLS', 300000, 'Building D');
INSERT INTO departments (name, code, budget, location) VALUES ('Support', 'SPT', 150000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (2, 'Robert', 'Brown', 'robert.brown@corp.com', '2021-06-10', 70000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (3, 'Emily', 'Davis', 'emily.davis@corp.com', '2022-09-05', 75000, 'Marketing Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (4, 'Michael', 'Wilson', 'michael.wilson@corp.com', '2018-11-12', 80000, 'Sales Rep');

INSERT INTO projects (department_id, title, start_date, status, priority, budget_allocated, project_lead_id) 
VALUES (1, 'Infrastructure Upgrade', '2023-01-01', 'In Progress', 1, 50000, 2);
INSERT INTO projects (department_id, title, start_date, status, priority, budget_allocated, project_lead_id) 
VALUES (3, 'Summer Campaign', '2023-05-01', 'Planned', 2, 20000, 4);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, complexity_level) 
VALUES (1, 1, 'Server Migration', 'Migrate production servers to new cluster', '2023-12-01', 40, 5);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, complexity_level) 
VALUES (1, 2, 'Load Balancer Setup', 'Configure global load balancers', '2023-11-15', 20, 4);

INSERT INTO task_comments (task_id, commented_by, content) VALUES (1, 1, 'Initial migration research completed');
INSERT INTO task_comments (task_id, commented_by, content) VALUES (1, 2, 'Proceed with backup phase');
INSERT INTO task_comments (task_id, commented_by, content) VALUES (2, 1, 'Waiting for hardware approval');
INSERT INTO task_comments (task_id, commented_by, content) VALUES (2, 2, 'Approval granted, starting now');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'DevOps Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Arch');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Manager');

INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('tasks', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('tasks', 2, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('projects', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('projects', 2, 'INSERT', 'admin');