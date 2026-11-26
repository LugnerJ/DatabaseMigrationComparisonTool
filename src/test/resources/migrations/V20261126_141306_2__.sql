DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER DEFAULT 0,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 75000, 'Junior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 60000, 'HR Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'in-progress', 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level) VALUES (5002, 'Brand Overhaul', '2023-06-01', '2023-11-30', 3, 'planned', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours) VALUES (9001, 5001, 'Setup Kubernetes Cluster', 101, '2023-03-31 17:00:00', FALSE, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours) VALUES (9002, 5001, 'Database Schema Design', 102, '2023-02-15 17:00:00', TRUE, 20);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (1, 5001, 101, 'Technical Lead', 160, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (2, 5001, 102, 'Backend Developer', 160, '2023-01-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);

UPDATE departments SET contact_email = 'eng@company.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'hr@company.com' WHERE department_id = 2;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE department_id = 3;

UPDATE projects SET description = 'Migrating local servers to AWS cloud' WHERE project_id = 5001;
UPDATE projects SET description = 'Redesigning company logo and website' WHERE project_id = 5002;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 9001;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 9002;

UPDATE employees SET phone_number = '555-0101', address = '123 Pine St' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Maple St' WHERE employee_id = 103;

INSERT INTO departments (department_id, department_name, office_location, budget, contact_email) VALUES (4, 'Sales', 'Building D', 300000.00, 'sales@company.com');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, phone_number, address) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, 85000, 'Sales Manager', '555-0999', '001 Amazon Ave');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level, description) VALUES (5003, 'Q4 Sales Growth', '2023-10-01', '2023-12-31', 4, 'planned', 4, 'Boost sales revenue in Q4');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, priority) VALUES (9003, 5003, 'Identify new leads', 104, '2023-10-15 17:00:00', FALSE, 100, 'High');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (3, 5003, 104, 'Project Lead', 200, '2023-10-01');

UPDATE departments SET budget = budget + 50000 WHERE department_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;

INSERT INTO departments (department_id, department_name, office_location, budget, contact_email) VALUES (5, 'Research', 'Building E', 1000000.00, 'research@company.com');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, phone_number, address) VALUES (105, 'Eve', 'White', 'eve@company.com', 5, 120000, 'Senior Researcher', '555-0888', '999 Science Rd');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level, description) VALUES (5004, 'AI Prototype', '2023-01-01', '2024-12-31', 5, 'in-progress', 10, 'Development of generative AI modules');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, priority) VALUES (9004, 5004, 'Define LLM parameters', 105, '2023-12-01 17:00:00', FALSE, 500, 'Critical');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (4, 5004, 105, 'Lead Researcher', 1000, '2023-01-01');

UPDATE employees SET salary = salary * 1.1 WHERE job_title LIKE '%Senior%';
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;

DELETE FROM project_tasks WHERE task_id = 9002 AND is_completed = TRUE;

INSERT INTO departments (department_id, department_name, office_location, budget, contact_email) VALUES (6, 'Operations', 'Building F', 400000.00, 'ops@company.com');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, phone_number, address) VALUES (106, 'Frank', 'Black', 'frank@company.com', 6, 70000, 'Operations Analyst', '555-0777', '111 Ops Lane');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level, description) VALUES (5005, 'Facility Upgrade', '2023-05-01', '2023-09-01', 6, 'completed', 2, 'Refurbishing common areas');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, priority) VALUES (9005, 5005, 'Paint offices', 106, '2023-08-15 17:00:00', TRUE, 80, 'Low');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (5, 5005, 106, 'Coordinator', 80, '2023-05-01');

UPDATE departments SET office_location = 'Building G' WHERE department_id = 2;
UPDATE employees SET email = 'alice.new@company.com' WHERE employee_id = 101;
UPDATE projects SET priority_level = 1 WHERE project_id = 5002;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 9001;
UPDATE project_assignments SET hours_allocated = 200 WHERE assignment_id = 1;

INSERT INTO departments (department_id, department_name, office_location, budget, contact_email) VALUES (7, 'Support', 'Building H', 150000.00, 'support@company.com');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, phone_number, address) VALUES (107, 'Grace', 'Green', 'grace@company.com', 7, 55000, 'Support Agent', '555-0666', '222 Support Way');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level, description) VALUES (5006, 'Ticket System Update', '2023-08-01', '2023-10-01', 7, 'in-progress', 4, 'Upgrading helpdesk software');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, priority) VALUES (9006, 5006, 'Test new interface', 107, '2023-09-15 17:00:00', FALSE, 30, 'Medium');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (6, 5006, 107, 'Analyst', 40, '2023-08-01');

UPDATE departments SET budget = budget - 10000 WHERE department_id = 6;
UPDATE employees SET salary = salary + 2000 WHERE department_id = 7;
UPDATE projects SET status = 'in-progress' WHERE project_id = 5003;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 9006;
UPDATE project_assignments SET role_description = 'Senior Analyst' WHERE assignment_id = 6;

INSERT INTO departments (department_id, department_name, office_location, budget, contact_email) VALUES (8, 'Finance', 'Building I', 600000.00, 'finance@company.com');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, phone_number, address) VALUES (108, 'Hank', 'Hill', 'hank@company.com', 8, 95000, 'Financial Controller', '555-0555', '333 Finance Rd');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level, description) VALUES (5007, 'Annual Audit', '2023-11-01', '2024-01-31', 8, 'planned', 5, 'External financial audit preparation');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed, estimated_hours, priority) VALUES (9007, 5007, 'Gather invoices', 108, '2023-12-15 17:00:00', FALSE, 120, 'Medium');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (7, 5007, 108, 'Lead Accountant', 150, '2023-11-01')