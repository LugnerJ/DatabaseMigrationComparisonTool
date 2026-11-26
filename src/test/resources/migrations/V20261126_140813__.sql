DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_year INTEGER,
    tax_id VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    region_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON company_metadata TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO company_metadata (company_name, founded_year, tax_id, region_code) 
VALUES ('Global Tech Solutions', 2010, 'TX-998877', 'US-WEST');

INSERT INTO departments (dept_name, location, budget) VALUES 
('Engineering', 'New York', 5000000.00),
('Marketing', 'San Francisco', 2500000.00),
('Human Resources', 'Chicago', 1000000.00),
('Finance', 'Austin', 1500000.00),
('Sales', 'Seattle', 3000000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES 
(1, 'Alice', 'Smith', 'alice.s@tech.com', '2020-01-15', 95000.00, 'Senior Engineer'),
(1, 'Bob', 'Jones', 'bob.j@tech.com', '2021-03-22', 85000.00, 'Junior Engineer'),
(2, 'Charlie', 'Brown', 'charlie.b@tech.com', '2019-11-05', 75000.00, 'Marketing Lead'),
(3, 'Diana', 'Prince', 'diana.p@tech.com', '2022-07-10', 70000.00, 'HR Manager'),
(4, 'Edward', 'Norton', 'edward.n@tech.com', '2018-05-12', 110000.00, 'Financial Analyst');

INSERT INTO projects (project_name, description, start_date, end_date, status, priority) VALUES 
('Cloud Migration', 'Migrate on-premise servers to AWS', '2023-01-01', '2023-12-31', 'In Progress', 1),
('New UI Design', 'Revamp the user interface for our portal', '2023-06-01', '2023-09-01', 'Planned', 2),
('Employee Portal', 'Build an internal HR hub', '2023-02-15', '2023-08-30', 'Completed', 3);

INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, assigned_to) VALUES 
(1, 'Database Setup', '2023-02-01 09:00:00', TRUE, 1),
(1, 'Network Configuration', '2023-03-01 17:00:00', FALSE, 2),
(2, 'Wireframe Mockups', '2023-07-01 12:00:00', FALSE, 3),
(3, 'Benefits Page', '2023-05-01 10:00:00', TRUE, 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES 
(1, 1, 'Database is fully operational.'),
(1, 2, 'Need more disk space for logs.'),
(4, 4, 'Benefits page is live and verified.');

INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES 
(1, 1, 40), (1, 2, 30), (2, 3, 20), (3, 4, 15), (2, 1, 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN note_history TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE company_metadata ADD COLUMN headquarters_address TEXT;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_project_name VARCHAR(100);