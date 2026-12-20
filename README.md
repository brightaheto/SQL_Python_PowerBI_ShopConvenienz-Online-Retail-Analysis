# SQL_Python_PowerBI_ShopConvenienz-Online-Retail-Analysis
Integration and analysing of multiple data sources to provide a comprehensive understanding of online retail performance.

## Project Overview
This project explores the business performance of **ShopConvenienz**, an online retail business, using SQL Server, Python and Power BI to investigate challenges identified by the marketing department.

The analysis focuses on declining customer engagement, decreasing conversion rates, high marketing expenditure with insufficient returns, and the need for a deeper understanding of customer feedback.

By analysing customer journeys, marketing engagement, customer reviews, sales transactions and geographical data, the project identifies business performance trends and provides actionable recommendations to improve conversions, customer satisfaction and revenue.

## Business Problems
The marketing department identified four major challenges:

- Declining customer engagement.
- Decreasing conversion rates.
- High marketing expenditure without the expected output.
- Limited understanding of customer feedback and sentiment.

## Project Objectives
The project was structured around four key objectives:

1. **Increase Conversion Rates:** Identify factors affecting conversions, examine customer journey drop-off points and recommend ways to optimise the purchasing funnel.
2. **Enhance Customer Engagement:** Evaluate the performance of different marketing content formats and identify those generating higher engagement.
3. **Improve Customer Feedback Scores:** Analyse customer reviews, identify recurring positive and negative themes, and recommend improvements.
4. **Grow Revenue:** Examine revenue trends across products, geographical locations and customer demographics to identify growth opportunities.

## Tools and Technologies

| Tool | Application |
|---|---|
| SQL Server | Database restoration, data cleaning, transformation and business analysis |
| Python | Customer review sentiment analysis |
| Pandas | Data manipulation and processing |
| VADER | Natural language sentiment analysis |
| Power BI | Data modelling, DAX calculations and interactive dashboards |
| Power Query | Data transformation and preparation |
| DAX | KPI calculations and time-based performance analysis |

## Data Sources

The analysis used six main database tables:

- **Customer Journey:** Tracks customer movement through the website, including browsing, product views, checkout and purchasing activities.
- **Customer Reviews:** Contains customer ratings and written feedback on purchased products.
- **Engagement Data:** Measures interactions with marketing content, including views, clicks and likes.
- **Customers:** Contains customer demographics and other customer information.
- **Geography:** Provides geographical information, including cities and countries.
- **Products:** Contains product names, categories and pricing information.

## Project Workflow

### 1. SQL Server – Data Cleaning and Transformation
The database was restored into SQL Server from a backup (.BAK) file. The six tables were checked, validated and prepared for analysis.

Key data cleaning and transformation activities included:

- Joining the Customers and Geography tables to incorporate geographical information and categorise customers by age.
- Categorising products into Low, Medium and High price bands.
- Addressing whitespace inconsistencies in customer review text.
- Standardising engagement content types, including Social Media, Blog Post, Video and Newsletter.
- Separating combined views and clicks into individual columns.
- Converting engagement dates into date values.
- Identifying and removing 79 duplicate records from the Customer Journey table using Common Table Expressions (CTEs) and `ROW_NUMBER()`.
- Handling missing customer journey durations by replacing NULL values with average durations calculated by visit date.
These transformations improved data consistency and prepared the dataset for subsequent analysis.

### 2. Python – Customer Review Sentiment Analysis
Python was used to perform sentiment analysis on customer reviews to better understand customer experiences beyond numerical ratings.

The analysis used:

- Pandas for data manipulation.
- VADER SentimentIntensityAnalyzer for analysing review text.

A custom sentiment scoring function was developed to calculate compound sentiment scores ranging from -1 (strongly negative) to +1 (strongly positive).
Customer reviews were categorised by combining the sentiment score with the numerical rating.

The resulting sentiment classifications included:
- Positive
- Mixed Positive
- Mixed Negative
- Negative
- Neutral

