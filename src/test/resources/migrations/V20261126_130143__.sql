DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_admin;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20)
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    performance_score INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_description VARCHAR(100)
);
CREATE USER data_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO data_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO data_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO data_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO data_admin;
GRANT ALL PRIVILEGES ON TABLE employee_performance TO data_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO data_admin;
GRANT SELECT ON TABLE departments TO report_user;
GRANT SELECT ON TABLE employees TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE project_tasks TO report_user;
GRANT SELECT ON TABLE employee_performance TO report_user;
GRANT SELECT ON TABLE project_assignments TO report_user;
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building B', 150000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 92000, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Beta', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status) VALUES (1, 'Initial Setup', 40, 'Completed');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status) VALUES (1, 'Core Logic', 120, 'In Progress');
INSERT INTO employee_performance (emp_id, review_date, performance_score, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, performance_score, comments) VALUES (2, '2023-12-01', 4, 'Very good contribution');
INSERT INTO project_assignments (emp_id, project_id, assignment_date, role_description) VALUES (1, 1, '2023-01-05', 'Lead Developer');
INSERT INTO project_assignments (emp_id, project_id, assignment_date, role_description) VALUES (2, 1, '2023-01-05', 'Senior Architect');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN location_site VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN hr_approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);