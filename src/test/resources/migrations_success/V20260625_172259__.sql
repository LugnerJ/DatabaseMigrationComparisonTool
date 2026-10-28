CREATE USER admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  department_id INT NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE
);
CREATE TABLE employee_projects (
  employee_id INT NOT NULL REFERENCES employees(id),
  project_id INT NOT NULL REFERENCES projects(id),
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  role VARCHAR(50) NOT NULL,
  PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  table_name VARCHAR(50) NOT NULL,
  operation VARCHAR(10) NOT NULL,
  user_name VARCHAR(50) NOT NULL,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  change_details TEXT
);
GRANT ALL PRIVILEGES ON TABLE departments, employees, projects, employee_projects TO admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments, employees, projects, employee_projects TO app_user;
GRANT SELECT ON TABLE departments, employees, projects, employee_projects TO report_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;
GRANT SELECT ON TABLE audit_logs TO report_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user, report_user;
GRANT USAGE ON SCHEMA public TO app_user, report_user;