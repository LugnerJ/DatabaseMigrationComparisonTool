DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_plans;
DROP TABLE IF EXISTS final_staff;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    supervisor VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE final_staff (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 50000,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    m_name VARCHAR(50) DEFAULT 'N/A',
    office_phone VARCHAR(20) DEFAULT 'N/A',
    seniority_level INTEGER NOT NULL DEFAULT 1,
    rating INTEGER NOT NULL DEFAULT 5
);

CREATE TABLE project_plans (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES final_staff(emp_id),
    priority_level INTEGER,
    status_code INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_plans(project_id),
    name VARCHAR(150) NOT NULL,
    priority INTEGER DEFAULT 1,
    state VARCHAR(20),
    estimated_hours INTEGER,
    due_date DATE
);

CREATE TABLE assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES final_staff(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours INTEGER,
    assigned_date TIMESTAMP,
    role_description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON final_staff TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_plans TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON final_staff TO developer_user;
GRANT SELECT ON project_plans TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON assignments TO developer_user;

INSERT INTO departments (dept_id, name, location, budget, supervisor) VALUES (1, 'Engineering', 'Building A', 500000.00, 'Director');
INSERT INTO final_staff (emp_id, first_name, last_name, email, dept_id, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO project_plans (project_id, project_name, manager_id) VALUES (101, 'Cloud Migration', 1);
INSERT INTO tasks (task_id, project_id, name) VALUES (5, 101, 'Testing');
INSERT INTO assignments (assignment_id, emp_id, task_id, hours) VALUES (100, 1, 5, 5)