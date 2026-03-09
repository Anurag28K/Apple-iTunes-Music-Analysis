# 🎵 Apple iTunes Music Analysis (SQL Project)

## 📌 Project Overview
This project analyzes the Apple iTunes Music Store database using SQL to generate business insights related to customer behavior, sales performance, music popularity, and revenue trends.

The objective of this project is to transform raw transactional data into meaningful insights that help businesses improve decision-making and customer targeting strategies.

---

## 🎯 Problem Statement
Apple iTunes manages a large digital music platform with thousands of tracks and customers worldwide.  
The goal of this project is to analyze customer purchasing patterns, identify popular artists and genres, and evaluate revenue performance using SQL-based data analysis.

---

## 🗂️ Dataset Description
The project uses relational datasets provided in CSV format.

### Tables Used:
- **customers** – Customer information
- **employees** – Employee/support representatives
- **artist** – Artist details
- **albums** – Album information
- **tracks** – Music track details
- **genres** – Music categories
- **media_types** – Audio format types
- **invoices** – Purchase transactions
- **invoice_line** – Purchased tracks per invoice
- **playlists** – Playlist information
- **playlist_track** – Playlist-track mapping

---

## 🏗️ Database Schema
The database follows a relational structure:

Customers → Invoices → Invoice_Line → Tracks → Albums → Artists → Genres

Primary keys and logical relationships were used to connect tables and enable multi-table analysis.

---

## 🧠 SQL Concepts Used
This project demonstrates strong SQL fundamentals and advanced analytical skills:

- CREATE TABLE & Database Design
- Joins (INNER JOIN)
- Aggregations (SUM, COUNT)
- GROUP BY & ORDER BY
- Window Functions (ROW_NUMBER, RANK)
- Common Table Expressions (CTE)
- CASE Statements
- Data Segmentation
- Business Analytics Queries

---

## 📊 Analysis Performed

### Customer Analysis
- Total customer count
- Top spending customers
- Customer distribution by country

### Revenue Analysis
- Total revenue calculation
- Revenue by country

### Product Analysis
- Most sold tracks
- Most expensive tracks

### Artist & Genre Analysis
- Top performing artists
- Most popular genres

### Advanced Analytics
- Customer ranking using window functions
- Track popularity ranking
- Customer segmentation (High / Medium / Low)
- Genre revenue analysis using CTE

---

## 🔍 Key Insights
- A small group of customers generates a significant portion of total revenue.
- Certain countries contribute higher sales compared to others.
- Popular artists dominate music purchases.
- Genre performance varies significantly across sales revenue.
- Customer segmentation helps identify high-value users.

---

## 💡 Business Recommendations
- Target high-spending customers with loyalty programs.
- Promote top genres and artists through marketing campaigns.
- Focus advertising efforts on high-revenue countries.
- Increase visibility of low-performing genres through promotions.

---

## 🛠️ Tools & Technologies
- PostgreSQL
- SQL
- pgAdmin
- CSV Dataset

---


---

## 🎥 Project Demo Video
(https://www.loom.com/share/9742ef192a394a2792817634ffbf11fd)

---

## ✅ Project Outcome
This project demonstrates how SQL can be used to analyze real-world business data and generate actionable insights using relational databases and advanced analytical queries.

---
