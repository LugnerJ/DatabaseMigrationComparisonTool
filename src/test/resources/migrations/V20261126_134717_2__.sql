DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    condition_score INTEGER
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-07-19', 70000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Eve', 'Davis', 'eve@company.com', 5, '2018-02-10', 95000, 'Active');

INSERT INTO projects (title, start_date, end_date, priority, budget_allocated) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 50000);
INSERT INTO projects (title, start_date, end_date, priority, budget_allocated) VALUES ('Cloud Transition', '2023-06-01', '2024-06-01', 2, 100000);
INSERT INTO projects (title, start_date, end_date, priority, budget_allocated) VALUES ('New Product Launch', '2023-09-01', '2024-01-01', 1, 200000);

INSERT INTO project_tasks (project_id, task_name, deadline, is_completed) VALUES (1, 'Schema Design', '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, deadline, is_completed) VALUES (1, 'Data Import', '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, task_name, deadline, is_completed) VALUES (2, 'Infrastructure Setup', '2023-07-01', FALSE);
INSERT INTO project_tasks (project_id, task_name, deadline, is_completed) VALUES (3, 'Marketing Campaign', '2023-10-01', FALSE);

INSERT INTO department_resources (department_id, resource_name, quantity, condition_score) VALUES (1, 'Laptops', 50, 9);
INSERT INTO department_resources (department_id, resource_name, quantity, condition_score) VALUES (1, 'Servers', 5, 8);
INSERT INTO department_resources (department_id, resource_name, quantity, condition_score) VALUES (2, 'Printers', 10, 7);
INSERT INTO department_resources (department_id, resource_name, quantity, condition_score) VALUES (3, 'Phones', 30, 9);

INSERT INTO employee_performance (employee_id, review_date, rating, feedback) VALUES (1, '2023-01-05', 5, 'Excellent performance.');
INSERT INTO employee_performance (employee_id, review_date, rating, feedback) VALUES (2, '2023-01-06', 4, 'Very good technical skills.');
INSERT INTO employee_performance (employee_id, review_date, rating, feedback) VALUES (3, '2023-02-10', 3, 'Meets expectations.');

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Support Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 3, 'Marketing Specialist');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 3, 'Sales Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE department_resources ADD COLUMN acquisition_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN is_formal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE department_resources ADD COLUMN maintenance_date DATE;
ALTER TABLE employee_performance ADD COLUMN goal_achieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_ids INTEGER[];
ALTER TABLE department_resources ADD COLUMN location_room VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN bonus_awarded NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE department_resources ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN model_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN compliance_reqs TEXT;
ALTER TABLE project_tasks ADD COLUMN label_tags TEXT;
ALTER TABLE department_resources ADD COLUMN lifecycle_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN core_competencies TEXT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN purchase_price NUMERIC(12,2);
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN carbon_footprint NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_performance ADD COLUMN peer_reviews_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN team_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5,2);
ALTER TABLE employee_performance ADD COLUMN peer_reviewer_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50)