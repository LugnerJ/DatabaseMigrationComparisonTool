DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000.00);
INSERT INTO projects (project_name, start_date, status, dept_id, priority_level, estimated_hours) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1, 1, 1000);
INSERT INTO projects (project_name, start_date, status, dept_id, priority_level, estimated_hours) VALUES ('Market Research', '2023-02-01', 'Planning', 2, 2, 500);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Architect');
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (1, 'Setup environment', 1, FALSE, '2023-03-01', 500.00);
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (1, 'Configure networking', 2, FALSE, '2023-04-01', 1200.00);
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (2, 'Define scope', 1, TRUE, '2023-02-15', 100.00);
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (2, 'Survey analysis', 2, FALSE, '2023-05-01', 3000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.b@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob.j@example.com', 80000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 70000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Evans', 'diana.e@example.com', 82000.00);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 5, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 6, 'QA');
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (1, 'Testing phase', 3, FALSE, '2023-06-01', 2000.00);
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (2, 'Report writing', 3, FALSE, '2023-06-15', 500.00);
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (1, 'Deployment', 4, FALSE, '2023-07-01', 1000.00);
INSERT INTO project_tasks (project_id, task_description, priority, completed, due_date, estimated_cost) VALUES (2, 'Stakeholder review', 4, FALSE, '2023-07-15', 200.00);
ALTER TABLE employees ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_approved NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];