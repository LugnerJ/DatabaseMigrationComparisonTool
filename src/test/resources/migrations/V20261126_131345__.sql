DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    years_experience INTEGER,
    highest_degree VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (103, 'Bob', 'Brown', 'bob.brown@example.com', '2019-07-10', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (104, 'Alice', 'White', 'alice.white@example.com', '2022-05-30', 3);

INSERT INTO employee_profiles (profile_id, emp_id, bio, years_experience, highest_degree) VALUES (1, 101, 'Senior Engineer', 10, 'MSc');
INSERT INTO employee_profiles (profile_id, emp_id, bio, years_experience, highest_degree) VALUES (2, 102, 'Junior Developer', 2, 'BSc');
INSERT INTO employee_profiles (profile_id, emp_id, bio, years_experience, highest_degree) VALUES (3, 103, 'HR Specialist', 5, 'MBA');
INSERT INTO employee_profiles (profile_id, emp_id, bio, years_experience, highest_degree) VALUES (4, 104, 'Sales Lead', 7, 'BA');

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (2, 'Website Redesign', '2023-06-01', '2023-12-01', 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (3, 'Employee Training', '2024-01-01', '2024-06-01', 'Pending');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1001, 1, 'Analyze Infrastructure', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1002, 1, 'Setup Database', 2, 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1003, 2, 'Create Mockups', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1004, 3, 'Create Modules', 3, 103);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Backend Developer', 120);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 101, 'Consultant', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (4, 3, 103, 'Coordinator', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employee_profiles ADD COLUMN certification_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN salary_bracket INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN language_skills TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50)