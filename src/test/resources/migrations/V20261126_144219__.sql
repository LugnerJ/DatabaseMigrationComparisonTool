DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(500)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    head_of_dept VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    is_fulltime BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    performance_score INTEGER,
    feedback_notes TEXT,
    reviewer_name VARCHAR(255),
    goal_achievement_pct REAL,
    is_finalized BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocated_hours INTEGER,
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON company_roles TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

INSERT INTO company_roles (role_id, role_name, access_level, description) VALUES (1, 'Admin', 10, 'Full system access');
INSERT INTO company_roles (role_id, role_name, access_level, description) VALUES (2, 'Manager', 5, 'Department level management');
INSERT INTO company_roles (role_id, role_name, access_level, description) VALUES (3, 'Analyst', 2, 'Read only access to reports');

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (101, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (102, 'Marketing', 'Chicago', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 101, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 101, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 70000, 102, 3);

INSERT INTO employee_performance (perf_id, emp_id, review_date, performance_score, feedback_notes, reviewer_name, goal_achievement_pct) VALUES (1, 2, '2023-12-15', 90, 'Excellent progress', 'Alice Smith', 95.5);
INSERT INTO employee_performance (perf_id, emp_id, review_date, performance_score, feedback_notes, reviewer_name, goal_achievement_pct) VALUES (2, 3, '2023-12-20', 85, 'Solid team member', 'Alice Smith', 88.0);

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (500, 1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1200, 'In Progress', 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (501, 2, 'Security Audit', '2024-02-01', '2024-06-01', 400, 'Planned', 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (502, 3, 'Market Research', '2024-01-10', '2024-03-10', 200, 'Completed', 3);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE company_roles ALTER COLUMN description SET DEFAULT 'N/A';
ALTER TABLE employee_performance ALTER COLUMN performance_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN project_status SET DEFAULT 'Pending';

-- Additional dummy records for volume
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (503, 1, 'Infrastructure', '2024-01-01', '2024-12-31', 500, 'Active', 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (504, 2, 'Documentation', '2024-03-01', '2024-04-01', 100, 'Active', 3);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (505, 3, 'Reporting', '2024-04-01', '2024-05-01', 150, 'Active', 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (506, 1, 'Strategy', '2024-05-01', '2024-06-01', 300, 'Active', 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (507, 2, 'Testing', '2024-06-01', '2024-07-01', 200, 'Active', 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (508, 3, 'Training', '2024-07-01', '2024-08-01', 50, 'Active', 3);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (509, 1, 'Analysis', '2024-08-01', '2024-09-01', 250, 'Active', 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (510, 2, 'Design', '2024-09-01', '2024-10-01', 350, 'Active', 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (511, 3, 'Implementation', '2024-10-01', '2024-11-01', 400, 'Active', 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocated_hours, project_status, priority_level) VALUES (512, 1, 'Maintenance', '2024-11-01', '2024-12-01', 100, 'Active', 3);