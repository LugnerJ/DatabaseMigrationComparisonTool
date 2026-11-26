DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    head_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget_allocation NUMERIC(15, 2),
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_spent NUMERIC(8, 2),
    remarks TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 82000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@corp.com', '2021-06-10', 68000);

INSERT INTO departments (dept_id, dept_name, location, budget, head_id) VALUES (10, 'Engineering', 'New York', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, head_id) VALUES (20, 'Marketing', 'London', 300000.00, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocation, status, dept_id) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 150000.00, 'In Progress', 10);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocation, status, dept_id) VALUES (101, 'Brand Refresh', '2023-02-01', '2023-08-01', 50000.00, 'Planning', 20);

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline, description) VALUES (500, 100, 'Database Setup', 1, 1, '2023-03-01', 'Initial setup of cloud DB');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline, description) VALUES (501, 100, 'API Integration', 2, 3, '2023-04-01', 'Rest API development');

INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_spent, remarks) VALUES (1000, 500, 1, 40.5, 'Completed on time');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_spent, remarks) VALUES (1001, 501, 3, 25.0, 'Pending review');

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN remarks SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_assignments ALTER COLUMN hours_spent TYPE NUMERIC(10, 2);
ALTER TABLE projects ALTER COLUMN budget_allocation TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN hours_spent SET DEFAULT 0.0;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 10;
ALTER TABLE project_assignments ALTER COLUMN completion_date SET DEFAULT NULL;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_phone;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_rank;
ALTER TABLE departments RENAME COLUMN internal_code TO department_code;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO man_hours_needed;
ALTER TABLE project_assignments RENAME COLUMN completion_date TO finished_at;
ALTER TABLE employees ALTER COLUMN contact_phone TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN urgency_rank TYPE VARCHAR(20);
ALTER TABLE departments ALTER COLUMN department_code TYPE VARCHAR(20);
ALTER TABLE project_tasks ALTER COLUMN man_hours_needed TYPE NUMERIC(6, 1);
ALTER TABLE project_assignments ALTER COLUMN finished_at TYPE TIMESTAMP;
ALTER TABLE employees ALTER COLUMN contact_phone SET DEFAULT 'UNKNOWN';
ALTER TABLE projects ALTER COLUMN urgency_rank SET DEFAULT 'LOW';
ALTER TABLE departments ALTER COLUMN department_code SET DEFAULT 'GEN';
ALTER TABLE project_tasks ALTER COLUMN man_hours_needed SET DEFAULT 1.0;
ALTER TABLE project_assignments ALTER COLUMN finished_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE project_members ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN hours_spent SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN member_id SET NOT NULL;
ALTER TABLE employees DROP COLUMN contact_phone;
ALTER TABLE projects DROP COLUMN urgency_rank;
ALTER TABLE departments DROP COLUMN department_code;
ALTER TABLE project_tasks DROP COLUMN man_hours_needed;
ALTER TABLE project_assignments DROP COLUMN finished_at;
ALTER TABLE employees ADD COLUMN contact_phone VARCHAR(30) DEFAULT '000-000-0000';
ALTER TABLE projects ADD COLUMN urgency_rank VARCHAR(20) DEFAULT 'LOW';
ALTER TABLE departments ADD COLUMN department_code VARCHAR(20) DEFAULT 'GEN';
ALTER TABLE project_tasks ADD COLUMN man_hours_needed NUMERIC(6, 1) DEFAULT 1.0;
ALTER TABLE project_assignments ADD COLUMN finished_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN contact_phone TYPE VARCHAR(50);
ALTER TABLE projects ALTER COLUMN urgency_rank TYPE VARCHAR(50);
ALTER TABLE departments ALTER COLUMN department_code TYPE VARCHAR(50);
ALTER TABLE project_tasks ALTER COLUMN man_hours_needed TYPE NUMERIC(8, 2);
ALTER TABLE project_assignments ALTER COLUMN finished_at TYPE TIMESTAMP;
ALTER TABLE employees ALTER COLUMN contact_phone SET DEFAULT 'NONE';
ALTER TABLE projects ALTER COLUMN urgency_rank SET DEFAULT 'MEDIUM';
ALTER TABLE departments ALTER COLUMN department_code SET DEFAULT 'DEPT_001';
ALTER TABLE project_tasks ALTER COLUMN man_hours_needed SET DEFAULT 5.0;
ALTER TABLE project_assignments ALTER COLUMN finished_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN contact_phone SET NOT NULL;
ALTER TABLE projects ALTER COLUMN urgency_rank SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_code SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN man_hours_needed SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN finished_at SET NOT NULL