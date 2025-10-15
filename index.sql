CREATE TABLE Shop (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 10),
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female')),
    created_at DATETIME DEFAULT GETDATE()
);
SELECT * FROM Shop;
INSERT INTO Shop (name, email, age, gender)
VALUES 
('Ungaa', 'buy2@gmail.com', 25, 'Male'),
('sugari', 'sugar2@gmail.com', 12, 'Female');

ALTER TABLE Shop
ADD CONSTRAINT chk_age CHECK (age >= 10);

ALTER TABLE Shop
ADD age_next_year AS (age + 1);
ALTER TABLE Shop
DROP COLUMN age_next_year;