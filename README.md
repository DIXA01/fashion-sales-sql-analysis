Fashion Sales SQL Analysis

This project analyzes a European fashion e-commerce sales dataset using SQLite and DB Browser for SQLite.

Dataset
- Source: [European Fashion E-commerce Dataset on Kaggle](https://www.kaggle.com/)  
- Not included here due to size and licensing.  
- This repo focuses on the SQL queries and CSV outputs only.  

Analysis
1. Revenue by channel– Which sales channel generates the most revenue?
2. Campaign performance – Which marketing campaigns perform better?
3. Price bands – How are products distributed across different price bands?
4. Discount bands – How do discount levels affect revenue?
5. Channel × Discount bands – How discounts vary by sales channel.

Files
- queries.sql → all SQL queries used in this analysis
- outputs/ → exported CSV results:
  - revenue_by_channel.csv
  - campaign_performance.csv
  - price_bands.csv
  - discount_bands.csv
  - channel_by_discount_band.csv

Key Insights (sample – replace with your findings)
- The mobile app generated the highest revenue with lower discounts compared to other channels.
- Discount-heavy campaigns** increased volume but reduced margins.
- Most transactions occurred in the 20–40 price band.

👨‍💻 Built with:  
- SQLite (via DB Browser for SQLite)  
- Kaggle dataset (sales transactions)  
- CSV outputs for easy sharing and reproducibility
