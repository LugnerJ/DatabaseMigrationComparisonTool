DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    head_of_department VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(100),
    resource_type VARCHAR(50),
    quantity INTEGER
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    reviewer_name VARCHAR(100),
    comments TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_resources TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_name, head_of_department, budget_allocation) VALUES ('Engineering', 'Alice Smith', 500000.00);
INSERT INTO departments (department_name, head_of_department, budget_allocation) VALUES ('Marketing', 'Bob Jones', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-06-01', 95000, 'Senior Developer');

INSERT INTO projects (project_code, project_name, start_date, end_date, priority_level) VALUES ('P-001', 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_code, project_name, start_date, end_date, priority_level) VALUES ('P-002', 'Data Analytics', '2023-03-01', '2024-03-01', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, is_completed) VALUES (1, 'Setup AWS environment', 1, '2023-02-15', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, is_completed) VALUES (1, 'Database migration', 2, '2023-04-01', FALSE);

INSERT INTO department_resources (department_id, resource_name, resource_type, quantity) VALUES (1, 'High-Performance Server', 'Hardware', 5);
INSERT INTO department_resources (department_id, resource_name, resource_type, quantity) VALUES (1, 'IDE Licenses', 'Software', 50);

INSERT INTO employee_performance (employee_id, review_date, rating, reviewer_name, comments) VALUES (1, '2023-01-10', 5, 'Alice Smith', 'Exceeded expectations in team collaboration.');
INSERT INTO employee_performance (employee_id, review_date, rating, reviewer_name, comments) VALUES (2, '2023-01-10', 4, 'Alice Smith', 'Strong technical leadership displayed.');

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Backend Lead');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'DevOps Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN strength_points TEXT;
ALTER TABLE department_resources ADD COLUMN maintenance_due_date DATE;