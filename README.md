# Inventory Management System using R and MySQL

## 📌 Overview

This project is a **console-based Inventory Management System** developed using **R programming** and **MySQL** as the backend database.

It allows users to **add, delete, update, search, and display inventory items** through a simple menu-driven interface. The system is suitable for **academic projects, DBMS practicals, and introductory data management applications**.

---

## ✨ Features

* Connects R to MySQL using **RMySQL**
* Insert new inventory items
* Delete existing items
* Update price and quantity of items
* Search for a specific item
* Display complete inventory stock
* Menu-driven interactive console interface

---

## 🛠️ Technologies Used

* **R Programming Language**
* **MySQL Database**
* **RMySQL package**

---

## 📂 Project Structure

```
inventory-management-system/
│
├── inventory.R        # Main R script
├── README.md          # Project documentation
```

---

## 🗄️ Database Details

### Database Name

```
inventorymgmtsystem
```

### Table Name

```
inventory1
```

### Table Structure

```sql
CREATE TABLE inventory1 (
    Item VARCHAR(100),
    Price INT,
    Quantity INT
);
```

---

## ⚙️ Installation & Setup

### 1️⃣ Install Required Packages in R

```r
install.packages("RMySQL")
```

### 2️⃣ Start MySQL Server

Ensure MySQL is running on:

* Host: `localhost`
* Port: `3306`
* User: `root`
* Password: *(blank)*

Modify credentials in the script if required.

### 3️⃣ Database Connection

```r
conn <- dbConnect(RMySQL::MySQL(),
                  dbname = 'inventorymgmtsystem',
                  host = 'localhost',
                  port = 3306,
                  user = 'root',
                  password = '')
```

---

## 🚀 Functional Description

### ➕ Add Item

Allows the user to enter:

* Item Name
* Price
* Quantity

The record is inserted into the MySQL table.

---

### ❌ Remove Item

Deletes an item from the inventory based on the item name.

---

### ✏️ Update Item

Updates:

* Price
* Quantity

for a selected item.

---

### 🔍 Search Item

Searches and displays details of a specific item.

---

### 📦 Display Stock

Displays all items available in the inventory table.

---

## ▶️ Menu Options

```
1. Insert an item
2. Delete an item
3. Update an item
4. Search specific item
5. Show the stock
6. Exit
```

---

## 📊 Sample Output

```
ENTER THE NAME OF ITEM : Pen
ENTER THE PRICE OF ITEM : 10
ENTER THE QUANTITY OF ITEM : 50

YOUR RECORD INSERTED SUCCESSFULLY !!
```

---

## 🔮 Future Enhancements

* Add input validation and error handling
* Use parameterized SQL queries
* Implement user authentication
* Create GUI using Shiny
* Add report generation features
