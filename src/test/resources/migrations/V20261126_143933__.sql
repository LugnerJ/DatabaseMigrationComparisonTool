DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS hr_admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(150),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    severity_level VARCHAR(20),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;

INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 500000.00, 'Building A', 'Software development and hardware engineering');
INSERT INTO departments (name, budget, location, description) VALUES ('Human Resources', 150000.00, 'Building B', 'Staff management and payroll');
INSERT INTO departments (name, budget, location, description) VALUES ('Marketing', 250000.00, 'Building C', 'Brand promotion and sales support');

INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 'Senior Engineer', 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 2, 'HR Specialist', 70000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Robert', 'Brown', 'r.brown@company.com', 1, 'Project Manager', 105000.00);

INSERT INTO projects (project_name, start_date, end_date, priority_level, status, budget_allocated, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress', 50000.00, 3);
INSERT INTO projects (project_name, start_date, end_date, priority_level, status, budget_allocated, manager_id) VALUES ('Beta', '2024-02-01', '2024-11-30', 2, 'Planning', 75000.00, 3);

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 'Developer', 40);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (3, 1, 'Lead', 20);

INSERT INTO project_logs (project_id, log_entry, severity_level, author_id) VALUES (1, 'Initial phase completed', 'INFO', 3);
INSERT INTO project_logs (project_id, log_entry, severity_level, author_id) VALUES (1, 'Server migration issues', 'WARNING', 3);

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);

ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;

INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary, office_building, parking_spot_number) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 3, 'Marketing Manager', 85000.00, 'Building C', 101);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary, office_building, parking_spot_number) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 2, 'Payroll Officer', 65000.00, 'Building B', 202);

UPDATE departments SET manager_id = 3 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 2 WHERE name = 'Human Resources';
UPDATE departments SET manager_id = 4 WHERE name = 'Marketing';

INSERT INTO project_logs (project_id, log_entry, severity_level, author_id) VALUES (2, 'New project scope defined', 'INFO', 3);
INSERT INTO project_logs (project_id, log_entry, severity_level, author_id) VALUES (2, 'Allocating resources for Beta phase', 'INFO', 3);

ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN daily_standup_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_review_required BOOLEAN DEFAULT FALSE;

UPDATE project_assignments SET is_billable = FALSE WHERE role_name = 'Lead';
UPDATE project_assignments SET override_rate = 150.00 WHERE role_name = 'Developer';

CREATE TABLE skill_sets (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE NOT NULL,
    category VARCHAR(50)
);

CREATE TABLE employee_skills (
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_id INTEGER REFERENCES skill_sets(skill_id),
    proficiency_level INTEGER
);

INSERT INTO skill_sets (skill_name, category) VALUES ('Java', 'Programming');
INSERT INTO skill_sets (skill_name, category) VALUES ('SQL', 'Database');
INSERT INTO skill_sets (skill_name, category) VALUES ('Python', 'Programming');

INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 2, 4);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (3, 2, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (3, 3, 3);

ALTER TABLE project_logs ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE project_logs ADD COLUMN requires_follow_up BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN follow_up_date DATE;

UPDATE project_logs SET requires_follow_up = TRUE, follow_up_date = CURRENT_DATE + INTERVAL '7 days' WHERE severity_level = 'WARNING';