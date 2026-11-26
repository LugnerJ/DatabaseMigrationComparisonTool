DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_head_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address VARCHAR(500),
    phone_number VARCHAR(50),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    social_security_number_masked VARCHAR(20),
    skills TEXT[]
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    complexity_score INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
INSERT INTO departments (name, location, budget, established_date) VALUES ('Engineering', 'New York', 5000000, '2010-01-01');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Marketing', 'San Francisco', 2000000, '2012-05-15');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Human Resources', 'Chicago', 1000000, '2008-11-20');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Sales', 'Austin', 3000000, '2015-03-10');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Product', 'Seattle', 4000000, '2014-07-22');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 90000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-02-15', 95000, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', '2019-06-10', 85000, 2, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Emily', 'Davis', 'emily.davis@corp.com', '2022-09-01', 75000, 3, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Michael', 'Wilson', 'michael.wilson@corp.com', '2023-01-15', 80000, 4, 'Sales Associate');
INSERT INTO projects (project_name, start_date, budget, status, priority_level, project_code) VALUES ('Alpha', '2023-01-01', 100000, 'In Progress', 1, 'PRJ-001');
INSERT INTO projects (project_name, start_date, budget, status, priority_level, project_code) VALUES ('Beta', '2023-02-01', 150000, 'Planning', 2, 'PRJ-002');
INSERT INTO projects (project_name, start_date, budget, status, priority_level, project_code) VALUES ('Gamma', '2023-03-01', 200000, 'Completed', 3, 'PRJ-003');
INSERT INTO projects (project_name, start_date, budget, status, priority_level, project_code) VALUES ('Delta', '2023-04-01', 50000, 'In Progress', 1, 'PRJ-004');
INSERT INTO projects (project_name, start_date, budget, status, priority_level, project_code) VALUES ('Epsilon', '2023-05-01', 300000, 'Suspended', 4, 'PRJ-005');
INSERT INTO project_tasks (project_id, task_name, description, due_date, completed, complexity_score) VALUES (1, 'Design DB', 'Design relational schema', '2023-02-01', TRUE, 5);
INSERT INTO project_tasks (project_id, task_name, description, due_date, completed, complexity_score) VALUES (1, 'Implement API', 'Build REST endpoints', '2023-03-01', FALSE, 8);
INSERT INTO project_tasks (project_id, task_name, description, due_date, completed, complexity_score) VALUES (2, 'Market Research', 'Gather user feedback', '2023-03-15', FALSE, 3);
INSERT INTO project_tasks (project_id, task_name, description, due_date, completed, complexity_score) VALUES (3, 'Finalize Report', 'Submit project summary', '2023-04-01', TRUE, 2);
INSERT INTO project_tasks (project_id, task_name, description, due_date, completed, complexity_score) VALUES (4, 'Code Review', 'Peer review task', '2023-05-01', FALSE, 4);