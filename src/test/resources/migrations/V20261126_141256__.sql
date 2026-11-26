DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(100),
    acquisition_date DATE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Austin', 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 105000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2019-11-10', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Alice', 'Williams', 'alice.williams@corp.com', '2022-06-01', 3, 85000.00);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Data Warehouse', '2023-02-01', 'Active');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Project Manager');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Very good technical skills');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-12-01', 4, 'Solid contribution to project management');
INSERT INTO department_resources (department_id, resource_name, acquisition_date) VALUES (1, 'Server Rack A', '2023-05-10');
INSERT INTO department_resources (department_id, resource_name, acquisition_date) VALUES (1, 'High Speed Switch', '2023-05-12');
INSERT INTO department_resources (department_id, resource_name, acquisition_date) VALUES (2, 'Design Software License', '2023-06-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN maintenance_due_date DATE;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE department_resources ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN hr_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE employee_performance ADD COLUMN goals_for_next_period TEXT;
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN deadline_extension_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10,2);
ALTER TABLE employee_performance ADD COLUMN mentor_id INTEGER;
ALTER TABLE department_resources ADD COLUMN purchase_price NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE employee_performance ADD COLUMN meeting_minutes_url VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN location_room_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE department_resources ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE departments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN final_status VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5,2);