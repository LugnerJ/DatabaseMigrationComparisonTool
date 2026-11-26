DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER DEFAULT 1,
    salary_grade INTEGER DEFAULT 1,
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    floor_number INTEGER DEFAULT 1,
    building_code VARCHAR(10),
    max_capacity INTEGER
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    linkedin_url VARCHAR(500),
    github_handle VARCHAR(100),
    office_location VARCHAR(100),
    preferred_language VARCHAR(50) DEFAULT 'English',
    timezone VARCHAR(50) DEFAULT 'UTC',
    security_clearance_level INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 3,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    deadline_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employee_profiles TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN current_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_profiles ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;
INSERT INTO departments (dept_name, floor_number, building_code, max_capacity, budget_code) VALUES ('Engineering', 2, 'B1', 50, 'BUD-001');
INSERT INTO departments (dept_name, floor_number, building_code, max_capacity, budget_code) VALUES ('Marketing', 3, 'B2', 30, 'BUD-002');
INSERT INTO employees (first_name, last_name, email, department_id, internal_rank) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, internal_rank) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, 4);
INSERT INTO project_tasks (title, description, priority_level, project_code) VALUES ('Database Migration', 'Migration of legacy data', 1, 'PRJ-99');
INSERT INTO project_tasks (title, description, priority_level, project_code) VALUES ('Frontend Redesign', 'Refactoring UI components', 2, 'PRJ-100');
INSERT INTO employee_profiles (employee_id, bio, office_location, security_clearance_level) VALUES (1, 'Lead Database Engineer', 'Room 101', 3);
INSERT INTO employee_profiles (employee_id, bio, office_location, security_clearance_level) VALUES (2, 'Marketing Strategy Specialist', 'Room 205', 1);
INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (1, 1, 'Technical Lead', TRUE);
INSERT INTO project_assignments (employee_id, task_id, role_description, is_lead) VALUES (2, 2, 'Content Strategy', TRUE);