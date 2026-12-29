# ShopSmart – Retail Sales & Customer Behavior Analysis

## 1. Project Overview

ShopSmart is a fictional online retail business. This project uses sample (synthetic) sales data to analyze revenue performance, product sales, customer purchasing behavior, and monthly sales trends.

The analysis was performed using MySQL.

## 2. Key Business Findings

### 2.1 Overall Sales Performance

- Total delivered revenue: ₹1,52,540
- Total delivered orders: 7
- Purchasing customers: 6
- Average Order Value (AOV): ₹21,791.43

**Insight:** The business generated ₹1,52,540 in revenue from seven delivered orders. The average order value was approximately ₹21,791.

### 2.2 Product and Category Performance

**Category revenue:**

| Category | Revenue |
|---|---:|
| Electronics | ₹1,31,100 |
| Furniture | ₹19,700 |
| Stationery | ₹1,740 |

**Insight:** Electronics generated approximately 85.94% of total revenue, making it the leading category. Stationery contributed the smallest share.

**Top products by revenue:**

| Product | Quantity Sold | Revenue |
|---|---:|---:|
| Laptop | 2 | ₹1,02,000 |
| Smartphone | 1 | ₹24,000 |
| Office Chair | 3 | ₹13,500 |
| Study Table | 1 | ₹6,200 |

**Insight:** Laptop was the highest-revenue product, while Notebook recorded the highest sales volume with 15 units.

### 2.3 Customer Purchasing Behaviour

- Highest-spending customer: Arun Reddy – ₹61,000
- Repeat customer: Priya Sharma – 2 delivered orders
- Customers without delivered purchases: Sneha Rao and Rahul Verma

**Insight:** Arun Reddy contributed the highest individual customer revenue. Priya Sharma demonstrated repeat purchasing behaviour.

**Recommendation:** Consider customer retention campaigns and targeted promotions to encourage repeat purchases and re-engage customers who have not purchased.

### 2.4 City-wise Sales Performance

| City | Revenue |
|---|---:|
| Vijayawada | ₹61,000 |
| Hyderabad | ₹52,700 |
| Warangal | ₹26,040 |
| Guntur | ₹6,700 |
| Vizag | ₹6,100 |

**Insight:** Vijayawada generated the highest revenue, followed by Hyderabad. These cities could be considered when planning future marketing campaigns.

### 2.5 Monthly Revenue Analysis

| Month | Revenue | Growth |
|---|---:|---:|
| January 2026 | ₹53,790 | – |
| February 2026 | ₹85,800 | +59.51% |
| March 2026 | ₹12,950 | -84.91% |

**Insight:** February was the strongest sales month, with revenue increasing by 59.51% compared with January. March experienced a significant decline of 84.91%.

Further investigation into product demand, inventory availability, pricing and promotional activities could help identify possible reasons for the decline.

### 2.6 Product Performance Across Months

- Laptop generated ₹50,000 in January and ₹52,000 in February.
- Smartphone generated ₹24,000 in February but had no delivered sales in January or March.
- Office Chair generated ₹9,000 in February and ₹4,500 in March.
- Notebook consistently recorded sales in January and March.

**Insight:** The absence of Laptop and Smartphone revenue in March contributed significantly to the monthly revenue decline.

## 3. Business Recommendations

1. Focus on maintaining strong performance in the Electronics category.
2. Monitor inventory and demand for high-revenue products such as Laptops and Smartphones.
3. Explore strategies to increase repeat purchases.
4. Consider targeted marketing campaigns in high-performing cities.
5. Investigate the sharp revenue decline in March before making pricing or promotional decisions.

## 4. Tools and Technologies

- MySQL 8.0
- MySQL Workbench
- SQL
- Excel / CSV datasets

## 5. Conclusion

This project demonstrates how SQL can be used to analyze retail sales data and identify meaningful business insights.

The analysis covered revenue performance, product sales, customer purchasing behaviour, city-wise performance and monthly revenue trends.

The findings can help a business make more informed decisions about product performance, customer retention and sales planning.

**Note:** ShopSmart is a fictional business, and the dataset used in this project is synthetic. The findings are based on the sample data and should not be treated as actual business performance.