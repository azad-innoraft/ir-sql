
-- CREATE TABLES
CREATE TABLE employee_code_table (
    employee_code VARCHAR(20) PRIMARY KEY,
    employee_code_name VARCHAR(50),
    employee_domain VARCHAR(50)
);

CREATE TABLE employee_salary_table (
    employee_id VARCHAR(20) PRIMARY KEY,
    employee_salary INT,
    employee_code VARCHAR(20),
    FOREIGN KEY (employee_code) REFERENCES employee_code_table(employee_code)
);

CREATE TABLE employee_details_table (
    employee_id VARCHAR(20) PRIMARY KEY,
    employee_first_name VARCHAR(50),
    employee_last_name VARCHAR(50),
    Graduation_percentile INT
);

-- INSERT DATA
INSERT INTO employee_code_table VALUES
('su_john', 'ru_john', 'Java'),
('su_daenerys', 'du_daenerys', 'PHP'),
('su_cersei', 'ru_cersei', 'Java'),
('su_tyrion', 'tu_tyrion', 'Angular JS');

INSERT INTO employee_salary_table VALUES
('RU122', 60000, 'su_john'),
('RU123', 25000, 'su_daenerys'),
('RU124', 44000, 'su_cersei'),
('RU125', 85000, 'su_tyrion');

INSERT INTO employee_details_table VALUES
('RU122', 'John', 'Snow', 60),
('RU123', 'Daenerys', 'Targaryen', 88),
('RU124', 'Cersei', 'Lannister', 72),
('RU125', 'Tyrion', 'Lannister', 64);

-- 1. First name with salary > 50k
SELECT d.employee_first_name
FROM employee_details_table d
JOIN employee_salary_table s 
ON d.employee_id = s.employee_id
WHERE s.employee_salary > 50000;

-- 2. Last name with graduation % > 70
SELECT employee_last_name
FROM employee_details_table
WHERE Graduation_percentile > 70;

-- 3. Employee code name with graduation % < 70
SELECT c.employee_code_name
FROM employee_code_table c
JOIN employee_salary_table s 
ON c.employee_code = s.employee_code
JOIN employee_details_table d 
ON s.employee_id = d.employee_id
WHERE d.Graduation_percentile < 70;

-- 4. Full name NOT in Java domain
SELECT CONCAT(d.employee_first_name, ' ', d.employee_last_name) AS full_name
FROM employee_details_table d
JOIN employee_salary_table s 
ON d.employee_id = s.employee_id
JOIN employee_code_table c 
ON s.employee_code = c.employee_code
WHERE c.employee_domain != 'Java';

-- 5. Domain with total salary
SELECT c.employee_domain, SUM(s.employee_salary) AS total_salary
FROM employee_code_table c
JOIN employee_salary_table s 
ON c.employee_code = s.employee_code
GROUP BY c.employee_domain;

-- 6. Domain with total salary (exclude <30k)
SELECT c.employee_domain, SUM(s.employee_salary) AS total_salary
FROM employee_code_table c
JOIN employee_salary_table s 
ON c.employee_code = s.employee_code
WHERE s.employee_salary >= 30000
GROUP BY c.employee_domain;

-- 7. Employee IDs without employee code
SELECT d.employee_id
FROM employee_details_table d
LEFT JOIN employee_salary_table s 
ON d.employee_id = s.employee_id
WHERE s.employee_code IS NULL;
