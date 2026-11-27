# Customer Shopping Behavior Analysis

## Project Overview
This project focuses on analyzing customer shopping behavior using transactional data containing 3,900 purchases across different product categories.

The objective is to understand customer spending patterns, product preferences, customer segmentation, and subscription behavior to generate meaningful business insights.

## Tools & Technologies
- Python
- Pandas
- NumPy
- PostgreSQL
- SQL
- Power BI
- Jupyter Notebook

## Dataset Information
- Total Records: 3,900
- Total Columns: 18
- Missing Values: 37 in Review Rating

### Key Features
- Customer demographics
- Purchase details
- Product categories
- Shopping frequency
- Discount and promotional information
- Subscription status
- Review ratings
- Shipping types

## Project Workflow

### 1. Data Cleaning & Preparation (Python)
- Loaded dataset using Pandas.
- Explored data using `info()` and `describe()`.
- Handled missing values using category-wise median imputation.
- Standardized column names into snake_case.
- Created age_group and purchase_frequency_days.
- Removed redundant promo_code_used column.
- Connected Python with PostgreSQL and loaded cleaned data.

### 2. SQL Analysis (PostgreSQL)
Performed business analysis to answer 10 questions:

1. Revenue by Gender.
2. High-Spending Discount Users.
3. Top 5 Products by Rating.
4. Shipping Type Comparison.
5. Subscribers vs. Non-Subscribers.
6. Discount-Dependent Products.
7. Customer Segmentation.
8. Top 3 Products per Category.
9. Repeat Buyers & Subscriptions.
10. Revenue by Age Group.

### 3. Power BI Dashboard
Created an interactive dashboard featuring:
- Total Customers
- Average Purchase Amount
- Average Review Rating
- Subscription Status
- Revenue by Category
- Sales by Category
- Revenue by Age Group
- Sales by Age Group

## Key Insights
- Male customers generated higher total revenue than female customers.
- Express shipping customers had a higher average purchase amount than standard shipping customers.
- Gloves received the highest average product rating (3.86).
- Hats had the highest discount rate (50%).
- The Loyal customer segment contained 3,116 customers.
- Non-subscribers generated higher total revenue than subscribers.

## Business Recommendations
- Promote exclusive subscription benefits.
- Introduce customer loyalty programs.
- Review discount strategies.
- Highlight top-rated and best-selling products.
- Use targeted marketing for high-revenue customer segments.

## Project Objective
To demonstrate practical skills in data cleaning, exploratory data analysis, SQL querying, business intelligence, and data visualization.

## Author
**Komal Bansode**

python, data-analysis, sql, postgresql, power-bi, pandas, data-visualization, customer-behavior-analysis, business-intelligence, exploratory-data-analysis
