DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_level INTEGER,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE employee_salaries (
    salary_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2),
    bonus NUMERIC(15, 2),
    adjustment_factor NUMERIC(5, 4),
    effective_date DATE,
    is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    priority_rank INTEGER
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO hr_manager;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_salaries TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_square_footage INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employee_salaries ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employee_salaries ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE employee_salaries ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE employee_salaries ADD COLUMN pension_contribution NUMERIC(10, 2);
ALTER TABLE employee_salaries ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN manager_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN development_plan_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN skill_category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);

INSERT INTO departments VALUES (1, 'Human Resources', 'New York', 500000.00, CURRENT_TIMESTAMP, NULL, 'HR01', TRUE, 'CC001', 1200);
INSERT INTO departments VALUES (2, 'Engineering', 'San Francisco', 2000000.00, CURRENT_TIMESTAMP, NULL, 'ENG01', TRUE, 'CC002', 5000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, is_active, job_level, office_phone) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2020-01-01', TRUE, 5, '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, is_active, job_level, office_phone) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 2, '2020-02-01', TRUE, 7, '555-0102');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 102, 'Active', 'jsmith@example.com', 50000.00, FALSE, 'Infrastructure', 2);
INSERT INTO employee_salaries VALUES (1, 101, 80000.00, 5000.00, 1.0500, '2023-01-01', TRUE, 'USD', 'Monthly', 'Single', 500.00, 'Admin');
INSERT INTO employee_performance VALUES (1, 101, '2023-12-01', 5, 'Excellent performance', 102, 4, 5, 20, 'Met expectations', 'Completed');
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Developer', 40, 1, '2023-01-01', '2024-01-01', 'Software', TRUE, 'Execution');