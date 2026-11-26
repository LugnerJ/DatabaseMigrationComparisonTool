DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON department_resources TO analyst_role;
GRANT SELECT ON employee_performance TO analyst_role;
GRANT SELECT ON projects TO junior_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN priority_score INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', 92000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (103, 2, 'Robert', 'Brown', 'robert.brown@company.com', 65000.00);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5001, 'Cloud Migration', 'Active', 5);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5002, 'Data Warehouse', 'On-Hold', 3);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1, 5001, 'Phase 1 Init', '2024-01-01');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (2, 5001, 'Phase 2 Deploy', '2024-06-01');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (9001, 1, 'Laptop', 50);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (9002, 1, 'Monitor', 100);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating) VALUES (1, 101, '2023-12-15', 5);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating) VALUES (2, 102, '2023-12-15', 4);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (1, 101, 5001, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (2, 102, 5001, 'System Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (3, 101, 5002, 'Consultant');
UPDATE departments SET budget = budget * 1.10 WHERE dept_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 5002;
UPDATE project_milestones SET completed = TRUE WHERE milestone_id = 1;
UPDATE department_resources SET quantity = quantity + 10 WHERE resource_id = 9001;
UPDATE employee_performance SET comments = 'Excellent performance throughout the year' WHERE performance_id = 1;
UPDATE project_assignments SET role_description = 'Senior Architect' WHERE assignment_id = 2;
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (104, 3, 'Alice', 'White', 'alice.white@company.com', 70000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (105, 3, 'Bob', 'Green', 'bob.green@company.com', 72000.00);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5003, 'Global Expansion', 'Active', 4);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (3, 5003, 'Market Analysis', '2024-03-15');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (9003, 3, 'Office Chair', 20);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating) VALUES (3, 104, '2023-12-20', 3);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (4, 104, 5003, 'Sales Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (5, 105, 5003, 'Regional Manager');
UPDATE departments SET location = 'New Building D' WHERE dept_id = 3;
UPDATE employees SET email = 'a.white@company.com' WHERE emp_id = 104;
UPDATE projects SET priority_level = 2 WHERE project_id = 5001;
UPDATE project_milestones SET milestone_name = 'Phase 2 Integration' WHERE milestone_id = 2;
UPDATE department_resources SET asset_tag = 'E-100' WHERE resource_id = 9001;
UPDATE employee_performance SET comments = 'Solid progress' WHERE performance_id = 3;
UPDATE project_assignments SET role_description = 'Sales Coordinator' WHERE assignment_id = 4;
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (106, 2, 'Charlie', 'Black', 'charlie.black@company.com', 62000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (107, 2, 'Diana', 'Blue', 'diana.blue@company.com', 68000.00);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5004, 'Internal Training', 'Pending', 1);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (4, 5004, 'Curriculum Setup', '2024-02-01');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (9004, 2, 'Projector', 5);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating) VALUES (4, 106, '2023-12-22', 4);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (6, 106, 5004, 'Trainer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (7, 107, 5004, 'Assistant');
UPDATE departments SET budget = 250000.00 WHERE dept_id = 2;
UPDATE employees SET salary = 64000.00 WHERE emp_id = 106;
UPDATE projects SET status = 'Active' WHERE project_id = 5004;
UPDATE project_milestones SET completed = TRUE WHERE milestone_id = 3;
UPDATE department_resources SET asset_tag = 'R-200' WHERE resource_id = 9002;
UPDATE employee_performance SET comments = 'Exceeds expectations' WHERE performance_id = 4;
UPDATE project_assignments SET role_description = 'Lead Trainer' WHERE assignment_id = 6;
UPDATE departments SET location = 'Building A Annex' WHERE dept_id = 1;
UPDATE employees SET last_name = 'Brown-Smith' WHERE emp_id = 103;
UPDATE projects SET project_name = 'Corporate Training' WHERE project_id = 5004;
UPDATE project_milestones SET priority_score = 10 WHERE milestone_id = 4;
UPDATE department_resources SET quantity = 15 WHERE resource_id = 9004;
UPDATE employee_performance SET rating = 5 WHERE performance_id = 4;
UPDATE project_assignments SET role_description = 'Logistics Lead' WHERE assignment_id = 7;
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (108, 1, 'Edward', 'Gray', 'edward.gray@company.com', 78000.00);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5005, 'Security Audit', 'Active', 5);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (5, 5005, 'Vulnerability Scan', '2024-04-01');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (9005, 1, 'Security Key', 10);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating) VALUES (5, 108, '2024-01-05', 4);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (8, 108, 5005, 'Lead Auditor');
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE employees SET email = 'e.gray@company.com' WHERE emp_id = 108;
UPDATE projects SET status = 'In Progress' WHERE project_id = 5005;
UPDATE project_milestones SET priority_score = 8 WHERE milestone_id = 5;
UPDATE department_resources SET asset_tag = 'S-001' WHERE resource_id = 9005;
UPDATE employee_performance SET comments = 'Very diligent' WHERE performance_id = 5;
UPDATE project_assignments SET role_description = 'Senior Security Auditor' WHERE assignment_id = 8;
UPDATE departments SET dept_name = 'Advanced Engineering' WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET priority_level = 5 WHERE project_id = 5005;
UPDATE project_milestones SET completed = FALSE WHERE milestone_id = 4;
UPDATE department_resources SET quantity = 20 WHERE resource_id = 9005;
UPDATE employee_performance SET rating = 5 WHERE performance_id = 5;
UPDATE project_assignments SET role_description = 'Security Analyst' WHERE assignment_id = 8;
UPDATE departments SET location = 'North Wing' WHERE dept_id = 1;
UPDATE employees SET active_status = TRUE WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 5001;
UPDATE project_milestones SET due_date = '2024-07-01' WHERE milestone_id = 2;
UPDATE department_resources SET asset_tag = 'C-002' WHERE resource_id = 9003;
UPDATE employee_performance SET comments = 'Great work on cloud project' WHERE performance_id = 2;
UPDATE project_assignments SET role_description = 'Cloud Lead' WHERE assignment_id = 1;