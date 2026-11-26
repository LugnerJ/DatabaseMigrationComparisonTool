DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2),
    performance_rating INT,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_allocated_hours INT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    assigned_date DATE,
    role_description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    join_date DATE
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('John', 'Doe', 'jdoe@corp.com', 85000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 92000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Johnson', 'bjohnson@corp.com', 75000.00, 'MKT');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Brown', 'abrown@corp.com', 88000.00, 'FIN');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 65000.00, 'HR');

INSERT INTO projects (project_name, status, total_allocated_hours) VALUES ('Cloud Migration', 'In Progress', 1000);
INSERT INTO projects (project_name, status, total_allocated_hours) VALUES ('Q4 Campaign', 'Planning', 500);
INSERT INTO projects (project_name, status, total_allocated_hours) VALUES ('Internal Audit', 'Completed', 200);

INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Migrate DB', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Design Banners', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Social Media Blast', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Review Logs', 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN security_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN archive_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN policy_version VARCHAR(20);
ALTER TABLE project_members ADD COLUMN role_title VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN performance_score INT;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE task_assignments ADD COLUMN hours_spent INT;
ALTER TABLE task_assignments ADD COLUMN submission_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN feedback TEXT;
ALTER TABLE task_assignments ADD COLUMN approval_date DATE;
ALTER TABLE task_assignments ADD COLUMN work_location VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN device_id VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN license_key VARCHAR(100)