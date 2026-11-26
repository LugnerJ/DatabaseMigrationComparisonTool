DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority SMALLINT DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_assignments TO data_analyst;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (department_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (department_name, budget) VALUES ('Operations', 450000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, 85000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Robert', 'Brown', 'rbrown@example.com', 1, 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Emily', 'Davis', 'edavis@example.com', 3, 65000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Michael', 'Wilson', 'mwilson@example.com', 4, 90000, 'Account Executive');

INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Cloud Migration', 1, 'in-progress', 5);
INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Brand Refresh', 2, 'planned', 3);
INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Employee Portal', 3, 'completed', 2);
INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Sales Automation', 4, 'in-progress', 4);
INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Logistics Optimization', 5, 'planned', 4);

INSERT INTO tasks (project_id, task_description, estimated_hours) VALUES (1, 'Refactor DB schema', 40);
INSERT INTO tasks (project_id, task_description, estimated_hours) VALUES (1, 'Set up AWS environment', 20);
INSERT INTO tasks (project_id, task_description, estimated_hours) VALUES (2, 'Design new logo', 15);
INSERT INTO tasks (project_id, task_description, estimated_hours) VALUES (4, 'Integrate CRM', 60);
INSERT INTO tasks (project_id, task_description, estimated_hours) VALUES (5, 'Review supply chain', 30);

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50) DEFAULT 'system';
ALTER TABLE projects ADD COLUMN manager_id INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Headquarters';
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100) DEFAULT NULL;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100) DEFAULT 'Unassigned';