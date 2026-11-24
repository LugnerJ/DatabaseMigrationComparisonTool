DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'HQ-01', 5000000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'HQ-02', 1000000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('HR', 'HQ-03', 500000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 92000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2019-07-10', 2, 75000);

INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Cloud Migration', '2023-01-01', 1, 'in-progress', 5);
INSERT INTO projects (project_name, start_date, department_id, status, priority) VALUES ('Brand Refresh', '2023-02-01', 2, 'planned', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, is_completed) VALUES (1, 'Refactor Auth Module', 'Rewrite login logic using OAuth2', '2023-12-31', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, is_completed) VALUES (1, 'Database Sharding', 'Implement horizontal scaling', '2024-06-01', 2, FALSE);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, is_completed) VALUES (2, 'Design new logo', 'Work with agency for branding', '2023-11-15', 3, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, middle_name) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-05-10', 3, 60000, 'Marie');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, middle_name) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-08-01', 3, 55000, 'James');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, middle_name) VALUES ('Eve', 'Wilson', 'eve.w@corp.com', '2021-11-11', 1, 105000, 'Ann');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, middle_name) VALUES ('Frank', 'Miller', 'frank.m@corp.com', '2020-12-01', 2, 80000, 'Lee');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, middle_name) VALUES ('Grace', 'Taylor', 'grace.t@corp.com', '2019-02-14', 1, 110000, 'Rose');

UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 3 WHERE project_id = 2;
UPDATE project_tasks SET priority_label = 'High', estimated_hours = 40, created_by = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'Medium', estimated_hours = 80, created_by = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_label = 'Low', estimated_hours = 20, created_by = 3 WHERE task_id = 3;

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN current_headcount INTEGER;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;

UPDATE departments SET contact_email = 'eng@corp.com', is_remote_friendly = TRUE, cost_center = 'CC-100' WHERE department_id = 1;
UPDATE departments SET contact_email = 'mkt@corp.com', is_remote_friendly = FALSE, cost_center = 'CC-200' WHERE department_id = 2;
UPDATE departments SET contact_email = 'hr@corp.com', is_remote_friendly = TRUE, cost_center = 'CC-300' WHERE department_id = 3;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    executed_by VARCHAR(50),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Created initial project set');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'UPDATE', 'admin', 'Batch updated salary info');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Initialized new office building');

REVOKE ALL ON TABLE audit_logs FROM developer_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO project_manager_user;