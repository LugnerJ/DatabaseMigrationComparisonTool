DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO staff_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) 
VALUES (1, 'Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) 
VALUES (2, 'Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) 
VALUES (3, 'Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) 
VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 80000.00, 'Junior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) 
VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, 'HR Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id, status) 
VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 1, 'in-progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id, status) 
VALUES (2, 'Office Renovation', '2023-06-01', '2023-09-01', 3, 2, 'planned');

INSERT INTO tasks (task_id, project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, is_completed) 
VALUES (1, 1, 101, 'Setup PostgreSQL', 'Configure cluster settings', '2023-02-01', 20, 15, TRUE);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, is_completed) 
VALUES (2, 1, 102, 'Create Migration Scripts', 'Write base DDL', '2023-02-15', 40, 35, FALSE);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, is_completed) 
VALUES (3, 2, 103, 'Order Furniture', 'Coordinate with vendors', '2023-06-15', 10, 0, FALSE);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) 
VALUES (1, 1, 101, 'Initial configuration done successfully.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) 
VALUES (2, 2, 102, 'Still working on complex constraints.');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) 
VALUES (1, 1, 101, 'Technical Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) 
VALUES (2, 1, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) 
VALUES (3, 2, 103, 'Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_accessed_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN deleted_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mention_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN physical_address_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE task_comments ADD COLUMN display_order_index INTEGER;