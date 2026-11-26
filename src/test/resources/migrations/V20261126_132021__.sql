DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS skills;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skills (
    skill_id INTEGER PRIMARY KEY,
    skill_name VARCHAR(50) NOT NULL,
    skill_category VARCHAR(50),
    difficulty_level INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_skills (
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_id INTEGER REFERENCES skills(skill_id),
    certification_date DATE,
    proficiency_score INTEGER,
    PRIMARY KEY (employee_id, skill_id)
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    reviewer_id INTEGER,
    performance_rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_code VARCHAR(20),
    start_date DATE,
    end_date DATE,
    role_description VARCHAR(200)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON skills TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_skills TO reporting_user;
GRANT SELECT ON employee_performance_logs TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON skills TO reporting_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO skills (skill_id, skill_name, skill_category, difficulty_level) VALUES (1, 'SQL', 'Technical', 3);
INSERT INTO skills (skill_id, skill_name, skill_category, difficulty_level) VALUES (2, 'Project Management', 'Soft Skill', 2);
INSERT INTO skills (skill_id, skill_name, skill_category, difficulty_level) VALUES (3, 'Data Analysis', 'Technical', 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 2, 70000.00);
INSERT INTO employee_skills (employee_id, skill_id, certification_date, proficiency_score) VALUES (101, 1, '2020-05-20', 8);
INSERT INTO employee_skills (employee_id, skill_id, certification_date, proficiency_score) VALUES (102, 3, '2021-06-15', 9);
INSERT INTO employee_skills (employee_id, skill_id, certification_date, proficiency_score) VALUES (103, 2, '2020-02-10', 7);
INSERT INTO employee_performance_logs (employee_id, review_date, reviewer_id, performance_rating, comments) VALUES (101, '2023-01-10', 999, 5, 'Excellent performance on database migration');
INSERT INTO employee_performance_logs (employee_id, review_date, reviewer_id, performance_rating, comments) VALUES (102, '2023-01-12', 999, 4, 'Strong analytical skills demonstrated');
INSERT INTO project_assignments (employee_id, project_code, start_date, role_description) VALUES (101, 'PROJ001', '2023-02-01', 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_code, start_date, role_description) VALUES (102, 'PROJ001', '2023-02-01', 'Data Analyst');
INSERT INTO project_assignments (employee_id, project_code, start_date, role_description) VALUES (103, 'PROJ002', '2023-03-15', 'Coordinator');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN base_salary SET DEFAULT 0.00;
ALTER TABLE skills ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance_logs ADD COLUMN archived BOOLEAN DEFAULT FALSE;