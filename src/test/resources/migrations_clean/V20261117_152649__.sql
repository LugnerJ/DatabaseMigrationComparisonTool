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
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50),
    priority_level INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INT REFERENCES employees(employee_id),
    created_on TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_start DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Engineering', 'Berlin', 101);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Marketing', 'Paris', 102);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('HR', 'London', 103);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Finance', 'New York', 104);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Operations', 'Tokyo', 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, 65000);

INSERT INTO projects (project_name, status_code, priority_level, manager_id) VALUES ('Alpha', 'IN_PROGRESS', 1, 1);
INSERT INTO projects (project_name, status_code, priority_level, manager_id) VALUES ('Beta', 'PLANNED', 2, 2);
INSERT INTO projects (project_name, status_code, priority_level, manager_id) VALUES ('Gamma', 'COMPLETED', 3, 1);

INSERT INTO tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Database migration', 1, 'OPEN');
INSERT INTO tasks (project_id, task_description, assigned_to, status) VALUES (1, 'API Design', 2, 'OPEN');
INSERT INTO tasks (project_id, task_description, assigned_to, status) VALUES (2, 'Frontend layout', 2, 'OPEN');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Fullstack Dev');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN department_head INT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate INT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN importance_rating INT;
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN weekly_hours_cap INT;
ALTER TABLE departments ADD COLUMN accounting_id INT;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);