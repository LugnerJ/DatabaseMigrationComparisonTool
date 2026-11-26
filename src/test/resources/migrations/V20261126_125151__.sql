DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS employee_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20)
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_of_experience INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INT REFERENCES departments(department_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (department_id, department_name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'Design', 'San Francisco');
INSERT INTO employees (employee_id, first_name, last_name, email, status) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, status) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 'Active');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (1, 1, 'Senior Engineer', ARRAY['Java', 'SQL', 'Python'], 10);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (2, 2, 'Lead Designer', ARRAY['Figma', 'CSS', 'HTML'], 8);
INSERT INTO projects (project_id, project_name, department_id, budget, start_date) VALUES (1, 'Database Migration', 1, 50000.00, '2023-01-01');
INSERT INTO projects (project_id, project_name, department_id, budget, start_date) VALUES (2, 'UI Overhaul', 2, 30000.00, '2023-02-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (2, 2, 2, 'Lead');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1, 1, 'Normalize tables', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (2, 1, 'Define indexes', 2, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (3, 2, 'Mockups', 1, 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_band INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN project_lead INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN department_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN created_at DATE;
ALTER TABLE departments ADD COLUMN updated_at DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocked_by INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN attachments_enabled BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN certification_list TEXT[];
ALTER TABLE employee_profiles ADD COLUMN language_proficiency TEXT;
ALTER TABLE employee_profiles ADD COLUMN hobby_list TEXT[];
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(100)