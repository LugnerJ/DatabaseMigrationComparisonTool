DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    performance_score FLOAT,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER,
    manager_id INTEGER,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER,
    total_hours_estimated INTEGER,
    cost_center_id INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_name VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_index FLOAT,
    tags VARCHAR(100)[]
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building C', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (1, 'John', 'Doe', 'jdoe@company.com', 85000, 4.5);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', 92000, 4.8);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (2, 'Alice', 'Brown', 'abrown@company.com', 65000, 4.2);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (3, 'Bob', 'Wilson', 'bwilson@company.com', 70000, 4.0);

INSERT INTO projects (department_id, manager_id, title, status, priority_rank) VALUES (1, 1, 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (department_id, manager_id, title, status, priority_rank) VALUES (1, 2, 'Security Audit', 'PLANNED', 2);
INSERT INTO projects (department_id, manager_id, title, status, priority_rank) VALUES (3, 4, 'Global Campaign', 'ACTIVE', 3);

INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_index) VALUES (1, 1, 'Database Schema Design', 8.5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_index) VALUES (1, 2, 'API Implementation', 7.2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_index) VALUES (3, 4, 'Social Media Setup', 5.0);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_man_days INTEGER;

INSERT INTO departments (name, code, location, budget) VALUES ('Legal', 'LEG', 'Building D', 120000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Finance', 'FIN', 'Building E', 300000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building F', 400000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Research', 'RND', 'Building G', 900000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (4, 'Charlie', 'Davis', 'cdavis@company.com', 95000, 4.7);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (5, 'Diana', 'Evans', 'devans@company.com', 88000, 4.6);
INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score) VALUES (6, 'Edward', 'Frank', 'efrank@company.com', 75000, 4.3);

UPDATE projects SET status = 'COMPLETED' WHERE id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE performance_score > 4.5;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Research';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN is_confidential SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN complexity_index SET DEFAULT 1.0;

INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_index) VALUES (2, 2, 'Finalize Audit Report', 9.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_index) VALUES (2, 5, 'Review Documentation', 4.5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_index) VALUES (3, 6, 'Ad Spend Planning', 6.0);