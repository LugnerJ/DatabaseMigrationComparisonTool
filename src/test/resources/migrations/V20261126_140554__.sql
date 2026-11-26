DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, '2019-07-10', 70000.00);

INSERT INTO projects (title, description, start_date, status, manager_id) VALUES ('Infrastructure Migration', 'Moving servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, status, manager_id) VALUES ('HR Portal Redesign', 'Updating internal tools', '2023-05-01', 'Planning', 3);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Coordinator');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Setup VPC', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Database Migration', 2, '2023-03-01', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (2, 'Design UI Mockups', 3, '2023-06-01', 2);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Audit Security', 1, '2023-04-01', 3);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (2, 'Review HR Guidelines', 3, '2023-06-15', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Optimize Queries', 2, '2023-05-01', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (2, 'Submit Budget Report', 3, '2023-07-01', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Cleanup Old Logs', 1, '2023-05-15', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contribution_percentage INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);