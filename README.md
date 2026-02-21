# SQL Subqueries Assignment: Employee & Sales Analysis

## 📌 Project Overview
This project contains a series of SQL challenges designed to master the art of **Subqueries**. The database simulates a corporate environment with three primary entities: **Employees**, **Departments**, and **Sales Records**.

The queries progress through three difficulty levels:
1. **Basic:** Simple nested filters and aggregate comparisons.
2. **Intermediate:** Multi-table logic and filtering based on grouped data.
3. **Advanced:** Complex logic involving "NOT IN", "HAVING" clauses, and finding N-th highest values.

## 🗄️ Database Schema
The project uses the following relational structure:
- **Employee**: `emp_id`, `name`, `department_id`, `salary`
- **Department**: `department_id`, `department_name`, `location`
- **Sales**: `sale_id`, `emp_id`, `sale_amount`, `sale_date`

## 🚀 Key Queries Solved
- Finding employees with salaries above the company average.
- Identifying the department with the highest average pay.
- Locating the employee who made the second-highest sale.
- Calculating total sales for high-earning employees.
- Identifying departments with total sales exceeding ₹10,000.

