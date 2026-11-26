DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE department_employees (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    role_title VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    total_budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    contribution_percentage REAL,
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours REAL,
    actual_hours REAL,
    priority_weight INTEGER,
    notes TEXT,
    last_updated TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 75000, TRUE, CURRENT_TIMESTAMP, NULL, '1990-05-15', 101);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 82000, TRUE, CURRENT_TIMESTAMP, NULL, '1988-11-20', 102);
INSERT INTO employees VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2019-07-22', 68000, TRUE, CURRENT_TIMESTAMP, NULL, '1992-02-10', 101);
INSERT INTO employees VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-09-01', 95000, TRUE, CURRENT_TIMESTAMP, NULL, '1985-04-30', 103);
INSERT INTO employees VALUES (5, 'Edward', 'Norton', 'edward@company.com', '2023-01-10', 71000, TRUE, CURRENT_TIMESTAMP, NULL, '1995-12-05', 102);
INSERT INTO departments VALUES (101, 'Engineering', 'Building A', 500000, 1, 'Core software development', 50);
INSERT INTO departments VALUES (102, 'Marketing', 'Building B', 250000, 2, 'Brand promotion and sales', 30);
INSERT INTO departments VALUES (103, 'Research', 'Lab 1', 1000000, 4, 'Future technology R&D', 20);
INSERT INTO projects VALUES (501, 'Alpha Integration', '2023-01-01', '2023-12-31', 1, 'Active', 150000, 101, 'Technical', 1);
INSERT INTO projects VALUES (502, 'Beta Launch', '2023-06-01', '2024-06-01', 2, 'Planning', 80000, 102, 'Marketing', 2);
INSERT INTO project_tasks VALUES (1001, 501, 'Setup DB', 1, '2023-02-01', FALSE, 40, 35, 5, 'Clean installation', CURRENT_TIMESTAMP, 3);
INSERT INTO project_tasks VALUES (1002, 501, 'API Design', 3, '2023-03-01', FALSE, 80, 0, 8, 'RESTful endpoints', CURRENT_TIMESTAMP, 7);
INSERT INTO project_tasks VALUES (1003, 502, 'Market Research', 5, '2023-07-01', FALSE, 120, 0, 4, 'Survey analytics', CURRENT_TIMESTAMP, 5);
INSERT INTO project_tasks VALUES (1004, 501, 'Testing phase', 1, '2023-11-01', FALSE, 60, 0, 9, 'QA regression', CURRENT_TIMESTAMP, 9);
INSERT INTO project_tasks VALUES (1005, 502, 'Ad Campaign', 2, '2023-12-01', FALSE, 200, 0, 6, 'Digital media buy', CURRENT_TIMESTAMP, 6);