DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    comments TEXT
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO developer_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'IT', 'Building D', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-06-10', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@corp.com', '2018-11-05', 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2022-02-28', 4);

INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (1, 'Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (2, 'Ad Campaign', '2023-02-01', 2);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (3, 'Recruitment Drive', '2023-03-01', 3);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (4, 'Sales Optimization', '2023-04-01', 4);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (5, 'Network Upgrade', '2023-05-01', 5);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1, 1, 'Analyze Infrastructure', 101, '2023-01-15');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (2, 1, 'Setup DB Cluster', 102, '2023-01-30');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (3, 2, 'Design Banners', 103, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (4, 3, 'Post Listings', 104, '2023-03-15');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (5, 4, 'Generate Leads', 105, '2023-04-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50) DEFAULT 'General';