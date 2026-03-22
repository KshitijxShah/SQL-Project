# 🗄️ Sales Management System (SQL Project)

## 📌 Overview
This project is a **Sales Management Database System** built using SQL. It is designed to handle product sales, customer data, inventory tracking, and user management with proper relational database design.

The system includes tables, relationships, constraints, triggers, views, and stored procedures to simulate a real-world sales environment.

---

## 🚀 Features
- 🧑‍💼 User management (Admin & Staff roles)  
- 👥 Customer data handling  
- 📦 Product & category management  
- 🛒 Sales transaction system  
- 📊 Automated sales reporting using views  
- ⚡ Stock auto-update using triggers  
- 🔄 Stored procedure for handling sales logic  

---

## 🛠️ Technologies Used
- SQL (MySQL Compatible)  
- Relational Database Design  
- Stored Procedures  
- Triggers  
- Views  

---

## 📂 Database Structure
The database `sales_db` includes the following tables:

- **Users** – Stores admin and staff details  
- **Customers** – Stores customer information  
- **Categories** – Product categories  
- **Products** – Product details with stock tracking  
- **Sales** – Main sales transactions  
- **Sale_Items** – Detailed items in each sale  

---

## 🔗 Relationships
- Products → Categories (Many-to-One)  
- Sales → Users (Many-to-One)  
- Sales → Customers (Many-to-One)  
- Sale_Items → Sales (One-to-Many)  
- Sale_Items → Products (Many-to-One)  

---

## ⚙️ Advanced Features

### 📊 View: Sales_Report
Provides a summarized report of sales including:
- Sale ID  
- Sold By (User)  
- Customer Name  
- Total Amount  
- Sale Date  

---

### ⚡ Trigger: reduce_stock
- Automatically reduces product stock after each sale  
- Ensures inventory consistency  

---

### 🔄 Stored Procedure: CreateSale
Handles complete sales process:
- Checks product stock  
- Calculates total amount  
- Inserts sale record  
- Inserts sale item  
- Prevents sale if stock is insufficient  

---

## ▶️ How to Use
1. Open your SQL environment (MySQL Workbench recommended)  
2. Run the script file:
   ```
   sql project.sql
   ```
3. This will:
   - Create the database  
   - Create all tables  
   - Add relationships  
   - Create trigger, view, and procedure  
   - Insert sample data  

4. Test the system:
   ```sql
   CALL CreateSale(1, 1, 1, 2);
   ```

---

## 📊 Sample Data Included
- Users (Admin & Staff)  
- Customers  
- Categories  
- Products (Electronics & Groceries)  

---

## 💡 Use Cases
- Retail store management  
- Inventory tracking system  
- Learning SQL concepts (joins, triggers, procedures)  
- Backend database for POS systems  

---

## ⚠️ Notes
- Designed for **MySQL**  
- Ensure `DELIMITER` support in your SQL tool  
- Foreign key constraints are enabled  
- Trigger automatically updates stock  

---

## 📌 Future Improvements
- Add payment methods  
- Include invoice generation  
- Add audit logs  
- Implement role-based access control  
- Integrate with frontend (Power BI / Web App)  

---

## 🙌 Author
**Kshitij Shah**  
Aspiring Data Analyst | SQL, Excel & Power BI Enthusiast 📊  
