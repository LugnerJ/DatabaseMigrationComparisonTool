DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INT,
    last_updated TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    priority_level INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Human Resources', 'NYC-02', 150000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (3, 'Marketing', 'SF-01', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, is_active, salary_level) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', TRUE, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, is_active, salary_level) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', TRUE, 6);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, is_active, salary_level) VALUES (103, 'Robert', 'Brown', 'r.brown@company.com', '2021-03-10', TRUE, 4);
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, status) VALUES (5001, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, status) VALUES (5002, 'Company Retreat', 2, '2024-06-01', '2024-06-15', 'Planning');
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, status) VALUES (5003, 'Brand Relaunch', 3, '2024-01-01', '2024-03-01', 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level, due_date, is_completed) VALUES (9001, 5001, 'Setup AWS VPC', 101, 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level, due_date, is_completed) VALUES (9002, 5001, 'Configure RDS Instances', 103, 1, '2023-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level, due_date, is_completed) VALUES (9003, 5002, 'Book Venue', 102, 2, '2024-04-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level, due_date, is_completed) VALUES (9004, 5003, 'Design Logos', 102, 3, '2024-01-15', TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employee_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE employee_profiles ADD COLUMN LinkedIn_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE employee_profiles ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN seating_capacity INT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN final_report_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE departments ADD COLUMN office_manager_id INT;
ALTER TABLE employee_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_log_json TEXT;
ALTER TABLE departments ADD COLUMN access_key_card_prefix VARCHAR(10)