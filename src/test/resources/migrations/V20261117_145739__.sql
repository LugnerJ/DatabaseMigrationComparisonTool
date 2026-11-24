DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor SMALLINT,
    department_code VARCHAR(20) UNIQUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience SMALLINT,
    contract_status VARCHAR(50),
    access_token_hash VARCHAR(512),
    department_reference INTEGER
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    skills_list TEXT[],
    linkedin_url VARCHAR(500),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    preferred_language VARCHAR(10),
    is_remote BOOLEAN,
    last_login_date TIMESTAMP
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    status_label VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    actual_spent NUMERIC(15, 2),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    milestone_count INTEGER,
    project_code VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    category_tag VARCHAR(100),
    review_required BOOLEAN,
    task_priority VARCHAR(20)
);
ALTER TABLE departments ADD COLUMN internal_note VARCHAR(1000);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN department_secret VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, department_code) VALUES (1, 'Engineering', 101, 500000.00, 'ENG-01');
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, department_code) VALUES (2, 'Marketing', 202, 250000.00, 'MKT-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary_level, dept_id) VALUES (1001, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 5, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary_level, dept_id) VALUES (1002, 'Jane', 'Smith', 'jane.smith@example.com', '2019-06-22', 7, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority_rank, status_label, lead_emp_id, department_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1002, 1);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, task_priority) VALUES (9001, 5001, 1001, 'Setup Database Cluster', FALSE, 'High');
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, task_priority) VALUES (9002, 5001, 1002, 'API Implementation', FALSE, 'Medium');
UPDATE departments SET manager_name = 'Alice Supervisor' WHERE dept_id = 1;
UPDATE employees SET is_manager = TRUE WHERE emp_id = 1002;
UPDATE employees SET contract_status = 'Full-Time' WHERE emp_id = 1001;
UPDATE projects SET budget_allocated = 100000.00 WHERE proj_id = 5001;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 9001;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 9001;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 9002;
UPDATE employees SET security_clearance = 3 WHERE emp_id = 1001;
UPDATE employees SET security_clearance = 5 WHERE emp_id = 1002;
UPDATE departments SET is_active = TRUE WHERE dept_id = 1;
UPDATE departments SET office_floor = 4 WHERE dept_id = 1;
UPDATE departments SET office_floor = 2 WHERE dept_id = 2;
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills_list) VALUES (1, 1001, 'Backend Developer', ARRAY['SQL', 'Python']);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills_list) VALUES (2, 1002, 'System Architect', ARRAY['Java', 'Rust', 'SQL']);
UPDATE employee_profiles SET is_remote = TRUE WHERE profile_id = 1;
UPDATE employee_profiles SET is_remote = FALSE WHERE profile_id = 2;
UPDATE projects SET milestone_count = 10 WHERE proj_id = 5001;
UPDATE projects SET documentation_link = 'https://wiki.example.com/proj/cloud-migration' WHERE proj_id = 5001;
UPDATE departments SET internal_note = 'Primary Engineering hub' WHERE dept_id = 1;
UPDATE departments SET internal_note = 'Focus on growth' WHERE dept_id = 2;
UPDATE departments SET department_secret = 'Kx77B9zV2' WHERE dept_id = 1;
UPDATE departments SET department_secret = 'aB99Yx11' WHERE dept_id = 2;
UPDATE employees SET last_promotion_date = '2022-05-01' WHERE emp_id = 1001;
UPDATE employees SET last_promotion_date = '2021-11-20' WHERE emp_id = 1002;