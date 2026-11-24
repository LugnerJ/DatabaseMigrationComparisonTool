DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    manager_id INT,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id) ON DELETE RESTRICT,
    salary_grade INT NOT NULL,
    is_active BOOLEAN NOT NULL
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    priority_level INT NOT NULL
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INT REFERENCES projects(project_id) ON DELETE CASCADE,
    allocated_hours NUMERIC(5, 2) NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) NOT NULL,
    effective_date DATE NOT NULL,
    is_current BOOLEAN NOT NULL
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    review_date DATE NOT NULL,
    score INT NOT NULL,
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id BIGINT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    timestamp TIMESTAMP NOT NULL,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO departments (department_id, department_name, manager_id, budget, created_at, is_active)
VALUES
(1, 'Engineering', NULL, 1500000.00, TIMESTAMP '2020-01-01 09:00:00', TRUE),
(2, 'Human Resources', NULL, 350000.00, TIMESTAMP '2020-01-01 09:00:00', TRUE),
(3, 'Sales', NULL, 800000.00, TIMESTAMP '2020-01-01 09:00:00', TRUE),
(4, 'Marketing', NULL, 600000.00, TIMESTAMP '2020-01-01 09:00:00', TRUE),
(5, 'Legal', NULL, 450000.00, TIMESTAMP '2020-01-01 09:00:00', TRUE);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary_grade, is_active)
VALUES
(101, 'John', 'Doe', 'john.doe@company.com', DATE '2020-02-15', 1, 5, TRUE),
(102, 'Jane', 'Smith', 'jane.smith@company.com', DATE '2020-03-01', 1, 4, TRUE),
(103, 'Michael', 'Johnson', 'michael.johnson@company.com', DATE '2020-05-10', 2, 3, TRUE),
(104, 'Emily', 'Davis', 'emily.davis@company.com', DATE '2021-01-11', 3, 4, TRUE),
(105, 'David', 'Brown', 'david.brown@company.com', DATE '2021-06-01', 3, 3, TRUE),
(106, 'Sarah', 'Wilson', 'sarah.wilson@company.com', DATE '2022-01-15', 4, 3, TRUE),
(107, 'James', 'Taylor', 'james.taylor@company.com', DATE '2022-08-20', 5, 5, TRUE);

UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE departments SET manager_id = 103 WHERE department_id = 2;
UPDATE departments SET manager_id = 104 WHERE department_id = 3;
UPDATE departments SET manager_id = 106 WHERE department_id = 4;
UPDATE departments SET manager_id = 107 WHERE department_id = 5;

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, priority_level)
VALUES
(501, 'Project Alpha', DATE '2023-01-01', DATE '2023-12-31', 500000.00, 1),
(502, 'Project Beta', DATE '2023-06-01', NULL, 300000.00, 2),
(503, 'Project Gamma', DATE '2024-01-15', NULL, 750000.00, 3);

INSERT INTO employee_projects (employee_id, project_id, allocated_hours, role_in_project)
WITH project_allocation AS (
    SELECT
        e.employee_id,
        p.project_id,
        CASE
            WHEN e.salary_grade = 5 THEN 40.00
            WHEN e.salary_grade = 4 THEN 35.50
            ELSE 20.00
        END + (p.priority_level * 2.5) AS calc_hours,
        CASE
            WHEN e.employee_id = d.manager_id THEN 'Lead Facilitator'
            WHEN e.salary_grade >= 4 THEN 'Senior Consultant'
            ELSE 'Technical Staff'
        END AS calculated_role
    FROM employees e
    CROSS JOIN projects p
    JOIN departments d ON e.department_id = d.department_id
    WHERE e.is_active = TRUE AND p.project_id IN (501, 502, 503)
)
SELECT employee_id, project_id, calc_hours, calculated_role FROM project_allocation;

INSERT INTO salaries (salary_id, employee_id, base_salary, bonus, effective_date, is_current)
SELECT
    (1000 + e.employee_id) AS salary_id,
    e.employee_id,
    CASE
        WHEN e.salary_grade = 5 THEN 120000.00
        WHEN e.salary_grade = 4 THEN 95000.00
        WHEN e.salary_grade = 3 THEN 75000.00
        ELSE 55000.00
    END + (EXTRACT(YEAR FROM AGE(DATE '2024-01-01', e.hire_date)) * 3500.00) AS base_salary,
    CASE
        WHEN e.salary_grade = 5 THEN 15000.00
        WHEN e.salary_grade = 4 THEN 8000.00
        ELSE 3000.00
    END AS bonus,
    e.hire_date AS effective_date,
    TRUE AS is_current