Sentiment scores were also grouped into four sentiment buckets to support further analysis and visualisation.
The enriched customer review dataset was exported to CSV and used in the Power BI reporting model.

### 3. Power BI – Data Modelling and Visualisation
The cleaned datasets were imported from SQL Server into Power BI.

A data model was established by creating relationships between the relevant fact and dimension tables. A comprehensive calendar table was also created to support time-based analysis.

Interactive dashboards were developed across four main analytical areas.

#### A. Business Overview

The overview dashboard provides a high-level picture of business performance, focusing on:

- Overall conversion rate.
- Click rate.
- Total views, clicks and likes.
- Average customer rating.
- Monthly engagement and conversion trends.
- Product-level conversion performance.

#### B. Conversion Analysis
This dashboard examines the effectiveness of the customer purchasing journey.

Key areas include:
- Conversion rates by month.
- Conversion performance by product.
- Customer journey stages and drop-off points.
- Monthly conversion fluctuations.
- Identification of high- and low-converting products.

#### C. Social Media and Content Analysis
This dashboard evaluates marketing content performance and customer engagement.

The analysis covers:
- Monthly views, clicks and likes.
- Engagement trends across content types.
- Product-level content engagement.
- Monthly performance comparisons.
- Identification of high- and low-performing products.

#### D. Customer Reviews and Sentiment Analysis
This dashboard explores customer satisfaction using numerical ratings and sentiment classifications.

Key areas include:
- Average customer rating.
- Distribution of customer ratings.
- Positive, negative and mixed sentiment categories.
- Monthly customer feedback trends.
- Customer review patterns across products.

#### E. Revenue Analysis
The revenue dashboard examines business performance across time, products, geographical locations and customer demographics.
The analysis includes:

- Total revenue and monthly revenue trends.
- Revenue by product.
- Revenue by city.
- Revenue by age category.
- Revenue by gender.
- Month-on-month and year-on-year revenue comparisons.

## Key Business Insights
### 1. Overall Business Performance
<img width="1197" height="677" alt="Overview Page" src="https://github.com/user-attachments/assets/7b6cea7c-19e0-43c6-b6d7-e23395d7ab0b" />

- Total marketing engagement reached approximately **12 million views, 2 million clicks and 529,000 likes**.
- Overall conversion rate stood at **9.6%**.
- Average customer rating was **3.69 out of 5**, indicating opportunities to improve customer satisfaction.

### 2. Conversion Performance
<img width="1197" height="677" alt="Conversion" src="https://github.com/user-attachments/assets/1e9a9dbf-575b-4e78-bd6f-936b8dc3b28d" />

- January recorded the highest monthly conversion rate at **17.3%**, while October recorded the lowest at **6.1%**.
- Hockey Sticks achieved the highest product conversion rate at **15.5%**.
- Ski Boots and Baseball Gloves followed with conversion rates of **14.6%** and **13.7%**, respectively.
- Swimming Goggles recorded the lowest conversion rate at **5.6%**, followed by Running Shoes at **6.3%**.
- Of approximately 2.07K customer journey views, only 200 resulted in purchases, highlighting significant customer drop-off.

### 3. Social Media and Content Performance
<img width="1206" height="677" alt="Social media and content" src="https://github.com/user-attachments/assets/08c8b045-e0b8-49a0-8492-e5b15fb01a4a" />

- Monthly views declined from approximately **1.25 million in January to 729,000 in December**.
- April recorded the highest monthly views at approximately **1.26 million**.
- Blog posts performed strongly across several months, while video and newsletters showed varying engagement levels.
- Basketball generated the highest product-level views at approximately **676K**, followed by Running Shoes (661K) and Climbing Rope (644K).
- Surfboard and Fitness Tracker recorded comparatively lower engagement, with approximately 499K and 505K views, respectively.

