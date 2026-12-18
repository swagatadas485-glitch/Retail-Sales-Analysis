# Retail Sales Analysis

## Project Overview
This project focuses on analyzing retail sales data to identify business trends, evaluate profitability, understand customer purchasing behavior, and generate actionable business insights.

The analysis is performed using **Python, PostgreSQL, SQL, and Power BI**.

## Objectives
- Analyze overall sales and profit performance.
- Identify top-performing product categories and products.
- Understand regional and customer segment performance.
- Analyze the impact of discounts on profitability.
- Identify loss-making products and sub-categories.
- Build an interactive Power BI dashboard.

## Tools & Technologies
- **Python:** Data cleaning, exploratory data analysis (EDA), and visualization.
- **Pandas & NumPy:** Data manipulation and analysis.
- **Matplotlib & Seaborn:** Data visualization.
- **PostgreSQL:** Data storage and SQL analysis.
- **Power BI:** Interactive dashboard and business reporting.
- **Jupyter Notebook:** Python analysis environment.

## Dataset
- **Dataset:** Sample Superstore Dataset
- **Source:** [Kaggle – Sample Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- **Total Records:** 9,994
- **Total Columns:** 21

The dataset contains information about orders, customers, products, sales, discounts, shipping, and profits.

## Project Structure
```text
Retail_Sales_Analysis/
│
├── data/
│   ├── Sample - Superstore.csv
│   └── retail_sales_clean.csv
│
├── notebooks/
│   └── retail_sales_analysis.ipynb
│
├── outputs/
│   └── Visualization images
│
├── sql/
│   └── retail_sales_analysis.sql
│
├── README.md
└── requirements.txt
```

## Key Analysis Performed
1. Overall Sales and Profit Analysis
2. Category-wise Sales and Profit
3. Region-wise Sales Performance
4. Monthly Sales Trends
5. Top 10 Products by Sales
6. Most Profitable Products
7. Loss-making Products
8. Customer Segment Analysis
9. Shipping Mode Analysis
10. State-wise Sales Analysis
11. Average Order Value (AOV)
12. Profit Margin Analysis
13. Year-wise Sales and Profit
14. Discount Impact on Profit
15. Category and Sub-category Analysis
16. Top 10 Customers by Sales

## Key Business Insights

- Total sales reached approximately **$2.30 million**.
- Total profit was approximately **$286.40K**.
- Overall profit margin was **12.47%**.
- Technology generated the highest sales and profit among the three categories.
- The West region recorded the highest sales and profit.
- Consumer customers contributed the largest share of sales.
- California recorded the highest state-wise sales.
- Higher discount levels were associated with negative profitability in several discount groups.
- Furniture Tables showed a significant loss despite generating substantial sales.

## Power BI Dashboard
An interactive Power BI dashboard was developed to visualize:
- Sales and Profit KPIs
- Category-wise Sales
- Monthly Sales Trends
- Region-wise Performance
- Top Products and States
- Customer Segment Analysis
- Shipping Mode Analysis
- Discount Impact on Profit

## How to Run the Project

1. Clone this repository:
```bash
git clone https://github.com/swagatadas485-glitch/Retail-Sales-Analysis.git
```

2. Open the project folder:
```bash
cd Retail-Sales-Analysis
```

3. Install the required libraries:
```bash
pip install -r requirements.txt
```

4. Open Jupyter Notebook:
```bash
jupyter notebook
```

5. Open `notebooks/retail_sales_analysis.ipynb` and run the cells.

**Note:** PostgreSQL analysis requires a PostgreSQL database and the imported retail sales table.

## Conclusion
This project demonstrates how data analytics tools can transform raw retail data into meaningful business insights. It helps identify sales trends, profitable products, underperforming regions, and opportunities to improve business performance.

## Author
**Swagata Das**  
B.Tech – Information Technology

