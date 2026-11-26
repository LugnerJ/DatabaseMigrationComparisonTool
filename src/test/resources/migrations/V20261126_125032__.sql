DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE skills (
    id SERIAL PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);
CREATE TABLE employee_skills (
    employee_id INTEGER REFERENCES employees(id),
    skill_id INTEGER REFERENCES skills(id),
    proficiency_level INTEGER,
    PRIMARY KEY (employee_id, skill_id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    assigned_hours INTEGER,
    priority_level INTEGER
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO skills (skill_name, description) VALUES ('PostgreSQL', 'Database management system');
INSERT INTO skills (skill_name, description) VALUES ('Python', 'Backend programming');
INSERT INTO skills (skill_name, description) VALUES ('React', 'Frontend library');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 85000, 'Junior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 70000, 'HR Manager');
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 2, 4);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (2, 2, 3);
INSERT INTO audit_logs (table_name, action_type, changed_by, details) VALUES ('employees', 'INSERT', 'system', 'Added new employee Alice');
INSERT INTO audit_logs (table_name, action_type, changed_by, details) VALUES ('employees', 'INSERT', 'system', 'Added new employee Bob');
INSERT INTO audit_logs (table_name, action_type, changed_by, details) VALUES ('employees', 'INSERT', 'system', 'Added new employee Charlie');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, assigned_hours, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1000, 1);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, assigned_hours, priority_level) VALUES (2, 'Website Redesign', '2023-06-01', '2023-09-01', 400, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(20);
ALTER TABLE departments ADD COLUMN wifi_network VARCHAR(50);
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN documentation_url TEXT;
ALTER TABLE project_assignments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN repo_url TEXT;
ALTER TABLE project_assignments ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN tech_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE skills ADD COLUMN category VARCHAR(50);
ALTER TABLE skills ADD COLUMN certifications_required BOOLEAN DEFAULT FALSE;
ALTER TABLE skills ADD COLUMN years_experience_required INTEGER;
ALTER TABLE skills ADD COLUMN training_link TEXT;
ALTER TABLE skills ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE skills ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE skills ADD COLUMN language_focus VARCHAR(50);
ALTER TABLE skills ADD COLUMN primary_resource VARCHAR(100);
ALTER TABLE skills ADD COLUMN popularity_index INTEGER;
ALTER TABLE skills ADD COLUMN market_demand VARCHAR(20);