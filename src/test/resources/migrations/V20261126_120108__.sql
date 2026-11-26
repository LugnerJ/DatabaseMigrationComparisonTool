DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_limit DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(255),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    deadline TIMESTAMP
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    hashed_password VARCHAR(255),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments, employee_profiles, projects TO manager_role;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 5000000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (2, 'Marketing', 2500000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (3, 'Human Resources', 1000000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (4, 'Sales', 3000000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (5, 'Research', 4500000.00);
INSERT INTO employee_profiles (emp_id, dept_id, full_name, email) VALUES (101, 1, 'Alice Smith', 'alice@company.com');
INSERT INTO employee_profiles (emp_id, dept_id, full_name, email) VALUES (102, 1, 'Bob Jones', 'bob@company.com');
INSERT INTO employee_profiles (emp_id, dept_id, full_name, email) VALUES (103, 2, 'Charlie Brown', 'charlie@company.com');
INSERT INTO employee_profiles (emp_id, dept_id, full_name, email) VALUES (104, 3, 'Diana Prince', 'diana@company.com');
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (1, 'Cloud Migration', 1, 1);
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (2, 'New Campaign', 2, 2);
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (3, 'Recruitment Drive', 3, 3);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 101, 'Lead Developer');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 102, 'System Admin');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 103, 'Marketing Manager');
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Setup CI/CD', 'In Progress', 101);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Refactor Database', 'Pending', 102);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (2, 'Write Copy', 'Completed', 103);
INSERT INTO users_auth (username, hashed_password) VALUES ('admin_user', 'iAmAHighlySecure!Password!1');
INSERT INTO users_auth (username, hashed_password) VALUES ('data_analyst', 'iAmAHighlySecure!Password!1');
ALTER TABLE employee_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_owner VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
INSERT INTO employee_profiles (emp_id, dept_id, full_name, email, internal_code) VALUES (201, 4, 'Eve White', 'eve@company.com', 'SALES-001');
INSERT INTO employee_profiles (emp_id, dept_id, full_name, email, internal_code) VALUES (202, 5, 'Frank Black', 'frank@company.com', 'RES-999');
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (1, 'Optimize Queries', 'Pending', 101, 40);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (2, 'Review Analytics', 'Pending', 103, 15);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (3, 'Interview Candidates', 'Pending', 104, 20);
UPDATE employee_profiles SET salary_grade = 5 WHERE emp_id = 101;
UPDATE employee_profiles SET salary_grade = 4 WHERE emp_id = 102;
UPDATE employee_profiles SET salary_grade = 3 WHERE emp_id = 103;
UPDATE employee_profiles SET salary_grade = 5 WHERE emp_id = 104;
UPDATE projects SET compliance_flag = TRUE WHERE project_id = 1;
UPDATE projects SET compliance_flag = FALSE WHERE project_id = 2;
UPDATE projects SET compliance_flag = TRUE WHERE project_id = 3;
UPDATE departments SET regional_head = 'John Doe' WHERE dept_id = 1;
UPDATE departments SET regional_head = 'Jane Roe' WHERE dept_id = 2;
UPDATE departments SET regional_head = 'Mark Smith' WHERE dept_id = 3;
UPDATE departments SET regional_head = 'Sarah Conner' WHERE dept_id = 4;
UPDATE departments SET regional_head = 'Kyle Reese' WHERE dept_id = 5;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO analyst_user;