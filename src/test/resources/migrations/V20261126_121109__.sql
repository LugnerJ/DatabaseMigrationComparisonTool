DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE department_employees (
    department_id INT REFERENCES departments(department_id),
    employee_id INT REFERENCES employees(employee_id),
    join_date DATE,
    role_title VARCHAR(100),
    PRIMARY KEY (department_id, employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_worked INT,
    assignment_date DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2023-01-01', 50000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2023-02-01', 60000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Brown', 'bob.brown@company.com', '2023-03-01', 55000.00);
INSERT INTO departments (department_id, department_name, location, budget, manager_id) VALUES (10, 'Engineering', 'New York', 1000000.00, 1);
INSERT INTO departments (department_id, department_name, location, budget, manager_id) VALUES (20, 'Sales', 'London', 500000.00, 2);
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (10, 1, '2023-01-01', 'Lead Engineer');
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (10, 3, '2023-03-01', 'Junior Developer');
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (20, 2, '2023-02-01', 'Sales Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (100, 'Cloud Migration', '2023-06-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (1, 100, 'Data Migration', 100, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (2, 100, 'Frontend Refactor', 200, 3);
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_worked, assignment_date) VALUES (1, 1, 1, 10, '2023-06-02');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_worked, assignment_date) VALUES (2, 2, 3, 20, '2023-06-05');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects RENAME COLUMN priority TO priority_score;
ALTER TABLE project_assignments RENAME COLUMN hours_worked TO time_logged;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (4, 'Alice', 'White', 'alice.white@company.com', '2023-04-01', 70000.00, '1234567890', '123 Maple St');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (5, 'Charlie', 'Black', 'charlie.black@company.com', '2023-05-01', 75000.00, '0987654321', '456 Oak Ave');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_score, status, description, client_name) VALUES (101, 'Mobile App', '2023-07-01', '2024-01-01', 2, 'Planned', 'Building native apps', 'Tech Corp');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, priority_level) VALUES (3, 101, 'UI Design', 50, 2, 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, priority_level) VALUES (4, 101, 'API Auth', 80, 1, 'Medium');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, time_logged, assignment_date) VALUES (3, 3, 2, 5, '2023-07-02');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, time_logged, assignment_date) VALUES (4, 4, 1, 15, '2023-07-03');
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
UPDATE employees SET department_id = 10 WHERE employee_id IN (1, 3);
UPDATE employees SET department_id = 20 WHERE employee_id = 2;
INSERT INTO departments (department_id, department_name, location, budget, manager_id, department_code, internal_email) VALUES (30, 'Human Resources', 'Chicago', 200000.00, NULL, 'HR', 'hr@company.com');
UPDATE employees SET department_id = 30 WHERE employee_id = 4;
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (30, 4, '2023-04-01', 'HR Manager');
UPDATE projects SET budget_allocation = 200000.00 WHERE project_id = 100;
UPDATE projects SET budget_allocation = 150000.00 WHERE project_id = 101;
UPDATE project_tasks SET deadline = '2023-12-31' WHERE project_id = 100;
UPDATE project_tasks SET deadline = '2024-01-01' WHERE project_id = 101;
ALTER TABLE employees ADD COLUMN job_grade INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
UPDATE employees SET job_grade = 5 WHERE salary > 60000;
UPDATE employees SET job_grade = 3 WHERE salary <= 60000;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 100;
UPDATE projects SET category = 'Software' WHERE project_id = 101;
UPDATE project_tasks SET complexity_score = 3 WHERE estimated_hours > 100;
UPDATE project_tasks SET complexity_score = 1 WHERE estimated_hours <= 100;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_grade) VALUES (6, 'David', 'Green', 'david.green@company.com', '2023-06-01', 45000.00, 1);
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (20, 6, '2023-06-01', 'Sales Assistant');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, priority_level, deadline, complexity_score) VALUES (5, 100, 'Security Audit', 40, 3, 'High', '2023-11-01', 2);
INSERT INTO project_assignments (assignment_id, task_id, employee_id, time_logged, assignment_date, note) VALUES (5, 5, 3, 12, '2023-08-01', 'Initial review completed');
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
UPDATE projects SET owner_id = 1 WHERE project_id = 100;
UPDATE projects SET owner_id = 2 WHERE project_id = 101;
UPDATE departments SET parent_department_id = 10 WHERE department_id = 10;
UPDATE departments SET parent_department_id = 10 WHERE department_id = 30;
UPDATE project_tasks SET milestone_date = '2023-09-30' WHERE task_id = 1;
UPDATE project_tasks SET milestone_date = '2023-10-31' WHERE task_id = 3;
UPDATE project_assignments SET is_verified = TRUE WHERE assignment_id IN (1, 2, 3);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN rating INT;
UPDATE departments SET established_date = '2020-01-01' WHERE department_id = 10;
UPDATE departments SET established_date = '2020-06-01' WHERE department_id = 20;
UPDATE projects SET region = 'North America' WHERE project_id = 100;
UPDATE projects SET region = 'EMEA' WHERE project_id = 101;
UPDATE project_assignments SET rating = 5 WHERE assignment_id = 1;
UPDATE project_assignments SET rating = 4 WHERE assignment_id = 2;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_grade, emergency_contact) VALUES (7, 'Eve', 'Blue', 'eve.blue@company.com', '2023-07-01', 65000.00, 4, '911');
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (10, 7, '2023-07-01', 'Senior Developer');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, priority_level, deadline, complexity_score, sub_task_count) VALUES (6, 100, 'Database Refactor', 150, 7, 'Critical', '2023-12-15', 5, 2);
INSERT INTO project_assignments (assignment_id, task_id, employee_id, time_logged, assignment_date, note, is_verified, rating) VALUES (6, 6, 7, 50, '2023-08-10', 'Performance tuning', FALSE, 5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN billable_hours INT;
UPDATE employees SET preferred_language = 'English';
UPDATE departments SET head_count_limit = 50 WHERE department_id = 10;
UPDATE departments SET head_count_limit = 30 WHERE department_id = 20;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 100;
UPDATE projects SET risk_level = 'Medium' WHERE project_id = 101;
UPDATE project_assignments SET billable_hours = time_logged;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_grade, preferred_language) VALUES (8, 'Frank', 'Orange', 'frank.orange@company.com', '2023-08-01', 52000.00, 2, 'Spanish');
INSERT INTO department_employees (department_id, employee_id, join_date, role_title) VALUES (20, 8, '2023-08-01', 'Account Executive');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to, priority_level, deadline, complexity_score, sub_task_count, dependencies) VALUES (7, 101, 'QA Testing', 60, 6, 'Medium', '2023-12-01', 3, 1, '3,4');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, time_logged, assignment_date, note, is_verified, rating, billable_hours) VALUES (7, 7, 6, 10, '2023-08-15', 'Initial smoke test', FALSE, 4, 10)