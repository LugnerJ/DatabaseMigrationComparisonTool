DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) UNIQUE NOT NULL,
    location_city VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_limit NUMERIC(18, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    is_internal BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(18, 2)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(150),
    resource_type VARCHAR(50),
    quantity INTEGER DEFAULT 1,
    acquisition_date DATE
);
CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    evaluation_date DATE,
    technical_skill_score INTEGER,
    soft_skill_score INTEGER,
    productivity_index NUMERIC(5, 2),
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_assignment DATE
);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-03-22', 92000.00);
INSERT INTO departments (dept_name, location_city, manager_id, budget_limit) VALUES ('Engineering', 'New York', 1, 500000.00);
INSERT INTO departments (dept_name, location_city, manager_id, budget_limit) VALUES ('Marketing', 'San Francisco', 2, 300000.00);
INSERT INTO company_projects (project_name, department_id, start_date, project_status, estimated_cost) VALUES ('Cloud Migration', 1, '2023-05-01', 'Active', 150000.00);
INSERT INTO company_projects (project_name, department_id, start_date, project_status, estimated_cost) VALUES ('Brand Refresh', 2, '2023-06-15', 'Planning', 80000.00);
INSERT INTO employee_performance_metrics (employee_id, evaluation_date, technical_skill_score, soft_skill_score, productivity_index) VALUES (1, '2023-12-01', 9, 8, 4.5);
INSERT INTO employee_performance_metrics (employee_id, evaluation_date, technical_skill_score, soft_skill_score, productivity_index) VALUES (2, '2023-12-01', 7, 9, 4.2);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 2, 'Strategy Consultant', 80);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE company_projects ALTER COLUMN is_internal SET DEFAULT TRUE;
ALTER TABLE employee_performance_metrics ALTER COLUMN productivity_index SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 40;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN employee_id TO staff_id;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO family_name;
ALTER TABLE staff_directory RENAME COLUMN hire_date TO joined_date;
ALTER TABLE staff_directory RENAME COLUMN salary TO compensation;
ALTER TABLE staff_directory RENAME COLUMN active_status TO currently_employed;
ALTER TABLE staff_directory RENAME COLUMN created_at TO record_created;
ALTER TABLE staff_directory RENAME COLUMN updated_at TO record_updated;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE company_projects RENAME COLUMN project_name TO task_name;
ALTER TABLE department_resources RENAME COLUMN resource_name TO item_name;
ALTER TABLE employee_performance_metrics RENAME COLUMN technical_skill_score TO coding_proficiency;
ALTER TABLE employee_performance_metrics RENAME COLUMN soft_skill_score TO interpersonal_proficiency;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_title;
ALTER TABLE staff_directory ADD COLUMN address TEXT;
ALTER TABLE staff_directory ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN final_deadline DATE;
ALTER TABLE staff_directory ALTER COLUMN compensation TYPE NUMERIC(20, 2);
ALTER TABLE staff_directory ALTER COLUMN given_name TYPE VARCHAR(150);
ALTER TABLE staff_directory ALTER COLUMN family_name TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(200);
ALTER TABLE company_projects ALTER COLUMN task_name TYPE VARCHAR(250);
ALTER TABLE department_resources ALTER COLUMN item_name TYPE VARCHAR(200);
ALTER TABLE employee_performance_metrics ALTER COLUMN interpersonal_proficiency TYPE INTEGER;
ALTER TABLE project_assignments ALTER COLUMN job_title TYPE VARCHAR(300);
ALTER TABLE staff_directory ALTER COLUMN currently_employed SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN location_city SET DEFAULT 'Unknown';
ALTER TABLE company_projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE employee_performance_metrics ALTER COLUMN productivity_index SET DEFAULT 1.00;
ALTER TABLE project_assignments ALTER COLUMN completion_percentage SET DEFAULT 0.00;
ALTER TABLE staff_directory ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE staff_directory ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN client_representative VARCHAR(150);
ALTER TABLE employee_performance_metrics ADD COLUMN overall_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN overhead_cost NUMERIC(15, 2);
ALTER TABLE staff_directory ALTER COLUMN record_created SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_projects ALTER COLUMN estimated_cost SET DEFAULT 0.00;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE employee_performance_metrics ALTER COLUMN evaluation_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;