### 4. Customer Reviews and Sentiment
<img width="1202" height="677" alt="Customer Review" src="https://github.com/user-attachments/assets/8a00ca28-353d-4148-8f86-9a920f61b7bd" />

- Average customer rating was **3.69/5**.
- Most customers provided positive ratings, with 431 four-star reviews and 409 five-star reviews.
- Approximately 233 customers gave one- or two-star ratings.
- Positive sentiment dominated, with approximately **3.8K positive classifications**.
- Positive feedback frequently highlighted fast delivery, good packaging and helpful customer service.
- Negative feedback commonly mentioned product defects, misleading product colours and poor customer service.
- Positive reviews peaked in April at 366 before declining to 277 in December.

### 5. Revenue Performance
<img width="1202" height="677" alt="Revenue analysis" src="https://github.com/user-attachments/assets/b950642a-9bfb-4408-a16c-3e30f1059e71" />

- Total revenue reached approximately **$43.9K**.
- Revenue increased by **48.8% year-on-year** and **2.1% compared with the previous month**.
- January generated the highest monthly revenue at approximately **$6.0K**, while November recorded the lowest at $2.4K.
- Cycling Helmets generated the highest product revenue at approximately **$5.67K**, followed by Climbing Ropes ($4.92K) and Yoga Mats ($4.85K).
- Madrid generated the highest geographical revenue at approximately **$9.2K**, while Paris recorded the lowest at $2.0K.
- Adult customers contributed 71.3% of total revenue, followed by older customers at 24.9% and young adults at 3.9%.
- Female customers accounted for 55.3% of revenue, compared with 44.7% generated by male customers.

## Business Recommendations

Based on the findings, the following recommendations were proposed.

### Conversion Optimisation

- Optimise product pages and simplify the checkout process to reduce customer drop-off.
- Prioritise high-converting products to maximise sales opportunities.
- Review pricing and marketing strategies for low-performing products.
- Investigate the factors behind January's strong conversion performance and replicate successful strategies during weaker months.

### Marketing and Customer Engagement

- Investigate the decline in monthly engagement and refresh content strategies.
- Prioritise high-performing content formats and products.
- Improve underperforming content through targeted campaigns.
- Analyse April's successful activities and replicate effective engagement strategies.
- Strengthen social media campaigns to increase clicks, likes and audience retention.

### Customer Satisfaction

- Address recurring complaints about defective products.
- Improve customer service and resolve negative customer experiences promptly.
- Maintain strengths in delivery reliability and product packaging.
- Monitor customer sentiment regularly to identify emerging issues.
- Use customer feedback to improve product quality and encourage repeat purchases.

### Revenue Growth

- Investigate declining monthly revenue and introduce targeted promotional campaigns.
- Prioritise high-revenue products to maximise sales opportunities.
- Strengthen marketing efforts in underperforming geographical locations.
- Develop personalised campaigns targeting adult and female customer segments.
- Analyse Madrid's successful sales performance to identify strategies that could be replicated elsewhere.

## Skills Demonstrated
This project demonstrates practical capabilities in:

- SQL querying and relational database management.
- Data cleaning, transformation and validation.
- SQL joins, CTEs and window functions.
- Data deduplication and missing-value treatment.
- Python programming and Pandas.
- Natural language processing and sentiment analysis.
- Data modelling and relationship management.
- Power BI dashboard development.
- DAX measures and time-intelligence calculations.
- Business intelligence, data storytelling and insight generation.
- Translating analytical findings into business recommendations.

## Project Outcome
By combining SQL-based data preparation, Python sentiment analysis and Power BI visualisation, the analysis provides insights into customer behaviour, marketing engagement, conversion performance, customer satisfaction and revenue generation.

Most importantly, the project translates data into practical recommendations that can support more informed marketing decisions, improve customer experiences and strengthen business performance.

---

**Tools:** SQL Server | Python | Pandas | VADER | Power BI | DAX

**Project:** ShopConvenienz Online Retail Business Analysis
