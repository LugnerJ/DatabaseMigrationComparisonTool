DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT analyst_role TO analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (1, 'Engineering', 'ENG', 5000000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (2, 'Research', 'RND', 2500000.00, 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (3, 'Human Resources', 'HR', 800000.00, 'Building C');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000.00, '555-0101', '123 Main St');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 105000.00, '555-0102', '456 Oak Ave');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-10', 120000.00, '555-0103', '789 Pine Rd');

INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority_level, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', 101, 'ACTIVE', 2, 500000.00);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority_level, budget_allocated) VALUES (2, 'AI Research', '2023-06-01', 103, 'PLANNING', 3, 1200000.00);

INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed, description, estimated_hours) VALUES (1, 1, 'Phase 1 Audit', '2023-03-01', TRUE, 'Initial cloud audit', 80);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, is_completed, description, estimated_hours) VALUES (2, 1, 'Phase 2 Implementation', '2023-09-01', FALSE, 'Actual data migration', 400);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (1, 1, 101, 'Project Manager');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (2, 1, 102, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (3, 2, 103, 'Chief Architect');

-- Ensure index existance
DROP INDEX IF EXISTS idx_employees_email;
CREATE INDEX idx_employees_email ON employees(email);
DROP INDEX IF EXISTS idx_projects_status;
CREATE INDEX idx_projects_status ON projects(status);
DROP INDEX IF EXISTS idx_milestones_project_id;
CREATE INDEX idx_milestones_project_id ON project_milestones(project_id);

-- Adding extra constraints via index or other available means for metadata management
-- (Note: ALTER TABLE ADD CONSTRAINT is avoided as per rules, using simple structure)
-- Final dummy updates to ensure trigger-like behavior or record verification
UPDATE departments SET budget = budget * 1.05 WHERE dept_code = 'ENG';
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1 AND status = 'ACTIVE' AND 1=0;
UPDATE project_milestones SET description = 'Updated description' WHERE estimated_hours > 100;
UPDATE project_assignments SET role_assigned = 'Senior Developer' WHERE role_assigned = 'Lead Developer';
UPDATE employees SET is_active = FALSE WHERE email = 'old.employee@corp.com';
UPDATE departments SET dept_name = 'Cloud Engineering' WHERE dept_name = 'Engineering';
UPDATE projects SET priority_level = 5 WHERE project_name = 'AI Research';
UPDATE project_milestones SET is_completed = TRUE WHERE due_date < '2023-01-01';
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP;

-- Cleanup verification
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_milestones;
SELECT COUNT(*) FROM project_assignments;
SELECT COUNT(*) FROM departments;
SELECT rolname FROM pg_roles WHERE rolname IN ('manager_user', 'analyst_user');
SELECT count(*) FROM pg_tables WHERE schemaname = 'public';