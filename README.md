# 📊 End-to-End Data Engineering & Analytics Platform

## 📚 Gravity Books Data Project

---

## 🚀 Overview

This project represents a complete **end-to-end data engineering pipeline** designed to transform transactional bookstore data into actionable business insights.

It demonstrates real-world practices across the full data lifecycle:

> **OLTP → ETL → Data Warehouse → OLAP → BI Visualization**

The solution focuses on:

* Scalability
* Performance optimization
* Analytical modeling
* Business intelligence delivery

---

## 🏗️ Architecture

```
OLTP (SQL Server)
        ↓
SSIS (ETL Pipelines)
        ↓
Data Warehouse (Star Schema)
        ↓
SSAS (OLAP Cube)
        ↓
Power BI (Dashboards)
```

---

## 🧱 Data Warehouse Design

### 🔹 Modeling Approach

* Converted OLTP (3NF) schema into **Star Schema**
* Designed for analytical queries and reporting efficiency

---

### 🔹 Fact Table: Fact_Sales

#### 📌 Grain

> One row per **order line** (each purchased book in an order)

This enables:

* Accurate aggregations
* Multi-product order analysis
* Flexible slicing across dimensions

---

#### 📊 Measures

* `Price`
* `Quantity`
* `Total Amount = Price × Quantity`

---

#### 🔗 Foreign Keys

* Customer
* Book
* Address
* Shipping Method
* Order Status
* Date
* Time

---

### 🔹 Dimension Tables

* Dim_Book
* Dim_Author
* Dim_Customer *(SCD Type 2)*
* Dim_Address *(SCD Type 2)*
* Dim_Shipping_Method
* Dim_Order_Status
* DimDate
* DimTime

---

### 🔹 Advanced Modeling Concepts

#### 🧩 Bridge Table (Many-to-Many)

* **Bridge_Book_Author**
* Resolves Book ↔ Author relationship

---

#### 🔄 Slowly Changing Dimensions (Type 2)

Implemented for:

* Customer
* Address

To:

* Track historical changes
* Maintain historical accuracy

---

#### 🧠 Surrogate Keys

* Used across all dimensions
* Improve join performance
* Enable SCD tracking

---

#### 🧾 Degenerate Dimension

* `order_id` stored in Fact table
* Enables transaction-level analysis

---

## ⚙️ ETL Pipeline (SSIS)

### 🔹 Process Flow

1. Extract data from OLTP database
2. Apply transformations:

   * Data cleansing
   * Lookup operations
   * Derived columns
   * Data type handling
3. Load dimension tables
4. Load fact table using surrogate keys

---

### 🔹 Key Features

* SCD Type 2 implementation
* Incremental loading logic
* Data validation handling
* Modular package design

---

## 🧠 OLAP Cube (SSAS)

### 🔹 Cube Design

* Built on top of Data Warehouse
* Optimized for analytical queries

---

### 🔹 Hierarchies

#### 📅 Date

* Year → Quarter → Month → Day

#### 🌍 Location

* Country → City

---

### 🔹 Measures

* Total Sales
* Total Orders
* Total Customers
* Quantity
* Average Order Value

---

### 🔹 Calculations (MDX)

* Sales Last Year (YoY)
* YoY Growth %
* Revenue per Customer
* Average Order Value

---

## 📊 Power BI Dashboard

### 🔹 Overview Page

* KPI Cards:

  * Total Sales
  * Total Orders
  * Total Customers
  * Avg Order Value

---

### 🔹 Sales Analysis

* Sales trend over time
* Sales by order status
* Sales by shipping method
* Peak hours & days analysis

---

### 🔹 Customer Insights

* Top customers by revenue
* Top customers by orders
* Customer behavior analysis

---

### 🔹 Product Insights

* Top-selling books
* Sales vs Quantity analysis
* Performance by category/publisher

---

## 📈 Key Business Insights

* Identified **top-performing products**
* Detected **high-value customers**
* Analyzed **customer purchasing behavior**
* Discovered **seasonality trends**
* Evaluated **geographic performance**

---

## ▶️ How to Run the Project

1. Execute SQL scripts:

   * Create DimDate
   * Create DimTime
   * Create Data Warehouse Tables

2. Run SSIS packages:

   * Load Dimensions
   * Load Fact Table

3. Deploy & process SSAS cube

4. Open Power BI dashboard

---

## 📁 Project Structure

```
gravity-books-project/
│
├── SQL/
│   ├── 01_Create_DimDate.sql
│   ├── 02_Create_DimTime.sql
│   └── 03_Create_DWH_Tables.sql
│
├── SSIS/
│   ├── *.dtsx
│   └── Project.params
│
├── SSAS/
│   ├── Cube/
│   ├── Dimensions/
│   └── DataSource/
│
├── PowerBI/
│   └── Dashboard.pbix
│
├── screenshots/
│
└── README.md
```

---

## 🛠️ Technologies Used

* Microsoft SQL Server
* SSIS (ETL Pipelines)
* SSAS (OLAP & MDX)
* Power BI (Data Visualization)

---

## 💡 Key Highlights

* End-to-End Data Engineering Pipeline
* Star Schema Modeling
* SCD Type 2 Implementation
* OLAP Cube Design
* Advanced BI Dashboard
* Real-world Business Use Case

---

## 👤 Author

**Mohamed Elabd**
Aspiring Data Engineer 🚀
