DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice Smith');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, 'Bob Jones');

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, TRUE, 'Senior Dev');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Roe', 'jroe@corp.com', '2021-03-22', 75000.00, TRUE, 'Junior Dev');
INSERT INTO employees VALUES (103, 2, 'Mike', 'Brown', 'mbrown@corp.com', '2019-11-10', 60000.00, TRUE, 'Analyst');

INSERT INTO projects VALUES (500, 1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'In Progress', 1, 100000.00);
INSERT INTO projects VALUES (501, 2, 'Ad Campaign', '2023-06-01', '2023-12-01', 'Planned', 2, 50000.00);

INSERT INTO project_tasks VALUES (1000, 500, 'Setup VPC', 40, 35, TRUE, 'Configure network infrastructure');
INSERT INTO project_tasks VALUES (1001, 500, 'Data Migration', 120, 0, FALSE, 'Move data to cloud storage');
INSERT INTO project_tasks VALUES (1002, 501, 'Market Research', 80, 20, FALSE, 'Study competitor ads');

INSERT INTO project_assignments VALUES (1, 500, 101, 'Lead', '2023-01-02');
INSERT INTO project_assignments VALUES (2, 500, 102, 'Developer', '2023-01-02');
INSERT INTO project_assignments VALUES (3, 501, 103, 'Coordinator', '2023-06-02');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;

-- Adding filler for length
COMMENT ON TABLE departments IS 'Stores organizational departments';
COMMENT ON TABLE employees IS 'Stores all company personnel';
COMMENT ON TABLE projects IS 'Stores active and future projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks per project';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to projects';

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;
GRANT USAGE ON SCHEMA public TO intern_user;