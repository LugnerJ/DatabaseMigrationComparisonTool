DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_code VARCHAR(50),
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 3,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline_date DATE
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN base_salary NUMERIC(15, 2);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN submission_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_path TEXT;

INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO departments (dept_name, floor_number) VALUES ('Engineering', 5);
INSERT INTO departments (dept_name, floor_number) VALUES ('Marketing', 2);
INSERT INTO projects (project_name, start_date, status) VALUES ('Database Migration', '2024-01-01', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Deployment', '2024-02-01', 'planned');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Data Validation', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Infrastructure Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'CI/CD Pipeline', 2);