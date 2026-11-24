DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id),
    established_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 65000.00);
INSERT INTO departments (department_name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000.00, 2);
INSERT INTO departments (department_name, location, budget, manager_id) VALUES ('Marketing', 'Building B', 200000.00, 1);
INSERT INTO projects (project_name, department_id, status, priority, description) VALUES ('Database Migration', 1, 'In-Progress', 1, 'Migrating core systems');
INSERT INTO projects (project_name, department_id, status, priority, description) VALUES ('Q3 Campaign', 2, 'Planned', 2, 'Marketing strategy for Q3');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 3, 'Analyst');
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Schema design', '2023-12-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 2, 'Migration script', '2023-12-15', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (2, 3, 'Market research', '2023-11-20', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 1;