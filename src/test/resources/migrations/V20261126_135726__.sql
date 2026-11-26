DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    established_date DATE,
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    internal_ref_number INTEGER UNIQUE
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    salary_level INTEGER,
    contract_type VARCHAR(50),
    years_of_experience INTEGER,
    security_clearance_level INTEGER,
    last_review_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    project_manager_id INTEGER,
    is_confidential BOOLEAN,
    project_phase VARCHAR(50),
    client_name VARCHAR(255),
    FOREIGN KEY (project_manager_id) REFERENCES employee_details(employee_id)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    hours_allocated_per_week INTEGER,
    join_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employee_details(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER,
    assigned_to_id INTEGER,
    is_blocked BOOLEAN,
    complexity_score INTEGER,
    notes TEXT,
    priority_weighting FLOAT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to_id) REFERENCES employee_details(employee_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, name, location, budget_code, established_date, head_of_department, internal_ref_number)
VALUES (1, 'Engineering', 'Building A', 'ENG-001', '2020-01-01', 'Alice Smith', 1001);

INSERT INTO employee_details (employee_id, full_name, email, hire_date, department_id, salary_level, contract_type, years_of_experience, security_clearance_level)
VALUES (101, 'John Doe', 'john.doe@company.com', '2021-05-15', 1, 5, 'Full-time', 5, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated, project_manager_id, is_confidential, project_phase, client_name)
VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 500000.00, 101, FALSE, 'Execution', 'External Client X');

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9001, 500, 'Define Architecture', '2023-02-01', 100, 101, FALSE, 8, 'Initial design phase', 0.95);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9002, 500, 'Implement Auth', '2023-03-01', 50, 101, FALSE, 7, 'Security focused task', 0.88);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9003, 500, 'Database Setup', '2023-04-01', 10, 101, TRUE, 9, 'Critical blocker on DB licensing', 0.99);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9004, 500, 'Frontend Integration', '2023-05-01', 0, 101, FALSE, 6, 'UI components layout', 0.75);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9005, 500, 'QA Testing', '2023-06-01', 0, 101, FALSE, 5, 'Unit and integration tests', 0.80);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9006, 500, 'Final Review', '2023-07-01', 0, 101, FALSE, 4, 'Management sign-off', 0.70);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9007, 500, 'Deployment', '2023-08-01', 0, 101, FALSE, 5, 'Cloud environment rollout', 0.90);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9008, 500, 'Post-Launch Monitor', '2023-09-01', 0, 101, FALSE, 3, 'Health checks', 0.60);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9009, 500, 'Documentation', '2023-10-01', 0, 101, FALSE, 2, 'Handover docs', 0.50);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, completion_percentage, assigned_to_id, is_blocked, complexity_score, notes, priority_weighting)
VALUES (9010, 500, 'User Training', '2023-11-01', 0, 101, FALSE, 4, 'Client workshops', 0.55);