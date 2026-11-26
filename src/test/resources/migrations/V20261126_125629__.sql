DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_of_dept VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    salary INTEGER,
    performance_rating DECIMAL(3, 2),
    contract_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    project_status VARCHAR(50),
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    role_on_project VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level VARCHAR(20),
    completion_percentage INTEGER DEFAULT 0
);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_02;
INSERT INTO roles (role_name, access_level) VALUES ('Administrator', 10), ('Manager', 7), ('Developer', 5), ('Analyst', 3), ('Intern', 1);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000.00), ('Marketing', 'MKT', 250000.00), ('Human Resources', 'HR', 100000.00), ('Sales', 'SLS', 300000.00), ('Finance', 'FIN', 400000.00);
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000), ('Bob', 'Jones', 'bob@company.com', '2021-05-15', 85000), ('Charlie', 'Brown', 'charlie@company.com', '2022-03-10', 70000), ('Diana', 'Prince', 'diana@company.com', '2019-11-20', 110000), ('Edward', 'Norton', 'edward@company.com', '2023-01-05', 65000);
INSERT INTO projects (project_name, start_date, priority_score, project_status) VALUES ('Cloud Migration', '2023-06-01', 9, 'In Progress'), ('Security Audit', '2023-07-15', 10, 'Pending'), ('Mobile App Redesign', '2023-08-01', 7, 'In Progress'), ('Data Warehouse Expansion', '2023-09-01', 8, 'Planning'), ('Internal Tool Optimization', '2023-10-01', 5, 'Completed');
INSERT INTO project_tasks (project_id, task_description, deadline, priority_level) VALUES (1, 'Set up staging environment', '2023-12-01', 'High'), (1, 'Configure load balancer', '2023-12-15', 'High'), (2, 'Scan server vulnerabilities', '2023-12-20', 'Critical'), (3, 'Design UI mockups', '2024-01-10', 'Medium'), (4, 'Schema optimization', '2024-02-01', 'Medium');
UPDATE employee_details SET dept_id = 1 WHERE first_name = 'Alice';
UPDATE employee_details SET dept_id = 1 WHERE first_name = 'Bob';
UPDATE employee_details SET dept_id = 2 WHERE first_name = 'Charlie';
UPDATE employee_details SET dept_id = 4 WHERE first_name = 'Diana';
UPDATE employee_details SET dept_id = 5 WHERE first_name = 'Edward';
UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 4 WHERE project_id = 2;
UPDATE projects SET manager_id = 2 WHERE project_id = 3;
UPDATE project_tasks SET assigned_to = 2 WHERE task_id = 1;
UPDATE project_tasks SET assigned_to = 3 WHERE task_id = 3;
UPDATE project_tasks SET assigned_to = 5 WHERE task_id = 5;
INSERT INTO project_members (project_id, emp_id, role_on_project) VALUES (1, 1, 'Lead'), (1, 2, 'Engineer'), (2, 4, 'Manager'), (3, 3, 'Designer'), (5, 5, 'Intern');
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE departments SET office_location = 'Building A' WHERE dept_code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE dept_code = 'MKT';
UPDATE departments SET office_location = 'Building C' WHERE dept_code = 'HR';
UPDATE departments SET office_location = 'Building D' WHERE dept_code = 'SLS';
UPDATE departments SET office_location = 'Building E' WHERE dept_code = 'FIN';
UPDATE roles SET description = 'System Administrator with full access' WHERE role_name = 'Administrator';
UPDATE roles SET description = 'Departmental manager for team oversight' WHERE role_name = 'Manager';
UPDATE roles SET description = 'Software developer for application logic' WHERE role_name = 'Developer';
UPDATE roles SET description = 'Business analyst for data processing' WHERE role_name = 'Analyst';
UPDATE roles SET description = 'Intern under close supervision' WHERE role_name = 'Intern';
UPDATE project_tasks SET is_flagged = TRUE WHERE priority_level = 'Critical';
UPDATE project_tasks SET is_flagged = FALSE WHERE priority_level != 'Critical';
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN language_proficiency TEXT;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
UPDATE employee_details SET years_of_experience = 10 WHERE first_name = 'Alice';
UPDATE employee_details SET years_of_experience = 5 WHERE first_name = 'Bob';
UPDATE employee_details SET years_of_experience = 3 WHERE first_name = 'Charlie';
UPDATE employee_details SET years_of_experience = 15 WHERE first_name = 'Diana';
UPDATE employee_details SET years_of_experience = 1 WHERE first_name = 'Edward';
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN annual_review_cycle INTEGER;
ALTER TABLE projects ADD COLUMN security_level_required INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN emergency_contact_info VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance_verified BOOLEAN DEFAULT FALSE;
UPDATE project_members SET availability_percentage = 100 WHERE emp_id = 1;
UPDATE project_members SET availability_percentage = 80 WHERE emp_id = 2;
UPDATE project_members SET availability_percentage = 50 WHERE emp_id = 3;
UPDATE project_members SET availability_percentage = 100 WHERE emp_id = 4;
UPDATE project_members SET availability_percentage = 20 WHERE emp_id = 5;
UPDATE project_members SET is_primary_contact = TRUE WHERE emp_id = 1;
UPDATE project_members SET is_primary_contact = FALSE WHERE emp_id != 1;
UPDATE projects SET security_level_required = 3 WHERE project_name = 'Security Audit';
UPDATE projects SET security_level_required = 1 WHERE project_name != 'Security Audit';
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN corporate_entity_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(255);
UPDATE departments SET corporate_entity_type = 'Limited Liability Company';
UPDATE departments SET compliance_officer = 'Global Legal Team';
ALTER TABLE roles ADD COLUMN min_salary_range INTEGER;
ALTER TABLE roles ADD COLUMN max_salary_range INTEGER;
UPDATE roles SET min_salary_range = 90000, max_salary_range = 150000 WHERE role_name = 'Administrator';
UPDATE roles SET min_salary_range = 75000, max_salary_range = 120000 WHERE role_name = 'Manager';
UPDATE roles SET min_salary_range = 60000, max_salary_range = 100000 WHERE role_name = 'Developer';
UPDATE roles SET min_salary_range = 50000, max_salary_range = 90000 WHERE role_name = 'Analyst';
UPDATE roles SET min_salary_range = 30000, max_salary_range = 50000 WHERE role_name = 'Intern';
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN social_security_hashed VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN bank_account_reference VARCHAR(100);
UPDATE employee_details SET tax_residency_country = 'USA';
UPDATE employee_details SET birth_date = '1985-05-20' WHERE first_name = 'Alice';
UPDATE employee_details SET birth_date = '1990-08-15' WHERE first_name = 'Bob';
UPDATE employee_details SET birth_date = '1995-12-01' WHERE first_name = 'Charlie';
UPDATE employee_details SET birth_date = '1980-02-10' WHERE first_name = 'Diana';
UPDATE employee_details SET birth_date = '2000-04-30' WHERE first_name = 'Edward'