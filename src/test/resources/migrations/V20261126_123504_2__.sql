DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code VARCHAR(20)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INT,
    department_id INT REFERENCES departments(department_id),
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(100),
    hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    assigned_to INT REFERENCES employees(employee_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('HR', 'Building B', 'HR-001');
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Sales', 'Building C', 'SLS-001');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-15', 1, 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jsmith@example.com', '2019-05-20', 1, 95000.00, 'Lead Developer');

INSERT INTO projects (project_name, start_date, end_date, status, priority, department_id, description)
VALUES ('Migration Project', '2023-01-01', '2024-01-01', 'Active', 1, 1, 'Database migration to Postgres');

INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed)
VALUES (1, 'Schema Design', '2023-03-01', TRUE);

INSERT INTO project_tasks (project_id, task_name, is_urgent, assigned_to)
VALUES (1, 'Finalize SQL Scripts', TRUE, 1);

INSERT INTO employee_projects (employee_id, project_id, role_description, hours_allocated)
VALUES (1, 1, 'Backend Dev', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_estimate DECIMAL(15, 2);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_milestones ADD COLUMN note TEXT;
ALTER TABLE employee_projects ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(50);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(200);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employee_projects ALTER COLUMN role_description SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN budget_code SET DATA TYPE VARCHAR(50);
ALTER TABLE projects ALTER COLUMN internal_code SET DATA TYPE VARCHAR(20);
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);
ALTER TABLE employees ALTER COLUMN emergency_contact SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN cost_estimate SET DATA TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN manager_email SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN performance_rating SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN floor_number SET DEFAULT 1;
ALTER TABLE project_milestones ALTER COLUMN note SET DEFAULT '';
ALTER TABLE employee_projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN is_urgent SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_milestones ALTER COLUMN deadline SET DEFAULT CURRENT_DATE;
ALTER TABLE employee_projects ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE employee_projects ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN department_id SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_id SET DEFAULT nextval('departments_department_id_seq');
ALTER TABLE employees ALTER COLUMN employee_id SET DEFAULT nextval('employees_employee_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');
ALTER TABLE project_milestones ALTER COLUMN milestone_id SET DEFAULT nextval('project_milestones_milestone_id_seq');
ALTER TABLE employee_projects ALTER COLUMN assignment_id SET DEFAULT nextval('employee_projects_assignment_id_seq');
ALTER TABLE project_tasks ALTER COLUMN task_id SET DEFAULT nextval('project_tasks_task_id_seq');
ALTER TABLE departments OWNER TO application_user;
ALTER TABLE employees OWNER TO application_user;
ALTER TABLE projects OWNER TO application_user;
ALTER TABLE project_milestones OWNER TO application_user;
ALTER TABLE employee_projects OWNER TO application_user;
ALTER TABLE project_tasks OWNER TO application_user;