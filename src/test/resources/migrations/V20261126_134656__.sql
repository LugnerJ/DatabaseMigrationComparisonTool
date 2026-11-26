DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(100),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, 70000);
INSERT INTO projects (project_id, project_name, start_date, priority) VALUES (5001, 'Cloud Migration', '2023-01-01', 'High');
INSERT INTO projects (project_id, project_name, start_date, priority) VALUES (5002, 'HR Portal', '2023-02-01', 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (10001, 5001, 'Setup AWS environment', 101, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (10002, 5001, 'Configure database clusters', 102, '2023-03-15');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (10003, 5002, 'Design new interface', 103, '2023-04-01');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-12-15', 5, 'Excellent performance.');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments) VALUES (2, 102, '2023-12-15', 4, 'Solid technical contributions.');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments) VALUES (3, 103, '2023-12-15', 4, 'Very helpful with recruitment.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_title, hours_allocated) VALUES (1, 5001, 101, 'Lead Engineer', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_title, hours_allocated) VALUES (2, 5001, 102, 'Developer', 120);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_title, hours_allocated) VALUES (3, 5002, 103, 'Project Coordinator', 80);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN is_formal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_performance ALTER COLUMN comments SET DATA TYPE VARCHAR(2000);
ALTER TABLE project_assignments ALTER COLUMN role_title SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_cleared BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN feedback_quality INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_attainment_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN performance_rating_on_project INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_skill_used VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN mentor_assigned INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN completed SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN is_billable SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN review_date SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN rating SET NOT NULL;