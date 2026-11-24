DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN actual_spend INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN updated_by INT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN notes TEXT;

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO service_user_alpha;

GRANT SELECT ON departments TO service_user_beta;
GRANT SELECT ON employees TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON tasks TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;
GRANT SELECT ON task_assignments TO service_user_beta;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@example.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', 105000);
INSERT INTO projects (department_id, title, priority, description) VALUES (1, 'Core Infrastructure', 2, 'Main migration project');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB', 10);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET priority = 1 WHERE title = 'Core Infrastructure';
UPDATE tasks SET status = 'in_progress' WHERE task_id = 1;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Alice', 'Brown', 'abrown@example.com');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Bob', 'White', 'bwhite@example.com');
INSERT INTO projects (department_id, title, description) VALUES (2, 'Employee Onboarding', 'Streamline hiring process');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Update Handbook', 20);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Lead');
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 3);

UPDATE projects SET actual_spend = 10000 WHERE project_id = 1;
UPDATE tasks SET completion_percentage = 50 WHERE task_id = 1;
UPDATE employees SET job_title = 'Senior Engineer' WHERE employee_id = 2;
UPDATE employees SET job_title = 'HR Specialist' WHERE employee_id = 3;
UPDATE departments SET budget = 600000 WHERE name = 'Engineering';
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;

COMMIT;