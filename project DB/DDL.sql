```sql
/* =========================================================
   DDL.sql
   Restaurant Management System
   ========================================================= */


/* =========================
   CUSTOMERS TABLE
   ========================= */

CREATE TABLE Customers (
    CustomerID NUMBER PRIMARY KEY,
    CustomerName VARCHAR2(50) NOT NULL,
    Phone VARCHAR2(20) UNIQUE,
    Email VARCHAR2(50) UNIQUE,
    Address VARCHAR2(100),
    JoinDate DATE
);


/* =========================
   EMPLOYEES TABLE
   ========================= */

CREATE TABLE Employees (
    EmployeeID NUMBER PRIMARY KEY,
    EmployeeName VARCHAR2(50) NOT NULL,
    Phone VARCHAR2(20) UNIQUE,
    Position VARCHAR2(30),
    Salary NUMBER CHECK (Salary > 0),
    HireDate DATE
);


/* =========================
   RESTAURANT_TABLES TABLE
   ========================= */

CREATE TABLE Restaurant_Tables (
    TableID NUMBER PRIMARY KEY,
    TableNumber NUMBER UNIQUE,
    Capacity NUMBER CHECK (Capacity > 0),
    Status VARCHAR2(20)
);


/* =========================
   MENU_ITEMS TABLE
   ========================= */

CREATE TABLE Menu_Items (
    ItemID NUMBER PRIMARY KEY,
    ItemName VARCHAR2(50) UNIQUE,
    Price NUMBER(8,2) CHECK (Price > 0),
    Category VARCHAR2(30),
    Ingredients VARCHAR2(100)
);


/* =========================
   ORDERS TABLE
   ========================= */

CREATE TABLE Orders (
    OrderID NUMBER PRIMARY KEY,
    OrderDate DATE,
    TotalAmount NUMBER(8,2),

    CustomerID NUMBER,
    EmployeeID NUMBER,
    TableID NUMBER,

    CONSTRAINT FK_Customer
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT FK_Employee
        FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    CONSTRAINT FK_Table
        FOREIGN KEY (TableID)
        REFERENCES Restaurant_Tables(TableID)
);


/* =========================
   ORDER_DETAILS TABLE
   (Weak Entity)
   ========================= */

CREATE TABLE Order_Details (
    OrderID NUMBER,
    ItemID NUMBER,

    Quantity NUMBER CHECK (Quantity > 0),
    UnitPrice NUMBER(8,2),

    CONSTRAINT PK_OrderDetails
        PRIMARY KEY (OrderID, ItemID),

    CONSTRAINT FK_Order
        FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    CONSTRAINT FK_Item
        FOREIGN KEY (ItemID)
        REFERENCES MENU_ITEMS ( ITEMID ) );
```
