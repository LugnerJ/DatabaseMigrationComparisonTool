DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    budget_allocated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER,
    priority_level INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending',
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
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
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 80000);
INSERT INTO projects (project_id, project_name, description, start_date, department_id, budget_allocated) VALUES (501, 'Migration V1', 'Database migration project', '2023-01-01', 1, 100000);
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned) VALUES (1, 501, 101, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level) VALUES (1001, 501, 'Setup environment', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level) VALUES (1002, 501, 'Data cleanup', 101, 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

COMMENT ON TABLE employees IS 'Table storing core employee data';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE project_tasks IS 'Individual tasks for project tracking';
COMMENT ON TABLE departments IS 'Company divisions structure';

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (200, 'Charlie', 'Brown', 'charlie@company.com', '2023-06-01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (201, 'Diana', 'Prince', 'diana@company.com', '2023-07-10');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (202, 'Edward', 'Norton', 'edward@company.com', '2023-08-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (203, 'Fiona', 'Gallagher', 'fiona@company.com', '2023-09-01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (204, 'George', 'Michael', 'george@company.com', '2023-09-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (205, 'Hannah', 'Abbott', 'hannah@company.com', '2023-10-01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (206, 'Ian', 'Malcolm', 'ian@company.com', '2023-10-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (207, 'Jack', 'Sparrow', 'jack@company.com', '2023-11-01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (208, 'Kelly', 'Kapowski', 'kelly@company.com', '2023-11-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (209, 'Liam', 'Neeson', 'liam@company.com', '2023-12-01');