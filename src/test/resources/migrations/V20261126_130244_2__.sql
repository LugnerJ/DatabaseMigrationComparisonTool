DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    country_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_id INT,
    budget NUMERIC(15, 2),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT,
    hire_date DATE,
    salary INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT,
    emp_id INT,
    role VARCHAR(50),
    joined_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT,
    title VARCHAR(255),
    status VARCHAR(50),
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;
INSERT INTO locations (name, country_code) VALUES ('Headquarters', 'US'), ('European Branch', 'DE'), ('Asian Office', 'JP'), ('South American Hub', 'BR'), ('African Center', 'NG');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 5000000), ('Marketing', 1, 2000000), ('Sales', 2, 1500000), ('HR', 3, 800000), ('Support', 4, 1200000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john@example.com', 1, '2020-01-10', 90000), ('Jane', 'Smith', 'jane@example.com', 2, '2021-02-15', 85000), ('Mike', 'Brown', 'mike@example.com', 1, '2019-05-20', 95000), ('Emily', 'Davis', 'emily@example.com', 3, '2022-03-01', 70000), ('Chris', 'Wilson', 'chris@example.com', 4, '2023-01-10', 65000);
INSERT INTO projects (title, description, start_date, end_date, budget) VALUES ('Cloud Migration', 'Migrate to AWS', '2023-01-01', '2023-12-31', 1000000), ('New Brand Design', 'Rebranding the company', '2023-06-01', '2024-06-01', 500000), ('Database Optimization', 'Speed up core DB', '2023-09-01', '2023-12-01', 300000), ('Employee Portal', 'New HR interface', '2023-10-01', '2024-02-01', 200000), ('Market Analysis', 'Q4 Strategy', '2023-11-01', '2023-12-15', 150000);
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 1, 'Lead', '2023-01-05'), (1, 3, 'Developer', '2023-01-05'), (2, 2, 'Designer', '2023-06-05'), (3, 3, 'DBA', '2023-09-05'), (4, 5, 'Admin', '2023-10-05');
INSERT INTO project_tasks (project_id, title, status, priority, due_date, assigned_to) VALUES (1, 'Setup VPC', 'Done', 1, '2023-02-01 17:00:00', 1), (1, 'Migrate DB', 'In Progress', 1, '2023-03-01 17:00:00', 3), (2, 'Logo Design', 'Done', 2, '2023-07-01 17:00:00', 2), (3, 'Index optimization', 'Pending', 3, '2023-10-01 17:00:00', 3), (4, 'Form validation', 'Pending', 2, '2023-11-01 17:00:00', 5);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_id INT;
ALTER TABLE locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE locations ADD COLUMN state_province VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE locations ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE departments RENAME COLUMN dept_name TO section_name;
ALTER TABLE project_tasks RENAME COLUMN status TO progress_state;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE locations RENAME COLUMN name TO site_name;
ALTER TABLE project_members RENAME COLUMN role TO job_function;
ALTER TABLE project_members RENAME COLUMN joined_date TO entry_date;
ALTER TABLE locations ALTER COLUMN site_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN section_name SET NOT NULL;
ALTER TABLE staff_directory ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN job_function SET NOT NULL;
ALTER TABLE staff_directory ADD COLUMN last_login TIMESTAMP;
ALTER TABLE staff_directory ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_directory ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_days_used INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN performance_rating INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN assigned_manager INT;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT TRUE;
ALTER TABLE locations ADD COLUMN climate_zone VARCHAR(50);
ALTER TABLE locations ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE locations ADD COLUMN nearest_airport VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN nationality VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN gender CHAR(1);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN comment_log TEXT;
ALTER TABLE project_tasks ADD COLUMN revision_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN working_hours_per_week INT DEFAULT 40;
ALTER TABLE project_members ADD COLUMN clearance_level INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE departments ADD COLUMN has_cafeteria BOOLEAN DEFAULT FALSE;
ALTER TABLE locations ADD COLUMN population_count INT;
ALTER TABLE locations ADD COLUMN latitude NUMERIC(10, 6);
ALTER TABLE locations ADD COLUMN longitude NUMERIC(10, 6);
ALTER TABLE staff_directory ADD COLUMN education_level VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN language_skills VARCHAR(200);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN next_review_date DATE;
ALTER TABLE project_members ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_manager_id INT;
ALTER TABLE locations ADD COLUMN region_code VARCHAR(20);
ALTER TABLE locations ADD COLUMN altitude INT;
ALTER TABLE locations ADD COLUMN has_public_transport BOOLEAN DEFAULT TRUE;