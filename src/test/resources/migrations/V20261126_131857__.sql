DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20),
    priority INTEGER
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(200),
    task_details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by VARCHAR(50)
);
INSERT INTO departments (name, budget, head_of_department) VALUES ('Engineering', 5000000, 'Alice Smith');
INSERT INTO departments (name, budget, head_of_department) VALUES ('Sales', 2000000, 'Bob Jones');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000, 'Senior Developer');
INSERT INTO projects (name, description, start_date, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_details, estimated_hours) VALUES (1, 1, 'Setup VPC', 'Configure network and subnets', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_details, estimated_hours) VALUES (1, 2, 'IAM Roles', 'Define access control', 15);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_url TEXT;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
INSERT INTO departments (name, budget, head_of_department) VALUES ('HR', 1000000, 'Charlie Day');
INSERT INTO departments (name, budget, head_of_department) VALUES ('Marketing', 3000000, 'Diana Prince');
INSERT INTO departments (name, budget, head_of_department) VALUES ('Legal', 500000, 'Edward Norton');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Mike', 'Ross', 'mike.ross@corp.com', 75000, 'Account Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Rachel', 'Zane', 'rachel.zane@corp.com', 72000, 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Pam', 'Beesly', 'pam.beesly@corp.com', 50000, 'HR Assistant');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Don', 'Draper', 'don.draper@corp.com', 150000, 'Creative Director');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (5, 'Harvey', 'Specter', 'harvey.specter@corp.com', 200000, 'Legal Counsel');
INSERT INTO projects (name, description, start_date, status, priority) VALUES ('Q4 Campaign', 'Marketing blitz for new product', '2023-10-01', 'Planned', 2);
INSERT INTO projects (name, description, start_date, status, priority) VALUES ('Audit 2023', 'Annual financial audit', '2023-11-01', 'Pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_details, estimated_hours) VALUES (2, 4, 'Draft Ads', 'Creative drafting', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_details, estimated_hours) VALUES (2, 5, 'Review Contracts', 'Legal check', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_details, estimated_hours) VALUES (3, 6, 'Gather Invoices', 'Audit prep', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_details, estimated_hours) VALUES (3, 3, 'Validate Expenses', 'Compliance check', 30);
UPDATE employees SET is_active = TRUE WHERE salary > 0;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE departments SET budget = budget * 1.05;
UPDATE employees SET salary = salary * 1.10 WHERE job_title LIKE '%Senior%';
UPDATE projects SET priority = priority + 1 WHERE status = 'Planned';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE is_completed = TRUE;
UPDATE departments SET head_of_department = 'Jane Doe' WHERE name = 'Engineering';
UPDATE employees SET email = LOWER(email);
UPDATE projects SET description = UPPER(description);