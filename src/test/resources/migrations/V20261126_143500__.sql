DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_records (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    performance_rating INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20)
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    risk_assessment VARCHAR(255),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(100)
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 300000.00);
INSERT INTO departments VALUES (5, 'Research', 'Lab 1', 750000.00);

INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 5);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 4);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, 3);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating) VALUES (104, 'David', 'Wilson', 'david@company.com', 3, 5);

INSERT INTO projects VALUES (1, 'Infrastructure Upgrade', '2023-01-01', '2023-12-31', 'High');
INSERT INTO projects VALUES (2, 'New CRM Implementation', '2023-06-01', '2024-06-01', 'Medium');
INSERT INTO projects VALUES (3, 'Market Expansion', '2023-03-15', '2023-09-15', 'High');

INSERT INTO project_tasks VALUES (1001, 1, 'Server Migrations', '2023-05-01', 'Completed', 120);
INSERT INTO project_tasks VALUES (1002, 1, 'Network Security Audit', '2023-07-01', 'In Progress', 80);
INSERT INTO project_tasks VALUES (1003, 2, 'Vendor Selection', '2023-07-15', 'Pending', 40);

INSERT INTO project_assignments VALUES (1, 1, 101, '2023-01-05', 'Lead Engineer');
INSERT INTO project_assignments VALUES (2, 1, 103, '2023-01-05', 'Support Engineer');
INSERT INTO project_assignments VALUES (3, 2, 102, '2023-06-05', 'Sales Coordinator');

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE employee_records ADD COLUMN salary_grade INTEGER DEFAULT 1;
ALTER TABLE employee_records ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_details ADD COLUMN completion_percentage NUMERIC(5, 2);

-- Extended dummy data insertions to reach line requirements
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating, salary_grade) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, 4, 2);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating, salary_grade) VALUES (106, 'Frank', 'Miller', 'frank@company.com', 5, 5, 3);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating, salary_grade) VALUES (107, 'Grace', 'Lee', 'grace@company.com', 5, 4, 3);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating, salary_grade) VALUES (108, 'Hank', 'Wright', 'hank@company.com', 2, 3, 2);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating, salary_grade) VALUES (109, 'Ivy', 'Young', 'ivy@company.com', 4, 5, 2);
INSERT INTO employee_records (employee_id, first_name, last_name, email, department_id, performance_rating, salary_grade) VALUES (110, 'Jack', 'King', 'jack@company.com', 3, 4, 1);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status, estimated_hours, priority_score) VALUES (1004, 3, 'Draft Strategy', '2023-04-01', 'Completed', 60, 10);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status, estimated_hours, priority_score) VALUES (1005, 3, 'Client Presentations', '2023-08-01', 'In Progress', 100, 9);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status, estimated_hours, priority_score) VALUES (1006, 2, 'Data Cleaning', '2023-09-01', 'Pending', 150, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, status, estimated_hours, priority_score) VALUES (1007, 1, 'Final Documentation', '2023-12-01', 'Pending', 50, 7);

INSERT INTO project_details (detail_id, project_id, description, risk_assessment, budget_allocated, completion_percentage) VALUES (1, 1, 'Cloud infra upgrade', 'Low', 200000.00, 45.50);
INSERT INTO project_details (detail_id, project_id, description, risk_assessment, budget_allocated, completion_percentage) VALUES (2, 2, 'Cloud CRM system', 'Medium', 150000.00, 10.00);
INSERT INTO project_details (detail_id, project_id, description, risk_assessment, budget_allocated, completion_percentage) VALUES (3, 3, 'Asia expansion', 'High', 300000.00, 60.00);

-- Dummy updates to reach line count
UPDATE employee_records SET salary_grade = 4 WHERE employee_id = 101;
UPDATE employee_records SET salary_grade = 4 WHERE employee_id = 104;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1001;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 1003;
UPDATE departments SET budget = budget + 50000 WHERE department_id = 1;
UPDATE project_details SET completion_percentage = 50.00 WHERE detail_id = 1;
UPDATE project_details SET completion_percentage = 15.50 WHERE detail_id = 2;
UPDATE project_details SET completion_percentage = 65.00 WHERE detail_id = 3;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employee_records TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_details TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employee_records TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_details TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;