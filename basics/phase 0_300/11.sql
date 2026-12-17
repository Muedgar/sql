CREATE TYPE user_type_enum AS ENUM (
    'SYSTEM_USER',
    'GUEST'
);

CREATE TABLE users (
    pkid INT PRIMARY KEY,
    id UUID UNIQUE DEFAULT gen_random_uuid(),
    firstName VARCHAR(200),
    lastName VARCHAR(200),
    age INT,
    nationalId VARCHAR(100),
    email VARCHAR(100),
    phoneNumber VARCHAR(100),
    address VARCHAR(100),
    password VARCHAR(100),
    status BOOLEAN,
    userType user_type_enum NOT NULL,
    createdAt DATE
);


SELECT * FROM users WHERE address = 'KIGALI' AND status = 'true';

SELECT firstName, lastName, age FROM users WHERE age BETWEEN 18 AND 35;

SELECT id, firstName, lastName, address FROM users WHERE address IN ('KIGALI', 'NORTH', 'SOUTH', 'WEST', 'EAST');

SELECT id, email, firstName FROM users WHERE firstName LIKE 'A%';

SELECT id, email FROM users WHERE status != 'true';

SELECT id, firstName, lastName, age FROM users ORDER BY age DESC LIMIT 5;

SELECT address, COUNT(*) AS total_location FROM users GROUP BY address;

SELECT age, COUNT(*) AS total_age FROM users GROUP BY age HAVING COUNT(*) > 25;

SELECT address, MIN(age) AS youngest_age, MAX(age) AS oldest_age FROM users GROUP BY address;

-- Employee and departments
SELECT COUNT(*) AS total_employees
FROM employees;

SELECT department, COUNT(*) AS total_active
FROM employees
WHERE status = 'Active'
GROUP BY department;

SELECT
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN status = 'Active' THEN 1 END)
        AS active_employees,
    COUNT(CASE WHEN status = 'Inactive' THEN 1 END)
        AS inactive_employees
FROM employees
GROUP BY department
HAVING COUNT(*) >= 3
ORDER BY total_employees DESC;