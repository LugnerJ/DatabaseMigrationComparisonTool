DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email_address VARCHAR(255),
    hire_date DATE,
    salary_level INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role_name VARCHAR(50)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT, INSERT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (4, 'Finance', 'Boston', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (5, 'Sales', 'Seattle', 400000.00);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary_level) VALUES (101, 'Alice', 'Smith', 1, 'asmith@corp.com', '2020-01-15', 5);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary_level) VALUES (102, 'Bob', 'Jones', 1, 'bjones@corp.com', '2021-03-22', 4);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary_level) VALUES (103, 'Charlie', 'Brown', 2, 'cbrown@corp.com', '2019-11-05', 3);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary_level) VALUES (104, 'Diana', 'Prince', 3, 'dprince@corp.com', '2022-07-19', 4);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary_level) VALUES (105, 'Edward', 'Norton', 5, 'enorton@corp.com', '2023-02-10', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id, is_confidential) VALUES (1, 'Database Migration', '2024-01-01', '2024-12-31', 1, 1, FALSE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id, is_confidential) VALUES (2, 'Brand Campaign', '2024-02-01', '2024-06-01', 2, 2, FALSE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id, is_confidential) VALUES (3, 'Policy Audit', '2024-03-01', '2024-09-01', 3, 3, TRUE);
INSERT INTO project_milestones (milestone_id, project_id, description, deadline, is_completed) VALUES (1, 1, 'Architecture Design', '2024-03-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, description, deadline, is_completed) VALUES (2, 1, 'Data Migration', '2024-06-01', FALSE);
INSERT INTO project_milestones (milestone_id, project_id, description, deadline, is_completed) VALUES (3, 2, 'Concept Finalization', '2024-04-01', TRUE);
INSERT INTO project_tasks (task_id, milestone_id, task_description, estimated_hours, actual_hours) VALUES (1, 1, 'Create Schema', 20, 22);
INSERT INTO project_tasks (task_id, milestone_id, task_description, estimated_hours, actual_hours) VALUES (2, 1, 'Define Indexes', 15, 12);
INSERT INTO project_tasks (task_id, milestone_id, task_description, estimated_hours, actual_hours) VALUES (3, 2, 'Run ETL', 100, 40);
INSERT INTO project_tasks (task_id, milestone_id, task_description, estimated_hours, actual_hours) VALUES (4, 3, 'Graphic Design', 50, 45);
INSERT INTO project_tasks (task_id, milestone_id, task_description, estimated_hours, actual_hours) VALUES (5, 3, 'Social Media Setup', 30, 10);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (1, 101, 1, '2024-01-10', 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (2, 102, 2, '2024-01-15', 'Backend Dev');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (3, 101, 3, '2024-03-10', 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (4, 103, 4, '2024-02-10', 'Designer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (5, 103, 5, '2024-02-15', 'Coordinator');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_milestones ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'FIN-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SLS-05' WHERE dept_id = 5;
UPDATE projects SET budget_total = 100000.00, progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET budget_total = 50000.00, progress_percentage = 80 WHERE project_id = 2;
UPDATE projects SET budget_total = 20000.00, progress_percentage = 10 WHERE project_id = 3;
UPDATE project_milestones SET status_code = 'DONE' WHERE is_completed = TRUE;
UPDATE project_milestones SET status_code = 'PEND' WHERE is_completed = FALSE;
UPDATE project_tasks SET due_date = '2024-12-01';
UPDATE project_tasks SET is_flagged = TRUE WHERE actual_hours > estimated_hours;
UPDATE project_assignments SET hours_logged = 0;
ALTER TABLE employee_details DROP COLUMN middle_name;
ALTER TABLE employee_details DROP COLUMN phone_number;
ALTER TABLE departments DROP COLUMN active;
CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_proj_assigned_dept ON projects(assigned_dept_id);
CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_task_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_employee_name ON employee_details(last_name, first_name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_assignment_role ON project_assignments(role_name);
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO est_h;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO act_h;
ALTER TABLE project_tasks RENAME COLUMN est_h TO estimated_hours;
ALTER TABLE project_tasks RENAME COLUMN act_h TO actual_hours;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE employee_details ADD COLUMN manager_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employee_details(emp_id);
UPDATE projects SET manager_id = 101 WHERE project_id = 1;
UPDATE projects SET manager_id = 103 WHERE project_id = 2;
UPDATE projects SET manager_id = 104 WHERE project_id = 3;
UPDATE departments SET department_head_id = 101 WHERE dept_id = 1;
UPDATE departments SET department_head_id = 103 WHERE dept_id = 2;
UPDATE employee_details SET manager_id = 101 WHERE emp_id = 102;
UPDATE project_tasks SET assignee_id = 101 WHERE task_id = 1;
UPDATE project_tasks SET assignee_id = 102 WHERE task_id = 2;
UPDATE project_tasks SET assignee_id = 103 WHERE task_id = 4;
UPDATE project_tasks SET assignee_id = 105 WHERE task_id = 5;
UPDATE project_assignments SET approved_by = 101 WHERE assignment_id = 1;
UPDATE project_assignments SET approved_by = 101 WHERE assignment_id = 2;
UPDATE project_assignments SET approved_by = 101 WHERE assignment_id = 3;
UPDATE project_assignments SET approved_by = 103 WHERE assignment_id = 4;
UPDATE project_assignments SET approved_by = 103 WHERE assignment_id = 5;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN tech_stack_id INTEGER;
ALTER TABLE employee_details ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE projects DROP COLUMN client_name;
ALTER TABLE projects DROP COLUMN client_contact;
ALTER TABLE departments DROP COLUMN region_code;
ALTER TABLE employee_details DROP COLUMN certification_count;
ALTER TABLE project_tasks DROP COLUMN complexity_score;
ALTER TABLE projects DROP COLUMN tech_stack_id;
VACUUM ANALYZE;