DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name VARCHAR(255),
    budget_allocated INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(50),
    task_notes TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);

INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Human Resources', 150000.00, 'Building B', 'HR-01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Marketing', 250000.00, 'Building C', 'MKT-01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Finance', 300000.00, 'Building A', 'FIN-01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Sales', 400000.00, 'Building D', 'SAL-01');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'jdoe@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@company.com', 1, 105000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Robert', 'Brown', 'rbrown@company.com', 2, 75000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Johnson', 'ajohnson@company.com', 3, 85000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'cdavis@company.com', 4, 90000, 'Financial Analyst');

INSERT INTO projects (project_name, priority_level, client_name, budget_allocated, category) VALUES ('Database Migration', 1, 'Client X', 50000, 'IT');
INSERT INTO projects (project_name, priority_level, client_name, budget_allocated, category) VALUES ('Market Research', 2, 'Client Y', 20000, 'Marketing');
INSERT INTO projects (project_name, priority_level, client_name, budget_allocated, category) VALUES ('Payroll System', 1, 'Internal', 30000, 'Finance');

INSERT INTO tasks (project_id, assigned_to, task_name, completion_percentage, estimated_hours) VALUES (1, 1, 'Schema Design', 100, 20);
INSERT INTO tasks (project_id, assigned_to, task_name, completion_percentage, estimated_hours) VALUES (1, 2, 'Data Migration Script', 50, 40);
INSERT INTO tasks (project_id, assigned_to, task_name, completion_percentage, estimated_hours) VALUES (3, 5, 'Audit Reports', 20, 15);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Design completed and approved.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Still working on the triggers.');

INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Database Admin', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'Software Engineer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (3, 5, 'Finance Lead', TRUE);