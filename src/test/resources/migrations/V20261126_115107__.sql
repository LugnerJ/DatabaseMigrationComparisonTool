DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    floor_number INT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_id INT REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE dev_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT dev_role TO junior_dev;

INSERT INTO office_locations (name, city, floor_number) VALUES ('HQ', 'New York', 1);
INSERT INTO office_locations (name, city, floor_number) VALUES ('Branch A', 'London', 2);
INSERT INTO office_locations (name, city, floor_number) VALUES ('Branch B', 'Tokyo', 3);
INSERT INTO office_locations (name, city, floor_number) VALUES ('Branch C', 'Berlin', 4);
INSERT INTO office_locations (name, city, floor_number) VALUES ('Branch D', 'Paris', 5);

INSERT INTO departments (name, location_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (name, location_id, budget) VALUES ('Sales', 2, 250000.00);
INSERT INTO departments (name, location_id, budget) VALUES ('Marketing', 3, 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-02-15', 1, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', '2019-11-20', 2, 'active');

INSERT INTO projects (name, start_date, end_date, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (name, start_date, end_date, department_id) VALUES ('Global Sales Expansion', '2023-03-01', '2024-03-01', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date, completed) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 1, 1, '2023-06-01', TRUE);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date, completed) VALUES (1, 'Database Migration', 'Move data to RDS', 1, 2, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'SAL01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT01' WHERE department_id = 3;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, UPDATE(completed) ON project_tasks TO junior_dev;

COMMENT ON TABLE employees IS 'Stores core company employee data';
COMMENT ON TABLE projects IS 'Tracks internal project timelines';
COMMENT ON COLUMN project_tasks.priority IS '1 = High, 2 = Medium, 3 = Low';