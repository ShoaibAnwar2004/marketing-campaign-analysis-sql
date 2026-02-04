# Marketing Campaign Performance Analysis (SQL & Google Sheets)

**Author:** Md Shoaib Anwar    
**Tools:** MySQL, Google Sheets  

---

## 📌 Project Overview

This project analyzes digital marketing campaign data to evaluate funnel performance, cost efficiency, and overall profitability. The goal is to understand how different campaigns perform across engagement, conversion, and revenue stages, and to derive actionable insights for data-driven marketing decisions.

## 🧰 Tools & Technologies

-MySQL
-Data validation
-Funnel and financial metric calculations
-Time-based analysis
-SQL views and window functions
-Google Sheets
-Dashboard creation
-Visual comparison of campaign performance
-Conditional formatting for quick insights

## 📁 Dataset Description

The dataset contains daily marketing performance data with the following fields:

-Campaign name and category
-Impressions, clicks, leads, and orders
-Marketing spend and revenue
-Campaign identifiers and dates
-Each row represents the performance of a specific campaign on a specific date.

## 🔍 Data Validation

Before analysis, the dataset was validated to ensure data quality and consistency:

-Checked for missing values in critical numerical columns
-Verified funnel logic (Impressions ≥ Clicks ≥ Leads ≥ Orders)
-Ensured no negative values in spend, revenue, or funnel metrics

Since the dataset was clean and structured, no additional data cleaning or imputation was required.

## 📊 Key Metrics Analyzed

The following marketing and business metrics were calculated using SQL:
-CTR (Click Through Rate)
-CPC (Cost Per Click)
-CPL (Cost Per Lead)
-CAC (Customer Acquisition Cost)
-AOV (Average Order Value)
-ROMI (Return on Marketing Investment)

Conversion Rates:

-Click → Lead
-Lead → Order

## 🧠 Analysis Approach

-Aggregated campaign-level and daily performance using SQL
-Built reusable SQL views for reporting and dashboard consumption
-Exported final datasets to Google Sheets for visualization
-Designed a clean dashboard to compare campaign efficiency

## 📈 Dashboard Overview

The Google Sheets dashboard highlights:

-Campaign-wise ROMI, revenue, and marketing spend
-Funnel efficiency across different campaigns
-Daily revenue and spend trends over time

📎 The dashboard link is available in the dashboard/ folder.

## ✅ Key Insights

Retargeting campaigns demonstrate stronger engagement compared to cold campaigns.

High revenue does not always translate into high profitability.

Funnel drop-offs significantly increase acquisition costs.

Campaigns with CAC higher than AOV indicate potential losses.

ROMI provides a more reliable success metric than revenue alone.


## 📁  Repository  Structure

marketing-campaign-analysis-sql/
│
├── sql/
│ └── marketing_analysis_sql
│
├── data/
│ └── marketing_campaign_dataset
│
├── dashboard/
│ └── marketing_dashboard_google_sheets_link.txt.txt
│
└── README.md


### 🔗 Quick Navigation
- 📂 **SQL Analysis Script:** [`sql/marketing_analysis.sql`](sql/marketing_analysis.sql)
- 📂 **Dataset:** [`data/marketing_campaign_dataset.csv`](data/marketing_campaign_dataset.csv)
- 📂 **Dashboard Link:** [`dashboard/marketing_dashboard_google_sheets_link.txt.txt`](dashboard/marketing_dashboard_google_sheets_link.txt.txt)


## 🎯 Conclusion

This project demonstrates an end-to-end marketing analytics workflow, from data validation and metric calculation in SQL to insight generation and dashboard visualization. The analysis focuses on translating raw performance data into meaningful business insights that can support strategic marketing decisions.