DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    managed_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 4500000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-07-19', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Edward', 'Norton', 'ed@company.com', '2018-02-10', 4);

INSERT INTO employee_profiles (emp_id, bio, skills, years_experience) VALUES (1, 'Lead Engineer', ARRAY['Java', 'SQL', 'Python'], 10);
INSERT INTO employee_profiles (emp_id, bio, skills, years_experience) VALUES (2, 'Backend Developer', ARRAY['Go', 'Rust', 'Docker'], 5);
INSERT INTO employee_profiles (emp_id, bio, skills, years_experience) VALUES (3, 'HR Manager', ARRAY['Recruitment', 'Conflict Resolution'], 8);
INSERT INTO employee_profiles (emp_id, bio, skills, years_experience) VALUES (4, 'Marketing Specialist', ARRAY['SEO', 'Analytics', 'Content'], 4);
INSERT INTO employee_profiles (emp_id, bio, skills, years_experience) VALUES (5, 'Sales Representative', ARRAY['Negotiation', 'CRM'], 6);

INSERT INTO projects (title, start_date, end_date, status, managed_by) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, start_date, end_date, status, managed_by) VALUES ('HR Portal', '2023-06-01', '2023-09-01', 'Planning', 3);
INSERT INTO projects (title, start_date, end_date, status, managed_by) VALUES ('Q3 Marketing', '2023-07-01', '2023-10-01', 'Active', 4);

INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Database Schema Design', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'API Implementation', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (2, 'UI Wireframes', 3, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (3, 'Social Media Campaign', 1, '2023-08-01');

INSERT INTO project_assignments (emp_id, project_id) VALUES (1, 1);
INSERT INTO project_assignments (emp_id, project_id) VALUES (2, 1);
INSERT INTO project_assignments (emp_id, project_id) VALUES (3, 2);
INSERT INTO project_assignments (emp_id, project_id) VALUES (4, 3);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(200);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(50) DEFAULT 'Pending';
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN final_evaluation TEXT;
ALTER TABLE employees ADD COLUMN office_seat VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);