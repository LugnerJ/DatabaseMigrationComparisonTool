DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS reporting_manager;
DROP USER IF EXISTS data_entry_clerk;
CREATE USER reporting_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_score INTEGER,
    comments TEXT,
    reviewed_at TIMESTAMP,
    reviewer_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);
GRANT SELECT ON departments TO reporting_manager;
GRANT SELECT ON employees TO reporting_manager;
GRANT SELECT ON employee_performance_logs TO reporting_manager;
GRANT SELECT ON project_assignments TO reporting_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO data_entry_clerk;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_entry_clerk;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', 2, '2021-03-22', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', 1, '2022-06-10', 95000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (1, 9, 'Excellent performance', '2023-01-10 10:00:00', 'Manager X');
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (2, 7, 'Good progress', '2023-01-12 11:00:00', 'Manager Y');
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (3, 8, 'Strong technical skills', '2023-01-15 09:30:00', 'Manager X');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 'Cloud Migration', '2023-02-01', '2023-12-31', 100);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (2, 'Social Media Campaign', '2023-03-01', '2023-09-30', 50);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (3, 'AI Research', '2023-04-01', '2024-04-01', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN feedback_status VARCHAR(50);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Support', 'Building D', 100000.00, 'SUP-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name) VALUES ('Diana', 'Prince', 'diana@example.com', 3, '2023-05-01', 60000, 'Marie');
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name, feedback_status) VALUES (4, 10, 'Perfect onboarding', '2023-06-01 08:00:00', 'Manager Z', 'Completed');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage, project_lead_id) VALUES (4, 'Training Manual', '2023-06-05', '2023-07-05', 25, 1);
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.05 WHERE internal_code = 'SUP-01';
UPDATE project_assignments SET allocation_percentage = 75 WHERE project_name = 'Social Media Campaign';
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('IT', 'Building E', 300000.00, 'IT-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Adams', 'eve@example.com', 5, '2023-07-01', 90000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (5, 9, 'Great hire', '2023-08-01 10:00:00', 'Manager X');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (5, 'Network Upgrade', '2023-08-15', '2024-02-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building F', 200000.00, 'SAL-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Frank', 'Castle', 'frank@example.com', 6, '2023-09-01', 65000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (6, 6, 'Needs improvement', '2023-10-01 14:00:00', 'Manager Y');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (6, 'Customer Outreach', '2023-10-05', '2024-01-05', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('R&D', 'Building G', 750000.00, 'RD-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Grace', 'Hopper', 'grace@example.com', 7, '2023-11-01', 120000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (7, 10, 'Outstanding', '2023-12-01 09:00:00', 'Manager Z');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (7, 'Quantum Computing', '2023-12-15', '2025-12-15', 100);
UPDATE employees SET active = FALSE WHERE last_name = 'Castle';
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Legal', 'Building H', 120000.00, 'LEG-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Hank', 'Pym', 'hank@example.com', 8, '2024-01-01', 95000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (8, 8, 'Good', '2024-02-01 11:00:00', 'Manager X');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (8, 'Patent Filing', '2024-02-15', '2024-08-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Logistics', 'Building I', 180000.00, 'LOG-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Ivy', 'Pepper', 'ivy@example.com', 9, '2024-03-01', 55000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (9, 7, 'Average', '2024-04-01 10:00:00', 'Manager Y');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (9, 'Supply Chain Audit', '2024-04-15', '2024-10-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Finance', 'Building J', 400000.00, 'FIN-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jack', 'Ryan', 'jack@example.com', 10, '2024-05-01', 85000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (10, 9, 'Very Good', '2024-06-01 10:00:00', 'Manager X');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (10, 'Fiscal Analysis', '2024-06-15', '2024-12-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Security', 'Building K', 200000.00, 'SEC-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Kara', 'Zor-El', 'kara@example.com', 11, '2024-07-01', 80000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (11, 10, 'Top Tier', '2024-08-01 10:00:00', 'Manager Z');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (11, 'CCTV Installation', '2024-08-15', '2025-02-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Facilities', 'Building L', 150000.00, 'FAC-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Leo', 'Fitz', 'leo@example.com', 12, '2024-09-01', 75000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (12, 8, 'Reliable', '2024-10-01 10:00:00', 'Manager X');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (12, 'Facility Upgrade', '2024-10-15', '2025-04-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Analytics', 'Building M', 350000.00, 'ANA-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Mia', 'Dearden', 'mia@example.com', 13, '2024-11-01', 90000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (13, 9, 'Analytical Genius', '2024-12-01 10:00:00', 'Manager X');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (13, 'Data Modeling', '2024-12-15', '2025-06-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Training', 'Building N', 50000.00, 'TRN-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Nate', 'Heywood', 'nate@example.com', 14, '2025-01-01', 65000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (14, 8, 'Helpful', '2025-02-01 10:00:00', 'Manager Y');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (14, 'Soft Skills Workshop', '2025-02-15', '2025-08-15', 100);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Design', 'Building O', 150000.00, 'DSN-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Oliver', 'Queen', 'oliver@example.com', 15, '2025-03-01', 110000);
INSERT INTO employee_performance_logs (employee_id, review_score, comments, reviewed_at, reviewer_name) VALUES (15, 9, 'Creative', '2025-04-01 10:00:00', 'Manager Z');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocation_percentage) VALUES (15, 'Branding overhaul', '2025-04-15', '2025-10-15', 100)