DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    status VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(employee_id),
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    technical_notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

INSERT INTO departments (name, location, budget, description) VALUES ('Engineering', 'Building A', 500000.00, 'Core software development');
INSERT INTO departments (name, location, budget, description) VALUES ('HR', 'Building B', 100000.00, 'Human resources and recruitment');
INSERT INTO departments (name, location, budget, description) VALUES ('Marketing', 'Building C', 250000.00, 'Global advertising');

INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-10', 85000.00);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2022-02-15', 92000.00);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2021-11-20', 60000.00);

INSERT INTO projects (title, description, start_date, manager_id, priority, status, budget_allocated) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 1, 1, 'IN_PROGRESS', 50000.00);
INSERT INTO projects (title, description, start_date, manager_id, priority, status, budget_allocated) VALUES ('Web Redesign', 'Refresh landing page', '2023-03-01', 2, 2, 'PLANNED', 20000.00);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, complexity_score, completion_percentage, technical_notes) VALUES (1, 'Setup VPC', 1, '2023-02-01', 5, 100, 'Completed via Terraform');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, complexity_score, completion_percentage, technical_notes) VALUES (1, 'Database Migration', 2, '2023-04-01', 8, 50, 'Slow network speed');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Project Manager', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Database Lead', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'HR Consultant', 10);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_tracking VARCHAR(50);

CREATE INDEX idx_emp_dept ON employee_profiles(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);

UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1;
UPDATE employee_profiles SET status = 'FULL_TIME' WHERE employee_id < 10;
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';

INSERT INTO departments (name, location, budget, description) VALUES ('Legal', 'Building A', 75000.00, 'Corporate legal');
INSERT INTO departments (name, location, budget, description) VALUES ('R&D', 'Building D', 300000.00, 'Innovation wing');

-- End of migration script sequence