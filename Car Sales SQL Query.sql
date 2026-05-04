
---A. BASIC QUERIES---

---1. Retrieve all the car details from the dataset---
SELECT * FROM [new car dataset2];

---2. Fetch the names of all customers who purchased cars---
SELECT Customer_Name FROM [new car dataset2];

---3. Get a list of distinct car companies available in the dataset---
SELECT DISTINCT(Company) FROM [new car dataset2];

---B. FILTERING---

---4. Retrieve all car records where the price is greater than $400,000---
SELECT * FROM [new car dataset2]
WHERE Price > 4000000;

---5.etch details of cars sold in the "Austin" region---
SELECT * FROM [new car dataset2]
WHERE Dealer_Region = 'Austin';

---6. List all cars with a specific transmission type (e.g., "Automatic")---
SELECT * FROM [new car dataset2]
WHERE Transmission = 'Auto';

---C. AGGREGATION & GROUPING---

---7. Find the average price of cars sold by each company---
SELECT	Company, 
		AVG(price) AS Average_Price
FROM [new car dataset2]
GROUP BY Company
ORDER BY Average_Price DESC;

---8. Get the total sales revenue generated in each dealer region---
SELECT	Dealer_Region,
		SUM(Price) AS Regional_Revenue
FROM [new car dataset2]
GROUP BY Dealer_Region
ORDER BY Regional_Revenue DESC;

---9. Count the number of cars sold by gender--- 
SELECT	Gender,
		COUNT(Model) AS Count_of_Car_Sold
FROM [new car dataset2]
GROUP BY gender;

---10. Create three segments for customers Gold (70000 dollars), Silver (50000)---
SELECT  *,
    CASE 
        WHEN price >= 70000 THEN 'Gold'
        WHEN price >= 40000 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_segment
FROM [new car dataset2]
ORDER BY PRICE DESC