FROM employees e;

INSERT INTO performance_reviews (review_id, employee_id, reviewer_id, review_date, score, comments)
SELECT
    (2000 + e.employee_id) AS review_id,
    e.employee_id,
    d.manager_id AS reviewer_id,
    DATE '2023-12-15' AS review_date,
    CASE
        WHEN e.salary_grade = 5 THEN 5
        WHEN e.salary_grade = 4 THEN 4
        ELSE 3
    END AS score,
    'The employee with ID ' || e.employee_id || ' and name ' || e.first_name || ' ' || e.last_name || ' has met all standard operational expectations for the review cycle ending December 2023.' AS comments
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.employee_id <> d.manager_id;

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
UPDATE projects SET is_confidential = FALSE;
ALTER TABLE projects ALTER COLUMN is_confidential SET NOT NULL;

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

UPDATE employees
SET salary_grade = CASE
    WHEN EXTRACT(YEAR FROM AGE(DATE '2024-01-01', hire_date)) >= 3 AND salary_grade < 5 THEN salary_grade + 1
    WHEN EXTRACT(YEAR FROM AGE(DATE '2024-01-01', hire_date)) >= 1 AND salary_grade < 4 THEN salary_grade
    ELSE salary_grade
END
WHERE is_active = TRUE;

UPDATE performance_reviews
SET comments = comments || ' [MIGRATION_AUDIT_VERIFIED: Score rating scale compliance was checked on ' || CAST(CURRENT_DATE AS VARCHAR) || '. Rating score of ' || score || ' falls within the acceptable nominal limits of 1 to 5. Internal status is categorized as: ' || (
    CASE
        WHEN score = 5 THEN 'OUTSTANDING_EXCELLENCE_PERFORMANCE'
        WHEN score = 4 THEN 'EXCEEDS_EXPECTED_STANDARDS'
        WHEN score = 3 THEN 'MEETS_ALL_CORE_COMPETENCIES'
        ELSE 'REQUIRES_IMMEDIATE_SUPERVISORY_INTERVENTION'
    END
) || '.]'
WHERE review_id > 0;

INSERT INTO audit_logs (log_id, table_name, action_type, performed_by, timestamp, old_values, new_values, ip_address)
VALUES
(
    1,
    'departments',
    'MIGRATION_INIT',
    'SYSTEM_ADMIN',
    CURRENT_TIMESTAMP,
    'INITIAL_STATE_EMPTY_NONE',
    'METRICS_SUMMARY: TOTAL_DEPTS=' || (SELECT COUNT(*) FROM departments) || '; MAX_BUDGET=' || (SELECT MAX(budget) FROM departments) || '; AVG_BUDGET=' || (SELECT ROUND(AVG(budget), 2) FROM departments) || '; ACTIVE_COUNT=' || (SELECT COUNT(*) FROM departments WHERE is_active = TRUE),
    '127.0.0.1'
);

INSERT INTO audit_logs (log_id, table_name, action_type, performed_by, timestamp, old_values, new_values, ip_address)
VALUES
(
    2,
    'employees',
    'SALARY_COMPUTE_BATCH',
    'MIGRATION_ENG',
    CURRENT_TIMESTAMP,
    'PRE_MIGRATION_SALARY_NULL',
    'SALARY_METRICS: SUM_BASE=' || (SELECT SUM(base_salary) FROM salaries) || '; MAX_BONUS=' || (SELECT MAX(bonus) FROM salaries) || '; STAFF_COUNT=' || (SELECT COUNT(*) FROM employees),
    '192.168.1.50'
);

DROP USER IF EXISTS migration_reporting_analyst;
CREATE USER migration_reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_data_engineer;
CREATE USER migration_data_engineer WITH PASSWORD 'iAmAHighlySecure!Password!1';

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_reporting_analyst;
GRANT USAGE ON SCHEMA public TO migration_data_engineer;

GRANT SELECT ON departments TO migration_reporting_analyst;
GRANT SELECT ON employees TO migration_reporting_analyst;
GRANT SELECT ON projects TO migration_reporting_analyst;
GRANT SELECT ON employee_projects TO migration_reporting_analyst;
GRANT SELECT ON salaries TO migration_reporting_analyst;
GRANT SELECT ON performance_reviews TO migration_reporting_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO migration_data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO migration_data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO migration_data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO migration_data_engineer;