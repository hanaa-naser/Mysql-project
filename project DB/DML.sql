```sql
/* =====================================================
   DML.sql
   Restaurant Management System
   ===================================================== */


/* =========================
   CUSTOMERS DATA
   ========================= */

INSERT INTO Customers
VALUES (1, 'Ahmad Ali', '0791111111',
        'ahmad@gmail.com',
        'Amman',
        TO_DATE('2025-01-10','YYYY-MM-DD'));

INSERT INTO Customers
VALUES (2, 'Lina Omar', '0792222222',
        'lina@gmail.com',
        'Zarqa',
        TO_DATE('2025-02-15','YYYY-MM-DD'));

INSERT INTO Customers
VALUES (3, 'Sami Khaled', '0793333333',
        'sami@gmail.com',
        'Irbid',
        TO_DATE('2025-03-01','YYYY-MM-DD'));


/* =========================
   EMPLOYEES DATA
   ========================= */

INSERT INTO Employees
VALUES (1, 'Omar Hasan', '0781111111',
        'Manager',
        900,
        TO_DATE('2024-05-01','YYYY-MM-DD'));

INSERT INTO Employees
VALUES (2, 'Rami Saleh', '0782222222',
        'Cashier',
        600,
        TO_DATE('2024-06-15','YYYY-MM-DD'));

INSERT INTO Employees
VALUES (3, 'Sara Ahmad', '0783333333',
        'Waiter',
        500,
        TO_DATE('2024-07-20','YYYY-MM-DD'));


/* =========================
   RESTAURANT_TABLES DATA
   ========================= */

INSERT INTO Restaurant_Tables
VALUES (1, 101, 4, 'Available');

INSERT INTO Restaurant_Tables
VALUES (2, 102, 6, 'Reserved');

INSERT INTO Restaurant_Tables
VALUES (3, 103, 2, 'Occupied');


/* =========================
   MENU_ITEMS DATA
   ========================= */

INSERT INTO Menu_Items
VALUES (1, 'Burger', 5.50,
        'Fast Food',
        'Bread, Meat, Cheese');

INSERT INTO Menu_Items
VALUES (2, 'Pizza', 8.00,
        'Italian',
        'Dough, Cheese, Tomato');

INSERT INTO Menu_Items
VALUES (3, 'Pasta', 7.25,
        'Italian',
        'Pasta, Cream Sauce');


/* =========================
   ORDERS DATA
   ========================= */

INSERT INTO Orders
VALUES (1,
        TO_DATE('2025-05-20','YYYY-MM-DD'),
        18.50,
        1,
        3,
        1);

INSERT INTO Orders
VALUES (2,
        TO_DATE('2025-05-21','YYYY-MM-DD'),
        13.50,
        2,
        2,
        2);

INSERT INTO Orders
VALUES (3,
        TO_DATE('2025-05-22','YYYY-MM-DD'),
        7.25,
        3,
        3,
        3);


/* =========================
   ORDER_DETAILS DATA
   ========================= */

INSERT INTO Order_Details
VALUES (1, 1, 2, 5.50);

INSERT INTO Order_Details
VALUES (1, 2, 1, 8.00);

INSERT INTO Order_Details
VALUES (2, 1, 1, 5.50);

INSERT INTO Order_Details
VALUES (2, 3, 1, 7.25);

INSERT INTO Order_Details
VALUES (3, 3, 1, 7.25);
```