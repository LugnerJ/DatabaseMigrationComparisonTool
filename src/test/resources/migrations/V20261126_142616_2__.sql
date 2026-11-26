DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    reviewer_comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    hours_assigned INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;

GRANT SELECT ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000, 'Chicago');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000, 'Boston');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 400000, 'Seattle');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2021-03-10', 75000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Williams', 'bob.w@corp.com', '2018-08-01', 95000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', '2022-01-20', 60000, 2);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id) VALUES ('Website Redesign', '2023-06-01', '2023-11-01', 50000, 2);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id) VALUES ('Market Expansion', '2023-02-01', '2024-02-01', 200000, 4);

INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Setup AWS environment', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Migrate databases', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (2, 'Update UI components', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (3, 'Conduct competitor analysis', 3, '2023-04-01');

INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_comments) VALUES (1, '2023-01-15', 5, 'Exceptional performance on cloud migration.');
INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_comments) VALUES (2, '2023-01-15', 4, 'Very strong contributor.');
INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_comments) VALUES (3, '2023-02-10', 3, 'Meeting expectations.');

INSERT INTO project_assignments (emp_id, project_id, role, hours_assigned) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (emp_id, project_id, role, hours_assigned) VALUES (2, 1, 'Developer', 30);
INSERT INTO project_assignments (emp_id, project_id, role, hours_assigned) VALUES (4, 3, 'Strategy Lead', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN tech_stack_secondary VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN awards TEXT;
ALTER TABLE employees ADD COLUMN volunteer_activity TEXT;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN total_pto_days INTEGER;
ALTER TABLE employees ADD COLUMN remaining_pto_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50)