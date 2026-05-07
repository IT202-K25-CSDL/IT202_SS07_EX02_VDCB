CREATE DATABASE SS07;
USE SS07;

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(15, 2)
);

INSERT INTO Payments (student_id, amount) VALUES 
(1, 5000000), (1, 7000000), 
(2, 8000000), 
(3, 15000000);

SELECT SUM(VIP_Students.total_spent) AS Grand_Total
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Students; 