DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;
ALTER TABLE projects ADD COLUMN total_estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_time_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_time_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_reference TEXT;
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (2, 'Human Resources', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (3, 'Finance', 'Building C');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (4, 'Marketing', 'Building D');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (5, 'Operations', 'Building E');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (6, 'Sales', 'Building F');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (7, 'Legal', 'Building G');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (8, 'Research', 'Building H');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (9, 'Support', 'Building I');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (10, 'IT', 'Building J');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, role_title) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Senior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, role_title) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 'Lead Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, role_title) VALUES (3, 2, 'Alice', 'Johnson', 'alice.j@corp.com', 75000, 'HR Manager');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, role_title) VALUES (4, 3, 'Bob', 'Brown', 'bob.brown@corp.com', 78000, 'Accountant');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, role_title) VALUES (5, 1, 'Charlie', 'Davis', 'charlie.d@corp.com', 65000, 'Junior Developer');