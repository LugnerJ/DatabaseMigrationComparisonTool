DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_logged NUMERIC(5, 2),
    comments TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN date_worked DATE;
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approver_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, NULL, 'Main St', '555-0101', 'eng@corp.com', '555-0102');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, NULL, 'Second St', '555-0201', 'hr@corp.com', '555-0202');

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 85000.00, 'Full-time', 'A', TRUE, 'Jane Doe', '101A', 'TX-999');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 92000.00, 'Full-time', 'B', TRUE, 'Bob Smith', '102A', 'TX-888');

INSERT INTO projects VALUES (1, 'Apollo', '2023-01-01', '2023-12-31', 1, 50000.00, 'Acme Corp', FALSE, 'Alpha,Beta');
INSERT INTO projects VALUES (2, 'Zeus', '2023-06-01', '2024-06-01', 2, 75000.00, 'Globex', TRUE, 'Internal');

INSERT INTO project_tasks VALUES (1, 1, 101, 'Design DB', 'Draft schema', '2023-02-01', FALSE, 20, 18, 'High', NULL, 'Pending');
INSERT INTO project_tasks VALUES (2, 1, 102, 'Setup API', 'Configure endpoints', '2023-03-01', FALSE, 40, 0, 'Medium', 1, 'Waiting');

INSERT INTO project_assignments (id, task_id, emp_id, hours_logged, comments, date_worked, approved, approver_id) VALUES (1, 1, 101, 8.0, 'Initial design', '2023-01-10', TRUE, 102);
INSERT INTO project_assignments (id, task_id, emp_id, hours_logged, comments, date_worked, approved, approver_id) VALUES (2, 2, 102, 4.0, 'Setup boilerplate', '2023-02-15', FALSE, NULL);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN location_tracked VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_ip VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN device_type VARCHAR(50);