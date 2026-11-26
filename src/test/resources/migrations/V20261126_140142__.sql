DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    address_line_1 VARCHAR(200),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1);
INSERT INTO employee_details (employee_id, address_line_1, city, zip_code, emergency_contact_phone) VALUES (1, '123 Main St', 'New York', '10001', '555-0101');
INSERT INTO employee_details (employee_id, address_line_1, city, zip_code, emergency_contact_phone) VALUES (2, '456 Oak Ave', 'Brooklyn', '11201', '555-0102');
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Brand Refresh', '2023-09-01', '2024-03-01', 2);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (1, 'Setup Kubernetes Cluster', 3, 120);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (1, 'Migrate Database', 3, 200);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (2, 'Design Logo', 2, 40);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 2, 'Creative Director');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building E', 400000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building F', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building G', 600000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building H', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Customer Support', 'Building I', 120000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Logistics', 'Building J', 180000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.b@company.com', '2022-05-10', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'White', 'bob.w@company.com', '2022-06-15', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Green', 'charlie.g@company.com', '2022-07-20', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('David', 'Black', 'david.b@company.com', '2022-08-25', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Eve', 'Yellow', 'eve.y@company.com', '2022-09-30', 6);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Frank', 'Gray', 'frank.g@company.com', '2022-10-05', 7);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Grace', 'Blue', 'grace.b@company.com', '2022-11-10', 8);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Hank', 'Purple', 'hank.p@company.com', '2022-12-15', 9);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Ivy', 'Orange', 'ivy.o@company.com', '2023-01-20', 10);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Audit Q1', '2024-01-01', '2024-04-01', 3);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Market Expansion', '2024-02-01', '2025-02-01', 4);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Supply Chain Fix', '2024-03-01', '2024-09-01', 5);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (3, 'Compliance Review', 1, 80);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (3, 'Financial Reporting', 1, 100);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (4, 'New Region Analysis', 2, 160);
INSERT INTO project_tasks (project_id, description, priority, estimated_hours) VALUES (5, 'Warehouse Optimization', 3, 240);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 3, 'Auditor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 4, 'Analyst');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 5, 'Coordinator');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (6, 3, 'Legal Consultant');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (7, 4, 'Support Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (8, 5, 'Logistics Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (9, 3, 'Admin');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (10, 4, 'Sales Agent');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (11, 5, 'Tech Support');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 3, 'System Owner');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 4, 'Technical Advisor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 5, 'Financial Auditor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 3, 'HR Advisor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 4, 'Legal Reviewer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (6, 5, 'Operations Reviewer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (7, 3, 'Support Reviewer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (8, 4, 'Logistics Advisor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (9, 5, 'Admin Reviewer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (10, 3, 'Sales Reviewer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (11, 4, 'Support Advisor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 5, 'Executive Sponsor');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 3, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 4, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 5, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 3, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (6, 4, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (7, 5, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (8, 3, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (9, 4, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (10, 5, 'Project Member');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (11, 3, 'Project Member')