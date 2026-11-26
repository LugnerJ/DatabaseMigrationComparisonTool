DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    grade_level INTEGER,
    performance_rating INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    estimated_hours INTEGER,
    total_cost INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE,
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    severity INTEGER,
    estimated_effort INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2000000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 1000000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 3000000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Research', 'Building E', 7000000, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 90000, 1, 5, 4, '555-0101');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2020-02-01', 85000, 1, 4, 5, '555-0102');
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2020-03-01', 75000, 2, 3, 3, '555-0103');
INSERT INTO employees VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2020-04-01', 95000, 4, 5, 5, '555-0104');
INSERT INTO employees VALUES (5, 'Edward', 'Norton', 'edward@company.com', '2020-05-01', 80000, 5, 4, 4, '555-0105');

INSERT INTO projects VALUES (1, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 'In Progress', 1, 1000, 50000);
INSERT INTO projects VALUES (2, 'Brand Refresh', 2, '2023-02-01', '2023-08-31', 'Planning', 2, 500, 20000);
INSERT INTO projects VALUES (3, 'Salary Review', 3, '2023-03-01', '2023-06-30', 'Completed', 3, 200, 5000);
INSERT INTO projects VALUES (4, 'Global Sales Expansion', 4, '2023-04-01', '2024-04-01', 'In Progress', 1, 2000, 100000);
INSERT INTO projects VALUES (5, 'Quantum Computing', 5, '2023-05-01', '2025-05-01', 'Planning', 1, 5000, 500000);

INSERT INTO project_tasks VALUES (1, 1, 'Setup environment', 1, '2023-02-01', TRUE, 1, 40);
INSERT INTO project_tasks VALUES (2, 1, 'Data migration', 2, '2023-03-01', FALSE, 2, 120);
INSERT INTO project_tasks VALUES (3, 2, 'Logo design', 3, '2023-04-01', FALSE, 2, 80);
INSERT INTO project_tasks VALUES (4, 4, 'Market analysis', 4, '2023-05-01', FALSE, 1, 160);
INSERT INTO project_tasks VALUES (5, 5, 'Literature review', 5, '2023-06-01', FALSE, 3, 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;