CREATE TABLE employees (id SERIAL PRIMARY KEY);
CREATE TABLE user_profiles (employee_id INTEGER PRIMARY KEY REFERENCES employees(id));
