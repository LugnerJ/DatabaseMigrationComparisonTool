DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, employees TO junior_dev;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 75000);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, lead_emp_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline) VALUES (5001, 1, 'Setup Database Cluster', 1, 102, '2023-06-01 17:00:00+00');
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-05-20', 65000, 5);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, lead_emp_id, status, priority_level) VALUES (2, 'Brand Campaign', '2023-09-01', '2024-03-01', 103, 'Planned', 'High');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline) VALUES (5002, 2, 'Design Logo', 2, 103, '2023-10-01 12:00:00+00');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE proj_id = 1;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Support', 'Building D', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (104, 'David', 'Wilson', 'david@company.com', 4, '2023-01-01', 55000, 4);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, lead_emp_id, status, priority_level) VALUES (3, 'Helpdesk Redesign', '2023-11-01', '2024-05-01', 104, 'Planned', 'Medium');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline) VALUES (5003, 3, 'Ticket System Update', 3, 104, '2024-01-01 09:00:00+00');
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 5002;
UPDATE project_tasks SET estimated_hours = 100 WHERE task_id = 5003;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Legal', 'Building E', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 5, '2021-08-12', 95000, 5);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, lead_emp_id, status, priority_level) VALUES (4, 'Compliance Audit', '2024-01-01', '2024-06-01', 105, 'Planned', 'Urgent');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (5004, 4, 'Audit Documentation', 1, 105, '2024-02-01 10:00:00+00', 200);
UPDATE employees SET performance_rating = 4 WHERE emp_id = 101;
UPDATE employees SET performance_rating = 3 WHERE emp_id = 102;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 104;
UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'marketing@company.com' WHERE dept_id = 3;
UPDATE departments SET contact_email = 'support@company.com' WHERE dept_id = 4;
UPDATE departments SET contact_email = 'legal@company.com' WHERE dept_id = 5;
ALTER TABLE projects ADD COLUMN category TEXT;
UPDATE projects SET category = 'IT' WHERE proj_id = 1;
UPDATE projects SET category = 'Marketing' WHERE proj_id = 2;
UPDATE projects SET category = 'Operations' WHERE proj_id = 3;
UPDATE projects SET category = 'Compliance' WHERE proj_id = 4;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (106, 'Frank', 'Miller', 'frank@company.com', 1, '2023-06-01', 70000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (107, 'Grace', 'Lee', 'grace@company.com', 2, '2023-07-01', 60000, 4);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (5005, 1, 'Code Review', 2, 106, '2023-07-15 12:00:00+00', 10);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (5006, 2, 'Market Research', 3, 107, '2023-09-15 15:00:00+00', 30);
UPDATE departments SET budget_allocation = budget_allocation * 1.1 WHERE dept_id = 1;
UPDATE departments SET budget_allocation = budget_allocation * 1.1 WHERE dept_id = 3;
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (108, 'Hank', 'Hill', 'hank@company.com', 4, '2023-08-01', 50000, 3);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (5007, 3, 'User Testing', 2, 108, '2024-03-01 10:00:00+00', 50);
UPDATE projects SET status = 'Active' WHERE proj_id = 2;
UPDATE projects SET status = 'Active' WHERE proj_id = 3;
UPDATE projects SET status = 'Active' WHERE proj_id = 4;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE is_active = TRUE;
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_rating) VALUES (109, 'Ivy', 'Green', 'ivy@company.com', 5, '2023-09-01', 88000, 5);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (5008, 4, 'Risk Assessment', 2, 109, '2024-04-01 09:00:00+00', 60);
UPDATE departments SET budget_allocation = 600000.00 WHERE dept_id = 1;
UPDATE departments SET budget_allocation = 120000.00 WHERE dept_id = 2;
UPDATE departments SET budget_allocation = 250000.00 WHERE dept_id = 3;
UPDATE departments SET budget_allocation = 180000.00 WHERE dept_id = 4;
UPDATE departments SET budget_allocation = 350000.00 WHERE dept_id = 5;
UPDATE employees SET email = 'alice.s@company.com' WHERE emp_id = 101;
UPDATE employees SET email = 'bob.j@company.com' WHERE emp_id = 102;
UPDATE employees SET email = 'charlie.b@company.com' WHERE emp_id = 103;
UPDATE employees SET email = 'david.w@company.com' WHERE emp_id = 104;
UPDATE employees SET email = 'eve.d@company.com' WHERE emp_id = 105;
UPDATE employees SET email = 'frank.m@company.com' WHERE emp_id = 106;
UPDATE employees SET email = 'grace.l@company.com' WHERE emp_id = 107;
UPDATE employees SET email = 'hank.h@company.com' WHERE emp_id = 108;
UPDATE employees SET email = 'ivy.g@company.com' WHERE emp_id = 109;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
UPDATE projects SET progress_pct = 100 WHERE proj_id = 1;
UPDATE projects SET progress_pct = 25 WHERE proj_id = 2;
UPDATE projects SET progress_pct = 15 WHERE proj_id = 3;
UPDATE projects SET progress_pct = 10 WHERE proj_id = 4;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
UPDATE employees SET job_title = 'Senior Engineer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Junior Engineer' WHERE emp_id = 102;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE emp_id = 103;
UPDATE employees SET job_title = 'Support Lead' WHERE emp_id = 104;
UPDATE employees SET job_title = 'Legal Counsel' WHERE emp_id = 105;
UPDATE employees SET job_title = 'Engineer' WHERE emp_id = 106;
UPDATE employees SET job_title = 'HR Assistant' WHERE emp_id = 107;
UPDATE employees SET job_title = 'Support Associate' WHERE emp_id = 108;
UPDATE employees SET job_title = 'Compliance Officer' WHERE emp_id = 109;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (110, 'Jack', 'Black', 'jack@company.com', 1, '2023-10-01', 90000, 'Tech Lead');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (5009, 1, 'Final System Handover', 1, 110, '2023-12-20 17:00:00+00', 20);
UPDATE projects SET progress_pct = 95 WHERE proj_id = 1;
ALTER TABLE projects ADD COLUMN urgency_score INTEGER;
UPDATE projects SET urgency_score = 1 WHERE proj_id = 1;
UPDATE projects SET urgency_score = 5 WHERE proj_id = 2;
UPDATE projects SET urgency_score = 3 WHERE proj_id = 3;
UPDATE projects SET urgency_score = 10 WHERE proj_id = 4;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
UPDATE departments SET active_flag = TRUE WHERE dept_id <= 5;