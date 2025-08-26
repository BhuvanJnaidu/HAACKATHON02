-- Step 1: Create the Employee table
CREATE TABLE EmployeeFinal 
(
    Emp_Id INT PRIMARY KEY,
    Name NVARCHAR(50),
    Salary INT,
    Manager_Id INT
);


-- Step 2: Insert sample data
INSERT INTO EmployeeFinal (Emp_Id, Name, Salary, Manager_Id) VALUES
(1, 'Rohit', 20000, 3),
(2, 'Sangeeta', 12000, 5),
(3, 'Sanjay', 10000, 5),
(4, 'Arun', 25000, 3),
(5, 'Zaheer', NULL, NULL);

SELECT * FROM EmployeeFinal;







SELECT
    e.Name AS emp_Name,
    m.Name AS mgr_name
FROM 
    EmployeeFinal e
LEFT JOIN 
    EmployeeFinal m ON e.Manager_Id = m.Emp_Id
ORDER BY 
    e.Name;



