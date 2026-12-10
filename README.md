Retail Sales & Profitability Analysis

1. Project Overview

This project analyses retail sales data to evaluate business performance, profitability, product performance, regional trends, customer segments, and the relationship between discounts and profit.

The objective is to transform raw sales data into meaningful business insights using SQL, Python, Excel, and Power BI.

The project uses the fictional Sample Superstore dataset.

2. Business Objectives

- Evaluate overall sales and profitability.
- Identify high-performing and loss-making products.
- Compare sales and profit across product categories and subcategories.
- Analyse regional sales and profitability.
- Understand customer segment performance.
- Examine the relationship between discounts and profit.
- Identify trends in monthly and yearly business performance.

3. Tools and Technologies

| Tool | Application |
|---|---|
| Excel | Initial dataset inspection and understanding |
| MySQL | Data profiling, cleaning, preparation, and business analysis |
| Python | Statistical exploration, visualisation, and independent KPI validation |
| Power BI | Interactive dashboard development |

**Python libraries:** Pandas, NumPy, Matplotlib, Seaborn.

4. Project Workflow

The project followed four stages:

1. **Dataset Understanding:** Initial inspection of the dataset, column identification, and understanding of data structure.
2. **Data Profiling & Quality Assessment:** Verification of records, duplicate checks, missing-value assessment, and statistical profiling.
3. **Data Cleaning, Preparation & Analysis:** Preparation of a cleaned dataset and SQL-based business analysis.
4. **Visualisation & Reporting:** Python supplementary analysis and interactive Power BI dashboard development.

5. Dataset Information and Limitation

The original dataset contains 9,994 records and 21 columns.

Due to an unresolved CSV import issue, 9,694 records were available for analysis. All reported metrics and findings are based on these imported records.

The dataset contains information about orders, customers, products, shipping, sales, quantity, discounts, and profit.

6. Key Business Findings

Overall Performance

| KPI | Result |
|---|---:|
| Total Sales | 2,272,449.863 |
| Total Profit | 282,857.892 |
| Total Orders | 4,931 |
| Total Customers | 793 |
| Total Quantity Sold | 36,749 |
| Profit Margin | 12.45% |
| Average Order Value | 460.85 |

*Monetary values are reported in dataset currency units; the currency has not been independently verified.*

Product Performance

- Technology generated the highest sales and profit among the three categories.
- Furniture recorded a relatively low profit margin of approximately 2.32%.
- Copiers recorded the highest subcategory profit.
- Tables generated an overall loss, with a negative profit margin of approximately 8.56%.

Regional Performance

- West recorded the highest sales and profit.
- Central had the lowest regional profit margin, approximately 8.06%.

Customer Segment Performance

- Consumer customers generated the highest sales and profit.
- Home Office had the highest profit margin, approximately 14.05%.

Discount Analysis

The analysis identified a negative association between discount levels and profitability. This indicates that higher discounts were generally associated with weaker profitability in the analysed records. Correlation does not establish causation.

7. Python Analysis

Python was used to:

- Load and verify the cleaned dataset.
- Independently validate key business KPIs against SQL results.
- Perform descriptive statistical analysis.
- Explore distributions of sales, profit, quantity, and discount.
- Examine correlations between numerical variables.
- Generate statistical visualisations and a correlation heatmap.

8. Power BI Dashboard

The interactive Power BI report contains four pages:

1. **Executive Overview:** Key performance indicators, monthly sales and profit trends, category performance, and regional performance.
2. **Product Performance:** Category and subcategory analysis, top products by sales and profit, and loss-making products.
3. **Regional Performance:** Regional and state-wise sales and profitability.
4. **Customer & Discount Analysis:** Customer segment performance, top customers by sales, and discount versus profit analysis.

Key Business Insights

- Overall Performance:** Generated total sales of 2.27 million and total profit of 282,857.89, with an overall profit margin of 12.45%.
- Category Performance:** Technology generated the highest sales and profit, while Furniture recorded a relatively low profit margin of 2.32%.
- Product Performance:** Phones generated the highest subcategory sales, while Copiers achieved the highest subcategory profit of 55,617.83.
- Regional Performance:** The West region led in both sales and profit, while Central recorded the lowest regional profit margin at 8.06%.
- Customer Segments:** Consumer generated the highest sales and total profit, while Home Office achieved the highest profit margin at 14.05%.
- Discount Analysis:** Discount and profit showed a weak negative correlation of approximately -0.222.

9. Project Deliverables

- Cleaned dataset in CSV format.
- SQL scripts for database setup, profiling, and data preparation.
- Python Jupyter Notebook.
- Interactive Power BI report.
- Project documentation and analysis report.

10. Conclusion

This project demonstrates an end-to-end data analytics workflow, covering data understanding, data quality assessment, data preparation, business analysis, statistical exploration, and interactive reporting.

The findings provide insights into product profitability, regional performance, customer segments, and discount-related profitability patterns.

---

Project: Retail Sales & Profitability Analysis  
Dataset: Sample Superstore (fictional dataset)  
Tools: Excel, MySQL, Python, Power BI