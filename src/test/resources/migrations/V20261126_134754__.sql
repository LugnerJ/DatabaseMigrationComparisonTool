DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE intern_role;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO manager_user;
GRANT intern_role TO intern_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO intern_role;
GRANT SELECT ON employees TO intern_role;
GRANT SELECT ON projects TO intern_role;
GRANT SELECT ON project_tasks TO intern_role;
GRANT SELECT ON project_assignments TO intern_role;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building A', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Building B', 400000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Alice', 'Johnson', 'alice.j@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Bob', 'Brown', 'bob.b@company.com', 3, '2022-07-10', 65000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.d@company.com', 5, '2018-05-20', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (2, 'Internal HR Portal', '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (3, 'Marketing Campaign', '2023-09-01', '2023-12-01', 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (1, 1, 'Schema Design', 1, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (2, 1, 'Data Migration Scripting', 2, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (3, 2, 'UI Prototyping', 1, '2023-07-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (4, 3, 'Social Media Setup', 2, '2023-09-15');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date) VALUES (1, 101, 1, '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date) VALUES (2, 102, 1, '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date) VALUES (3, 103, 2, '2023-06-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date) VALUES (4, 104, 3, '2023-09-05');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(200);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE employee_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN degree VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN awards TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN current_project_count INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN branch_office VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_vendor VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN reference_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE employee_profiles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN locker_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_consumption_index INTEGER;
ALTER TABLE employee_profiles ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN final_reviewer_id INTEGER REFERENCES employees(emp_id)