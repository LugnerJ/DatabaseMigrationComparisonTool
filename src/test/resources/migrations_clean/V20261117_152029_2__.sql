DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_user;

CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    department_id INTEGER
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE NOT NULL REFERENCES employees(employee_id),
    bio TEXT,
    emergency_contact VARCHAR(255),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 78000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', '2018-11-05', 95000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2022-07-01', 72000, 4);

INSERT INTO employee_profiles (employee_id, bio, office_location) VALUES (1, 'Senior Software Engineer', 'Floor 3');
INSERT INTO employee_profiles (employee_id, bio, office_location) VALUES (2, 'Lead Developer', 'Floor 3');
INSERT INTO employee_profiles (employee_id, bio, office_location) VALUES (3, 'HR Specialist', 'Floor 1');
INSERT INTO employee_profiles (employee_id, bio, office_location) VALUES (4, 'Marketing Manager', 'Floor 2');
INSERT INTO employee_profiles (employee_id, bio, office_location) VALUES (5, 'Accountant', 'Floor 4');

INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'in-progress');
INSERT INTO projects (project_name, status) VALUES ('Website Redesign', 'planned');
INSERT INTO projects (project_name, status) VALUES ('Employee Portal', 'completed');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Initial Analysis', '2023-12-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Development Phase', '2024-02-15');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Mockups', '2024-01-10');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (3, 'Beta Testing', '2023-10-20');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 1, 'Support');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_milestones ADD COLUMN description_text TEXT;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_score SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE employee_profiles ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 50;
ALTER TABLE project_milestones ALTER COLUMN description_text SET DEFAULT 'No description';
ALTER TABLE employees RENAME COLUMN hire_date TO onboard_date;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employee_profiles RENAME COLUMN bio TO professional_summary;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_responsibility;
ALTER TABLE project_milestones RENAME COLUMN title TO milestone_name;