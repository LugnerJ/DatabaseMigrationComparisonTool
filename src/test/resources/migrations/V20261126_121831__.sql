DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_user;
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_code VARCHAR(10),
    is_manager BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    job_title VARCHAR(100)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INT REFERENCES employees(emp_id),
    budget NUMERIC(15, 2),
    floor_level INT,
    building_id VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    department_id INT REFERENCES departments(dept_id),
    description TEXT,
    owner_id INT REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    hours_per_week INT,
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INT,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (dept_name, budget, floor_level, building_id) VALUES ('Engineering', 5000000.00, 3, 'B1');
INSERT INTO departments (dept_name, budget, floor_level, building_id) VALUES ('Human Resources', 1200000.00, 1, 'B2');
INSERT INTO departments (dept_name, budget, floor_level, building_id) VALUES ('Sales', 3000000.00, 2, 'B1');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_code, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'ENG', 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_code, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-05-10', 92000.00, 'ENG', 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_code, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-08-22', 65000.00, 'HR', 'Recruiter');
INSERT INTO projects (project_name, start_date, status, priority, budget_allocated, department_id) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1, 500000.00, 1);
INSERT INTO projects (project_name, start_date, status, priority, budget_allocated, department_id) VALUES ('Employee Portal', '2023-06-01', 'Planned', 2, 150000.00, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority_level, estimated_hours) VALUES (1, 'Database Schema Design', 1, '2023-12-31', 1, 40.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority_level, estimated_hours) VALUES (1, 'API Implementation', 2, '2024-01-15', 1, 80.0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority_level, estimated_hours) VALUES (2, 'Design UX Prototypes', 1, '2024-02-01', 2, 20.0);
INSERT INTO users_auth (username, password_hash) VALUES ('admin', 'hashed_pass_1');
INSERT INTO users_auth (username, password_hash) VALUES ('staff_a', 'hashed_pass_2');
INSERT INTO users_auth (username, password_hash) VALUES ('staff_b', 'hashed_pass_3');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN username SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN floor_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;