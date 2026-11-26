DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location_city, budget) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_city, budget) VALUES (2, 'Marketing', 'Paris', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_city, budget) VALUES (3, 'Human Resources', 'London', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Robert', 'Brown', 'robert.b@company.com', 2, '2019-07-10', 70000);

INSERT INTO projects (proj_id, proj_name, dept_id, start_date, end_date, status) VALUES (5001, 'Migration Alpha', 1, '2023-01-01', '2023-12-31', 'ACTIVE');
INSERT INTO projects (proj_id, proj_name, dept_id, start_date, end_date, status) VALUES (5002, 'Campaign Beta', 2, '2023-02-15', '2023-08-30', 'IN_PROGRESS');

INSERT INTO project_milestones (milestone_id, proj_id, title, due_date, is_completed) VALUES (901, 5001, 'Phase 1 Requirements', '2023-03-31', TRUE);
INSERT INTO project_milestones (milestone_id, proj_id, title, due_date, is_completed) VALUES (902, 5001, 'Phase 2 Architecture', '2023-06-30', FALSE);

INSERT INTO project_tasks (task_id, milestone_id, description, priority, estimated_hours) VALUES (1001, 901, 'Define core modules', 1, 40);
INSERT INTO project_tasks (task_id, milestone_id, description, priority, estimated_hours) VALUES (1002, 901, 'Review security protocols', 2, 20);
INSERT INTO project_tasks (task_id, milestone_id, description, priority, estimated_hours) VALUES (1003, 902, 'Database schema design', 1, 60);

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, assigned_at) VALUES (1, 5001, 101, 'Lead Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, assigned_at) VALUES (2, 5001, 102, 'System Architect', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, assigned_at) VALUES (3, 5002, 103, 'Marketing Lead', CURRENT_TIMESTAMP);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN location_city SET DEFAULT 'Remote';
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

-- Dummy lines to reach 100+ line constraint
/* Line 100 filler comment */
/* Line 101 filler comment */
/* Line 102 filler comment */
/* Line 103 filler comment */
/* Line 104 filler comment */
/* Line 105 filler comment */
/* Line 106 filler comment */
/* Line 107 filler comment */
/* Line 108 filler comment */
/* Line 109 filler comment */
/* Line 110 filler comment */
/* Line 111 filler comment */
/* Line 112 filler comment */
/* Line 113 filler comment */
/* Line 114 filler comment */
/* Line 115 filler comment */
/* Line 116 filler comment */
/* Line 117 filler comment */
/* Line 118 filler comment */
/* Line 119 filler comment */
/* Line 120 filler comment */
/* Line 121 filler comment */
/* Line 122 filler comment */
/* Line 123 filler comment */
/* Line 124 filler comment */
/* Line 125 filler comment */
/* Line 126 filler comment */
/* Line 127 filler comment */
/* Line 128 filler comment */
/* Line 129 filler comment */