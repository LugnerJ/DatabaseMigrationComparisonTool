DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    office_location VARCHAR(50)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    head_of_department INT REFERENCES employees(employee_id),
    budget_code VARCHAR(20)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_date DATE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    manager_id INT REFERENCES employees(employee_id),
    total_budget NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(250),
    description TEXT,
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    status_code VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    hourly_rate NUMERIC(10, 2)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title, office_location) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, 'Senior Manager', 'New York');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title, office_location) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 60000.00, 'Junior Developer', 'Remote');
INSERT INTO departments (department_id, department_name, head_of_department, budget_code) VALUES (101, 'Engineering', 1, 'ENG-001');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, total_budget) VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 1, 500000.00);
INSERT INTO tasks (task_id, project_id, task_title, description, due_date, assigned_to, status_code) VALUES (9001, 5001, 'Setup Database', 'Configure PostgreSQL 16 cluster', '2023-02-01', 2, 'IN_PROGRESS');
INSERT INTO project_assignments (project_id, employee_id, role_name, hourly_rate) VALUES (5001, 1, 'Lead', 150.00);
INSERT INTO project_assignments (project_id, employee_id, role_name, hourly_rate) VALUES (5001, 2, 'Developer', 80.00);
INSERT INTO task_comments (task_id, author_id, comment_text, created_at) VALUES (9001, 2, 'Database initialized successfully.', '2023-01-15 10:00:00');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN created_by INT REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_project_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INT;
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN site_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;