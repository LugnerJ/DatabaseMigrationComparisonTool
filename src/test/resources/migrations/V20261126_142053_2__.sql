DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS corporate_locations;
DROP TABLE IF EXISTS system_audit_trail;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE corporate_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    latitude NUMERIC(10, 6),
    longitude NUMERIC(10, 6),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    parent_dept_id INTEGER,
    manager_id INTEGER,
    budget_allocation NUMERIC(15, 2),
    fiscal_year INTEGER
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    status VARCHAR(50)
);

CREATE TABLE employee_performance_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage NUMERIC(5, 2)
);

CREATE TABLE system_audit_trail (
    audit_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(255),
    details TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON corporate_locations TO analyst_user;
GRANT SELECT ON department_hierarchy TO analyst_user;
GRANT SELECT ON employee_records TO analyst_user;
GRANT SELECT ON employee_performance_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT ON system_audit_trail TO manager_user;

INSERT INTO corporate_locations (location_id, location_name, region_code) VALUES (1, 'Headquarters', 'HQ');
INSERT INTO corporate_locations (location_id, location_name, region_code) VALUES (2, 'North Office', 'NO');
INSERT INTO corporate_locations (location_id, location_name, region_code) VALUES (3, 'South Office', 'SO');
INSERT INTO corporate_locations (location_id, location_name, region_code) VALUES (4, 'East Office', 'EO');
INSERT INTO corporate_locations (location_id, location_name, region_code) VALUES (5, 'West Office', 'WO');

INSERT INTO department_hierarchy (dept_id, dept_name, budget_allocation) VALUES (101, 'Engineering', 500000.00);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_allocation) VALUES (102, 'Marketing', 250000.00);
INSERT INTO department_hierarchy (dept_id, dept_name, budget_allocation) VALUES (103, 'Finance', 300000.00);

INSERT INTO employee_records (emp_id, first_name, last_name, email, salary, dept_id) VALUES (1, 'John', 'Doe', 'j.doe@corp.com', 85000, 101);
INSERT INTO employee_records (emp_id, first_name, last_name, email, salary, dept_id) VALUES (2, 'Jane', 'Smith', 'j.smith@corp.com', 95000, 101);
INSERT INTO employee_records (emp_id, first_name, last_name, email, salary, dept_id) VALUES (3, 'Alice', 'Brown', 'a.brown@corp.com', 75000, 102);

INSERT INTO employee_performance_logs (log_id, emp_id, review_date, rating) VALUES (1001, 1, '2023-01-15', 5);
INSERT INTO employee_performance_logs (log_id, emp_id, review_date, rating) VALUES (1002, 2, '2023-01-15', 4);
INSERT INTO employee_performance_logs (log_id, emp_id, review_date, rating) VALUES (1003, 3, '2023-02-20', 3);

INSERT INTO project_assignments (assignment_id, emp_id, project_name, allocation_percentage) VALUES (5001, 1, 'Cloud Migration', 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, allocation_percentage) VALUES (5002, 2, 'API Refactoring', 50.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, allocation_percentage) VALUES (5003, 3, 'Social Media Campaign', 80.00);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN office_id INTEGER REFERENCES corporate_locations(location_id);
ALTER TABLE department_hierarchy ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE corporate_locations ADD COLUMN floor_count INTEGER;

INSERT INTO system_audit_trail (event_type, actor_name, details) VALUES ('MIGRATION_EXEC', 'admin', 'Schema setup completed successfully');
INSERT INTO system_audit_trail (event_type, actor_name, details) VALUES ('PERM_GRANT', 'admin', 'Roles created and permissions assigned');
INSERT INTO system_audit_trail (event_type, actor_name, details) VALUES ('DATA_SEED', 'admin', 'Initial seed data inserted into core tables');

UPDATE employee_records SET middle_name = 'Q' WHERE emp_id = 1;
UPDATE employee_records SET middle_name = 'R' WHERE emp_id = 2;
UPDATE employee_records SET middle_name = 'S' WHERE emp_id = 3;

UPDATE department_hierarchy SET cost_center_code = 'CC-101' WHERE dept_id = 101;
UPDATE department_hierarchy SET cost_center_code = 'CC-102' WHERE dept_id = 102;
UPDATE department_hierarchy SET cost_center_code = 'CC-103' WHERE dept_id = 103;

UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 5001;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 5002;
UPDATE project_assignments SET priority_level = 3 WHERE assignment_id = 5003;

UPDATE corporate_locations SET floor_count = 5 WHERE location_id = 1;
UPDATE corporate_locations SET floor_count = 2 WHERE location_id = 2;
UPDATE corporate_locations SET floor_count = 3 WHERE location_id = 3;
UPDATE corporate_locations SET floor_count = 1 WHERE location_id = 4;
UPDATE corporate_locations SET floor_count = 4 WHERE location_id = 5;

INSERT INTO system_audit_trail (event_type, actor_name, details) VALUES ('MIGRATION_FINALIZE', 'admin', 'Final schema adjustments complete');