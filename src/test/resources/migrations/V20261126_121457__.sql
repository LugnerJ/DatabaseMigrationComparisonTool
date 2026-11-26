DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_of_experience INT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id),
    completion_percentage INT,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    hours_allocated INT,
    start_date DATE
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN last_modified_by INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-15', 82000.00);
INSERT INTO departments (department_id, dept_name, manager_id, location_code, budget_limit) VALUES (10, 'Engineering', 1, 'NYC-01', 500000.00);
INSERT INTO departments (department_id, dept_name, manager_id, location_code, budget_limit) VALUES (20, 'Marketing', 2, 'SFO-02', 300000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (100, 'Migration Cloud', '2023-01-01', '2023-12-31', 10, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (101, 'Brand Revamp', '2023-05-01', '2023-11-01', 20, 2, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, assigned_to, completion_percentage, is_completed) VALUES (1001, 100, 'Setup Database', '2023-02-01', 1, 100, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, assigned_to, completion_percentage, is_completed) VALUES (1002, 100, 'API Development', '2023-03-01', 1, 50, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, assigned_to, completion_percentage, is_completed) VALUES (2001, 101, 'Market Research', '2023-06-01', 2, 80, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated, start_date) VALUES (1, 100, 1, 'Lead Developer', 1000, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated, start_date) VALUES (2, 101, 2, 'Marketing Lead', 500, '2023-05-01');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 10;
UPDATE projects SET status = 'Completed' WHERE project_id = 100 AND status = 'In Progress';
UPDATE project_tasks SET completion_percentage = 100, is_completed = TRUE WHERE task_id = 1002;
UPDATE departments SET budget_limit = budget_limit + 50000 WHERE department_id = 20;
UPDATE employees SET is_active = FALSE WHERE employee_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 101;
UPDATE project_tasks SET actual_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 1002;
UPDATE employee_profiles SET years_of_experience = 10 WHERE profile_id = 1;
UPDATE employee_profiles SET years_of_experience = 8 WHERE profile_id = 2;
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (1, 1, 'Senior Developer', ARRAY['Java', 'SQL', 'Python'], 10);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (2, 2, 'Marketing Specialist', ARRAY['SEO', 'Ads', 'Content'], 8);
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN employee_id TO id;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN priority_level TO importance;
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;
ALTER TABLE project_assignments RENAME COLUMN role_name TO position;
ALTER TABLE project_assignments RENAME COLUMN hours_allocated TO hours;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO est_hours;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO act_hours;
ALTER TABLE staff_members RENAME COLUMN is_active TO status_active;
ALTER TABLE staff_members RENAME COLUMN hire_date TO joined_on;
ALTER TABLE staff_members RENAME COLUMN salary TO pay_rate;
ALTER TABLE departments RENAME COLUMN location_code TO building;
ALTER TABLE departments RENAME COLUMN budget_limit TO budget;