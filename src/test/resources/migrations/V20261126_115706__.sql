DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    user_performed VARCHAR(100),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'Legal', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-10', 95000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-15', 105000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (3, 'Bob', 'Johnson', 'bob.j@company.com', 2, '2019-06-20', 80000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (4, 'Alice', 'Williams', 'alice.w@company.com', 4, '2022-01-05', 75000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (5, 'Charlie', 'Brown', 'charlie.b@company.com', 3, '2018-11-12', 65000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (2, 'Q3 Campaign', '2023-07-01', '2023-09-30', 2, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (3, 'Policy Audit', '2023-05-01', '2023-06-30', 5, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (4, 'Sales Growth', '2023-02-01', '2024-02-01', 4, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (5, 'Internal Training', '2023-04-01', '2023-05-01', 3, 4);

INSERT INTO tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (1, 1, 'Setup AWS', '2023-02-01', TRUE);
INSERT INTO tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (2, 1, 'Deploy DB', '2023-03-01', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (3, 2, 'Design Banners', '2023-07-15', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (4, 3, 'Draft Contracts', '2023-05-15', TRUE);
INSERT INTO tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (5, 4, 'Call Leads', '2023-03-01', FALSE);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 1, 'Lead Dev', 160);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (2, 2, 1, 'DBA', 120);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (3, 3, 2, 'Designer', 80);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (4, 4, 4, 'Sales Rep', 200);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (5, 5, 5, 'Trainer', 40);

INSERT INTO audit_logs (log_id, action_type, table_name, user_performed, details) VALUES (1, 'INSERT', 'departments', 'admin', 'Inserted Initial Data');
INSERT INTO audit_logs (log_id, action_type, table_name, user_performed, details) VALUES (2, 'INSERT', 'employees', 'admin', 'Inserted Initial Data');
INSERT INTO audit_logs (log_id, action_type, table_name, user_performed, details) VALUES (3, 'INSERT', 'projects', 'admin', 'Inserted Initial Data');
INSERT INTO audit_logs (log_id, action_type, table_name, user_performed, details) VALUES (4, 'INSERT', 'tasks', 'admin', 'Inserted Initial Data');
INSERT INTO audit_logs (log_id, action_type, table_name, user_performed, details) VALUES (5, 'INSERT', 'project_assignments', 'admin', 'Inserted Initial Data');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);