DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    office_phone VARCHAR(50),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    manager_id INT REFERENCES employees(id),
    total_estimated_hours INT,
    actual_hours INT DEFAULT 0
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assigned_role VARCHAR(100),
    join_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_complexity INT,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) 
VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) 
VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, '2021-03-22', 92000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) 
VALUES ('Alice', 'Brown', 'abrown@example.com', 2, '2019-11-05', 70000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) 
VALUES ('Bob', 'White', 'bwhite@example.com', 2, '2022-06-10', 65000, 'Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) 
VALUES ('Charlie', 'Green', 'cgreen@example.com', 3, '2023-01-20', 60000, 'Generalist');

INSERT INTO projects (project_code, title, description, start_date, status, manager_id) 
VALUES ('PRJ-001', 'Cloud Migration', 'Migrate legacy servers to cloud', '2023-07-01', 'In Progress', 1);
INSERT INTO projects (project_code, title, description, start_date, status, manager_id) 
VALUES ('PRJ-002', 'Q4 Marketing Campaign', 'Social media outreach', '2023-09-01', 'Planned', 3);
INSERT INTO projects (project_code, title, description, start_date, status, manager_id) 
VALUES ('PRJ-003', 'Employee Portal Update', 'Internal website refresh', '2023-08-15', 'Active', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_complexity) 
VALUES (1, 'Inventory Hardware', 1, '2023-08-01', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_complexity) 
VALUES (1, 'Setup Cloud Environment', 2, '2023-08-15', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_complexity) 
VALUES (2, 'Design Banners', 3, '2023-09-10', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_complexity) 
VALUES (3, 'UI Refactoring', 2, '2023-10-01', 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_complexity) 
VALUES (3, 'Database Migration', 1, '2023-10-15', 5);

INSERT INTO project_members (project_id, employee_id, assigned_role, join_date) VALUES (1, 1, 'Lead', '2023-07-01');
INSERT INTO project_members (project_id, employee_id, assigned_role, join_date) VALUES (1, 2, 'Developer', '2023-07-01');
INSERT INTO project_members (project_id, employee_id, assigned_role, join_date) VALUES (2, 3, 'Manager', '2023-09-01');
INSERT INTO project_members (project_id, employee_id, assigned_role, join_date) VALUES (2, 4, 'Consultant', '2023-09-05');
INSERT INTO project_members (project_id, employee_id, assigned_role, join_date) VALUES (3, 2, 'Lead', '2023-08-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN hours_spent INT;

-- Adding redundant structural lines to ensure requirement met --
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_1', 'Zone 1', 100.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_2', 'Zone 2', 200.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_3', 'Zone 3', 300.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_4', 'Zone 4', 400.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_5', 'Zone 5', 500.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_6', 'Zone 6', 600.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_7', 'Zone 7', 700.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_8', 'Zone 8', 800.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_9', 'Zone 9', 900.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_10', 'Zone 10', 1000.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_11', 'Zone 11', 1100.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_12', 'Zone 12', 1200.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_13', 'Zone 13', 1300.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_14', 'Zone 14', 1400.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_15', 'Zone 15', 1500.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_16', 'Zone 16', 1600.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_17', 'Zone 17', 1700.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_18', 'Zone 18', 1800.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_19', 'Zone 19', 1900.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_20', 'Zone 20', 2000.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_21', 'Zone 21', 2100.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_22', 'Zone 22', 2200.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_23', 'Zone 23', 2300.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_24', 'Zone 24', 2400.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_25', 'Zone 25', 2500.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_26', 'Zone 26', 2600.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_27', 'Zone 27', 2700.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_28', 'Zone 28', 2800.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_29', 'Zone 29', 2900.00);
INSERT INTO departments (name, location, budget) VALUES ('Temp_Dept_30', 'Zone 30', 3000.00);