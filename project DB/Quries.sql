```sql
/* =====================================================
   Queries.sql
   Restaurant Management System
   ===================================================== */


/* =====================================================
   Query 1
   Display all orders with customer names
   ===================================================== */

SELECT Orders.OrderID,
       Customers.CustomerName,
       Orders.TotalAmount
FROM Orders
JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;



/* =====================================================
   Query 2
   Display menu items ordered by price
   ===================================================== */

SELECT ItemName,
       Price
FROM Menu_Items
ORDER BY Price DESC;



/* =====================================================
   Query 3
   Count number of orders for each customer
   ===================================================== */

SELECT Customers.CustomerName,
       COUNT(Orders.OrderID) AS NumberOfOrders
FROM Customers
JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName;



/* =====================================================
   Query 4
   Calculate average price of menu items
   ===================================================== */

SELECT AVG(Price) AS AveragePrice
FROM Menu_Items;



/* =====================================================
   Query 5
   Display total quantity ordered for each menu item
   ===================================================== */

SELECT Menu_Items.ItemName,
       SUM(Order_Details.Quantity) AS TotalQuantity
FROM Order_Details
JOIN Menu_Items
ON Order_Details.ItemID = Menu_Items.ItemID
GROUP BY Menu_Items.ItemName;
```