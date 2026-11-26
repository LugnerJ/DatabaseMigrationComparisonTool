DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Marketing', 'Munich', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2022-01-15', 75000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2022-02-20', 68000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2023-03-10', 55000.00, TRUE);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority) VALUES (101, 'Migration Project', '2023-01-01', '2023-12-31', 1, 'in-progress', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority) VALUES (102, 'New Web Portal', '2023-06-01', '2024-06-01', 1, 'planned', 1);

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 101, 2, 'Backend Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 102, 3, 'Designer');

INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (1, 101, 'Setup DB', 'Initialize schema', 1, '2023-02-01 17:00:00', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (2, 101, 'API Integration', 'Connect microservices', 2, '2023-03-01 17:00:00', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (3, 102, 'Wireframes', 'Create mockup', 3, '2023-07-01 17:00:00', 20);

ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);