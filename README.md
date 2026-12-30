# E-commerce Order Fulfillment & Delivery Performance Analysis

## Project Overview

This project focuses on analysing e-commerce shipment and delivery performance to understand delivery delays, warehouse performance, shipment modes, and customer-related patterns.

The objective was to identify important business insights using data cleaning, PostgreSQL queries, and an interactive Power BI dashboard.

## Project Objectives

- Analyse overall on-time and delayed shipment performance.
- Compare delivery performance across different warehouses.
- Evaluate shipment volume and delivery outcomes by shipment mode.
- Understand delivery patterns across product importance categories.
- Analyse the relationship between discounts and delivery status.
- Present meaningful insights through an interactive dashboard.

## Tools & Technologies

- **PostgreSQL:** Data analysis and SQL queries.
- **Microsoft Power BI:** Interactive dashboard development.
- **Microsoft Excel:** Data inspection and validation.

## Dataset Information

- **Dataset:** E-commerce Shipping Data
- **Source:** [Kaggle – Customer Analytics](https://www.kaggle.com/datasets/prachi13/customer-analytics)
- **Total Records:** 10,999
- **Total Columns:** 12

The dataset contains information about warehouse blocks, shipment modes, customer ratings, product costs, discounts, product importance, and delivery outcomes.

**Target Column:** `Reached.on.Time_Y.N`

- 0 = On-time delivery
- 1 = Delayed delivery

## Project Workflow

### 1. Data Understanding & Cleaning

- Explored the dataset and understood the available columns.
- Checked for missing values and duplicate records.
- Validated data types and important field values.
- Checked for duplicate IDs and unusual values.
- Prepared the cleaned dataset for further analysis.

### 2. SQL Analysis – PostgreSQL

Performed 25 SQL queries to analyse different business areas:

- Overall delivery performance.
- Warehouse-wise shipment analysis.
- Shipment mode analysis.
- Product importance and discount analysis.
- Customer behaviour analysis.

Used SQL concepts such as filtering, aggregation, GROUP BY, HAVING, sorting, and conditional calculations.

### 3. Power BI Dashboard

Developed a single-page interactive dashboard to present the key findings.

**Key Performance Indicators (KPIs):**

- Total Shipments
- On-time Shipments
- Delayed Shipments
- On-time Delivery Rate
- Delay Rate
- Average Customer Rating

**Visualizations:**

- Delivery Outcome Distribution
- Warehouse-wise Delay Rate
- Shipment Volume by Warehouse
- Delivery Outcomes by Shipment Mode
- Delay Rate by Product Importance
- Average Discount by Delivery Status

**Interactive Features:**

- Warehouse, Shipment Mode, Product Importance, and Gender slicers.
- Interactive chart filtering.
- Clear All Filters button.
- KPI cards and visual comparisons.

## Key Business Insights

1. **Delivery Performance:** 59.67% of shipments were delayed, while 40.33% were delivered on time.
2. **Warehouse Performance:** Warehouse B recorded the highest delay rate at 60.23%.
3. **Shipment Mode:** Flight shipments recorded the highest delay rate at 60.16%.
4. **Shipment Volume:** Ship mode accounted for 67.84% of total shipments.
5. **Discount Pattern:** Delayed shipments had a higher average discount of 18.66 compared with 5.55 for on-time shipments.

## Business Recommendations

- Focus on reducing the overall delivery delay rate.
- Check the reasons behind higher delays in Warehouse B.
- Monitor flight shipments to improve delivery performance.
- Pay attention to Ship mode due to its high shipment volume.
- Study the relationship between discounts and delivery delays.

## Project Limitations

- The dataset does not contain order dates or actual delivery dates, so time-based delivery trends cannot be analysed.
- Actual delivery duration and logistics costs are not available.
- The analysis identifies patterns and associations; it does not establish the causes of delivery delays.

## Project Outcome

This project helped me gain practical experience in data cleaning, SQL-based analysis, and interactive dashboard development using Power BI.

It also helped me understand how to convert raw shipment data into meaningful business insights and recommendations.

---

**Project Domain:** E-commerce | Retail Operations | Supply Chain Analytics

**Created by:** Shrutika Dongre

