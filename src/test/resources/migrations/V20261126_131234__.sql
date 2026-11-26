DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Boston');

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 95000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', 82000, '2019-05-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', 75000, '2021-03-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Diana', 'Evans', 'diana.evans@company.com', 88000, '2018-11-05', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Edward', 'Franklin', 'edward.franklin@company.com', 92000, '2022-02-28', 3);

INSERT INTO projects (title, description, start_date, end_date, owner_id, status) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, owner_id, status) VALUES ('Marketing Campaign', 'Global brand awareness', '2023-06-01', '2023-09-01', 3, 'Planned');
INSERT INTO projects (title, description, start_date, end_date, owner_id, status) VALUES ('Hiring Sprint', 'Filling open engineering roles', '2023-04-01', '2023-08-01', 5, 'In Progress');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Creative');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Recruiter');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 1, 'Setup VPC', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 2, 'Configure EC2', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (2, 3, 'Draft Content', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (2, 4, 'Design Banners', 3, '2023-07-15');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (3, 5, 'Post Job Ads', 1, '2023-05-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;