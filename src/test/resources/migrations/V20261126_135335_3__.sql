DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    progress_percentage INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    join_date DATE,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE company_meta (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value VARCHAR(255),
    updated_at TIMESTAMP
);

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO project_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO project_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO project_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO project_admin;
GRANT ALL PRIVILEGES ON TABLE company_meta TO project_admin;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 1000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 3000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'IT', 'Building A', 4000000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, 1, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2019-03-15', 75000.00, 2, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2021-06-20', 65000.00, 1, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@company.com', '2018-11-05', 95000.00, 5, TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 'edward@company.com', '2022-02-12', 55000.00, 3, TRUE);

INSERT INTO projects VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 1, 101, 'In Progress');
INSERT INTO projects VALUES (2, 'Cloud Transition', '2023-06-01', '2024-06-01', 2, 104, 'Planned');
INSERT INTO projects VALUES (3, 'Social Campaign', '2023-07-01', '2023-09-01', 3, 102, 'Active');

INSERT INTO project_tasks VALUES (1, 1, 'Analyze legacy DB', 101, '2023-02-01 09:00:00', 5, 100);
INSERT INTO project_tasks VALUES (2, 1, 'Data Mapping', 103, '2023-03-01 09:00:00', 8, 50);
INSERT INTO project_tasks VALUES (3, 2, 'IAM Setup', 104, '2023-07-01 09:00:00', 9, 10);
INSERT INTO project_tasks VALUES (4, 3, 'Create Ad Copy', 102, '2023-07-15 17:00:00', 3, 25);
INSERT INTO project_tasks VALUES (5, 2, 'Network Config', 104, '2023-08-01 12:00:00', 7, 0);

INSERT INTO project_members VALUES (1, 101, 'Lead', '2023-01-01');
INSERT INTO project_members VALUES (1, 103, 'Developer', '2023-01-05');
INSERT INTO project_members VALUES (2, 104, 'Manager', '2023-06-01');
INSERT INTO project_members VALUES (3, 102, 'Lead', '2023-07-01');
INSERT INTO project_members VALUES (3, 105, 'Coordinator', '2023-07-02');

INSERT INTO company_meta VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_meta VALUES ('environment', 'production', CURRENT_TIMESTAMP);
INSERT INTO company_meta VALUES ('region', 'us-east-1', CURRENT_TIMESTAMP);
INSERT INTO company_meta VALUES ('maintenance', 'false', CURRENT_TIMESTAMP);
INSERT INTO company_meta VALUES ('log_level', 'info', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE company_meta ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;