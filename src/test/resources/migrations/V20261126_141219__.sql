DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;
GRANT SELECT ON TABLE task_comments TO data_analyst;
GRANT SELECT ON TABLE project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (department_id, department_name, location) VALUES (1, 'IT', 'New York');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'HR', 'Chicago');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 2);
INSERT INTO projects (project_id, project_name, status) VALUES (500, 'Cloud Migration', 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (9001, 500, 'Configure Network');
INSERT INTO task_comments (comment_id, task_id, employee_id, comment_text) VALUES (1, 9001, 101, 'Starting phase one');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 500, 101, 'Lead Engineer');