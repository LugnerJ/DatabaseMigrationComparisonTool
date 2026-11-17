DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON project_assignments TO report_user;

GRANT SELECT, INSERT, UPDATE ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'London', 200000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Berlin', 350000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Finance', 'Tokyo', 450000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Sales', 'Paris', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-03-22', 1, 88000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 2, 70000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Diana', 'Prince', 'diana@company.com', '2018-11-05', 3, 85000, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, role) VALUES ('Eve', 'Adams', 'eve@company.com', '2022-02-28', 4, 92000, 'Accountant');

INSERT INTO projects (project_name, start_date, end_date, status, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 'Migrating core services to cloud');
INSERT INTO projects (project_name, start_date, end_date, status, priority, description) VALUES ('Mobile App Launch', '2023-05-01', '2023-10-01', 'Planning', 2, 'Developing the new mobile application');
INSERT INTO projects (project_name, start_date, end_date, status, priority, description) VALUES ('Security Audit', '2023-08-01', '2023-09-01', 'Not Started', 1, 'Third party security assessment');

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, actual_hours, is_completed) VALUES (1, 'Setup VPC', 1, '2023-02-15', 40, 35, TRUE);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, actual_hours, is_completed) VALUES (1, 'Deploy Databases', 2, '2023-03-10', 80, 0, FALSE);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, actual_hours, is_completed) VALUES (2, 'Design UI', 1, '2023-06-01', 60, 20, FALSE);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'VPC configuration completed successfully.', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Validated networking latency.', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Need more instances for testing.', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Lead Dev');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automated BOOLEAN DEFAULT FALSE;