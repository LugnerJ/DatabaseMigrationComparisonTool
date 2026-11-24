DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 105000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.j@example.com', 2, '2019-11-10', 80000);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Moving infrastructure to cloud', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Rebranding', 'Global marketing overhaul', '2023-06-01', '2024-06-01', 3, 'Planning');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, is_completed) VALUES (1, 'Setup VPC', 1, 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, is_completed) VALUES (1, 'Data Migration', 2, 2, '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, is_completed) VALUES (2, 'Design Logo', 1, 3, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(50);