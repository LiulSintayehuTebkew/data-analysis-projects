# SQL E-commerce Sales Analysis

## Overview
This project uses PostgreSQL to analyze e-commerce sales, profitability, customer value, and sales trends. The goal is to identify what drives performance and where the business is losing money.

## Dataset
The project uses three tables:
- **list_of_orders:** order dates, customers, states, and cities.
- **order_details:** sales amount, profit, quantity, category, and sub-category.
- **sales_target:** monthly sales targets by category.

## Tools
PostgreSQL, pgAdmin, and SQL.

## Analysis
- Customer analysis and segmentation
- Category and product profitability
- State- and city-level performance
- Loss-making sub-categories
- Monthly sales trends
- Actual sales compared with targets
- Order-level profitability

## Key Findings
- Clothing has the highest profit margin, while Furniture has a much lower margin.
- Sales performance varies across states, with some regions reporting losses.
- Tables and Electronic Games are identified as loss-making sub-categories.
- Sales peak around November to January and decline during parts of the year.
- Electronics performs strongly against sales targets.
- Most customers fall into the low-value segment.
- Individual orders can contain both profitable and loss-making items.

## Business Recommendations
Review Furniture pricing and costs, investigate loss-making regions and products, plan inventory around seasonal demand, and use customer loyalty initiatives to encourage repeat purchases.

## Project Structure
- **Dataset/** – source CSV files
- **SQL Commands/** – database schema and analysis queries
- **Screenshots/** – visual summaries

## Run the Project
1. Create a PostgreSQL database.
2. Run the schema SQL file to create the tables.
3. Import the three CSV files into their corresponding tables.
4. Run the analysis queries in pgAdmin or another PostgreSQL client.

Import list_of_orders before order_details because the order details table references the orders table.

## Skills
SQL joins, aggregations, grouping, CASE statements, data analysis, and business insight generation.
