DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    capacity INTEGER,
    requires_badge_access BOOLEAN DEFAULT TRUE,
    operational_hours_start TIME,
    operational_hours_end TIME
);

CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_period_start DATE,
    review_period_end DATE,
    technical_score INTEGER,
    soft_skills_score INTEGER,
    commentary TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(200),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE ON office_locations TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON employee_performance_metrics TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, floor_number, budget_allocation) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (name, floor_number, budget_allocation) VALUES ('Human Resources', 2, 100000.00);
INSERT INTO departments (name, floor_number, budget_allocation) VALUES ('Finance', 3, 250000.00);
INSERT INTO departments (name, floor_number, budget_allocation) VALUES ('Marketing', 4, 150000.00);
INSERT INTO departments (name, floor_number, budget_allocation) VALUES ('Sales', 5, 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, years_of_experience) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, years_of_experience) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22', 92000, 1, 6);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, years_of_experience) VALUES ('Robert', 'Brown', 'robert.brown@example.com', '2021-03-10', 70000, 2, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, years_of_experience) VALUES ('Emily', 'Davis', 'emily.davis@example.com', '2018-11-01', 95000, 3, 7);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, years_of_experience) VALUES ('Michael', 'Wilson', 'michael.wilson@example.com', '2022-07-19', 65000, 4, 2);

INSERT INTO office_locations (city, country, capacity, operational_hours_start, operational_hours_end) VALUES ('New York', 'USA', 100, '09:00:00', '18:00:00');
INSERT INTO office_locations (city, country, capacity, operational_hours_start, operational_hours_end) VALUES ('London', 'UK', 80, '08:30:00', '17:30:00');
INSERT INTO office_locations (city, country, capacity, operational_hours_start, operational_hours_end) VALUES ('Berlin', 'Germany', 60, '09:00:00', '18:00:00');
INSERT INTO office_locations (city, country, capacity, operational_hours_start, operational_hours_end) VALUES ('Tokyo', 'Japan', 120, '09:00:00', '19:00:00');
INSERT INTO office_locations (city, country, capacity, operational_hours_start, operational_hours_end) VALUES ('Paris', 'France', 70, '09:00:00', '18:00:00');

INSERT INTO employee_performance_metrics (employee_id, review_period_start, review_period_end, technical_score, soft_skills_score) VALUES (1, '2023-01-01', '2023-12-31', 9, 8);
INSERT INTO employee_performance_metrics (employee_id, review_period_start, review_period_end, technical_score, soft_skills_score) VALUES (2, '2023-01-01', '2023-12-31', 10, 9);
INSERT INTO employee_performance_metrics (employee_id, review_period_start, review_period_end, technical_score, soft_skills_score) VALUES (3, '2023-01-01', '2023-12-31', 7, 9);
INSERT INTO employee_performance_metrics (employee_id, review_period_start, review_period_end, technical_score, soft_skills_score) VALUES (4, '2023-01-01', '2023-12-31', 8, 8);
INSERT INTO employee_performance_metrics (employee_id, review_period_start, review_period_end, technical_score, soft_skills_score) VALUES (5, '2023-01-01', '2023-12-31', 6, 7);

INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date, end_date, priority_level) VALUES (1, 'Cloud Migration', 400, '2024-01-01', '2024-06-30', 1);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date, end_date, priority_level) VALUES (2, 'API Refactoring', 250, '2024-02-01', '2024-08-31', 2);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date, end_date, priority_level) VALUES (3, 'HR Portal Update', 150, '2024-03-01', '2024-05-31', 3);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date, end_date, priority_level) VALUES (4, 'Budget Analysis', 300, '2024-01-15', '2024-07-15', 1);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated, start_date, end_date, priority_level) VALUES (5, 'Marketing Campaign', 200, '2024-04-01', '2024-09-30', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE office_locations ADD COLUMN climate_control_active BOOLEAN;
ALTER TABLE office_locations ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_feedback TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN training_recommendation VARCHAR(255);
ALTER TABLE employee_performance_metrics ADD COLUMN bonus_eligibility BOOLEAN;