DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT DEFAULT 1,
    performance_rating DECIMAL(3, 2),
    office_location VARCHAR(50),
    contact_number VARCHAR(20)
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    allocation_percentage INT DEFAULT 100,
    is_primary BOOLEAN DEFAULT TRUE
);
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Alice', 'Smith', 'alice@company.com', 'HQ');
INSERT INTO employees (first_name, last_name, email, office_location) VALUES ('Bob', 'Jones', 'bob@company.com', 'Remote');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO projects (project_name, department_id, start_date) VALUES ('Alpha Migration', 1, '2023-01-01');
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_of INT;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies_info TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE departments ADD COLUMN external_site_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_extension INT;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);