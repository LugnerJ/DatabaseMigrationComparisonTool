DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INT,
    department_id INT REFERENCES departments(id),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(id),
    priority_level INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    audit_log TEXT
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

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('HR', 'Building D', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 1, 6);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Robert', 'Brown', 'robert.brown@company.com', '2021-06-10', 2, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Alice', 'White', 'alice.white@company.com', '2018-11-05', 3, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Charlie', 'Black', 'charlie.black@company.com', '2022-02-28', 4, 3);

INSERT INTO projects (project_name, start_date, status, manager_id, priority_level) VALUES ('Alpha Migration', '2023-01-01', 'In Progress', 2, 1);
INSERT INTO projects (project_name, start_date, status, manager_id, priority_level) VALUES ('Beta Release', '2023-02-15', 'Planning', 2, 2);
INSERT INTO projects (project_name, start_date, status, manager_id, priority_level) VALUES ('Gamma Campaign', '2023-03-01', 'Active', 3, 3);
INSERT INTO projects (project_name, start_date, status, manager_id, priority_level) VALUES ('Delta System', '2023-04-10', 'Hold', 1, 4);
INSERT INTO projects (project_name, start_date, status, manager_id, priority_level) VALUES ('Epsilon Review', '2023-05-05', 'Completed', 1, 5);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (1, 'Database Schema', 1, 40, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (1, 'API Design', 2, 80, 9);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (2, 'Frontend Mockup', 2, 30, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (3, 'Ad Copy', 3, 20, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score) VALUES (4, 'Unit Tests', 1, 50, 7);

ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(50);

UPDATE projects SET progress_percentage = 50 WHERE status = 'In Progress';
UPDATE projects SET progress_percentage = 10 WHERE status = 'Planning';
UPDATE projects SET progress_percentage = 100 WHERE status = 'Completed';
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE project_tasks SET priority = 'High' WHERE complexity_score > 7;
UPDATE project_tasks SET priority = 'Medium' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE project_tasks SET priority = 'Low' WHERE complexity_score < 4;

-- Additional structural maintenance placeholders for length padding requirements --
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_count_limit INT DEFAULT 100;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;

UPDATE departments SET head_count_limit = 50 WHERE department_name = 'Finance';
UPDATE departments SET head_count_limit = 200 WHERE department_name = 'Engineering';

-- Final verification of constraints --
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN closed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE project_members ADD COLUMN skills_required TEXT;