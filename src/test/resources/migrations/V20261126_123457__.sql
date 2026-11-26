DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS data_entry_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE skills (
    id SERIAL PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE NOT NULL,
    category VARCHAR(50)
);

CREATE TABLE employee_skills (
    employee_id INTEGER REFERENCES employees(id),
    skill_id INTEGER REFERENCES skills(id),
    proficiency_level INTEGER DEFAULT 1,
    PRIMARY KEY (employee_id, skill_id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1, 92000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@company.com', '2019-11-05', 2, 75000);

INSERT INTO projects (name, description, start_date, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2023-01-01', 5);
INSERT INTO projects (name, description, start_date, priority) VALUES ('CRM Update', 'Update customer database', '2023-02-15', 3);

INSERT INTO skills (skill_name, category) VALUES ('Java', 'Programming');
INSERT INTO skills (skill_name, category) VALUES ('PostgreSQL', 'Database');
INSERT INTO skills (skill_name, category) VALUES ('Leadership', 'Management');

INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 2, 4);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (2, 2, 5);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Sales Lead');

GRANT SELECT ON departments, employees, projects, skills, employee_skills, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_assignments, employee_skills TO data_entry_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN tag_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE skills ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE skills ADD COLUMN version_number INTEGER;
ALTER TABLE skills ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE skills ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE skills ADD COLUMN hourly_cost_factor NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);