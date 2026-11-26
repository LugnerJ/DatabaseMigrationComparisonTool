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
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

INSERT INTO departments (department_name, location) VALUES ('Engineering', 'New York');
INSERT INTO departments (department_name, location) VALUES ('Marketing', 'San Francisco');
INSERT INTO departments (department_name, location) VALUES ('Sales', 'Chicago');
INSERT INTO departments (department_name, location) VALUES ('HR', 'Austin');
INSERT INTO departments (department_name, location) VALUES ('Finance', 'Boston');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.johnson@corp.com', 78000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 88000);

INSERT INTO projects (project_name, budget, department_id) VALUES ('Apollo', 500000, 1);
INSERT INTO projects (project_name, budget, department_id) VALUES ('Zeus', 750000, 1);
INSERT INTO projects (project_name, budget, department_id) VALUES ('Mercury', 300000, 2);

INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Design DB Schema', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Develop API', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (2, 'Infrastructure Setup', 2, 'Pending');

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN work_hours_start TIME;
ALTER TABLE departments ADD COLUMN work_hours_end TIME;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;