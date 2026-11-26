DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INT,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name TEXT NOT NULL,
    priority INT DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    due_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, manager_id) VALUES ('Engineering', 500000.00, 1);
INSERT INTO departments (name, budget, manager_id) VALUES ('Marketing', 250000.00, 2);
INSERT INTO departments (name, budget, manager_id) VALUES ('HR', 100000.00, 3);
INSERT INTO departments (name, budget, manager_id) VALUES ('Finance', 150000.00, 4);
INSERT INTO departments (name, budget, manager_id) VALUES ('Sales', 300000.00, 5);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Evans', 'diana@company.com', 90000, 4);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Edward', 'Wilson', 'edward@company.com', 65000, 3);

INSERT INTO projects (title, start_date, budget, status) VALUES ('Cloud Migration', '2023-01-01', 50000, 'active');
INSERT INTO projects (title, start_date, budget, status) VALUES ('Website Redesign', '2023-03-15', 20000, 'active');
INSERT INTO projects (title, start_date, budget, status) VALUES ('HR System Audit', '2023-06-01', 15000, 'completed');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Inventory Analysis', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Backup', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Frontend Wireframes', 1, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'API Integration', 2, 50);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Policy Review', 1, 15);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Auditor');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    affected_id INT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    milestone_name VARCHAR(255),
    completion_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE
);

CREATE TABLE resource_allocations (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    department_id INT REFERENCES departments(id),
    allocation_percentage INT,
    start_date DATE,
    end_date DATE
);

CREATE TABLE vendor_contacts (
    id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255),
    contract_start DATE,
    contract_end DATE
);

CREATE TABLE hardware_assets (
    id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_date DATE,
    assigned_to INT REFERENCES employees(id),
    is_functioning BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_settings (
    user_id INT,
    theme VARCHAR(20),
    notifications_enabled BOOLEAN,
    language_pref VARCHAR(10)
);