# Google Merchandise Store Analysis

An end-to-end e-commerce website analytics project focused on understanding website traffic, user engagement, traffic sources, and purchase conversion performance using Google Analytics 4 sample data.

## Project Overview

This project analyzes website analytics data from the **Google Merchandise Store**, using the publicly available Google Analytics 4 (GA4) sample dataset hosted on Google BigQuery.

The analysis covers a three-month period, from **November 1, 2020, to January 31, 2021**.

The objective is to transform website analytics data into meaningful business insights by examining visitor activity, traffic acquisition, engagement patterns, and the e-commerce conversion funnel.

The project follows an end-to-end data analytics workflow, starting with data exploration and preparation, followed by SQL-based analysis and data visualization in Power BI.

## Business Objectives

The analysis aims to answer the following business questions:

1. How does website traffic change over time?
2. Which days of the week attract the most website visitors?
3. Which traffic sources generate the most users and sessions?
4. How does website engagement change over time?
5. At which stage do users drop off in the e-commerce conversion funnel?
6. Which website pages receive the most views?
7. How is website activity distributed across different devices?
8. How does daily revenue change throughout the analysis period?

## Dataset

**Source:** Google Analytics 4 – Google Merchandise Store sample dataset

**Platform:** Google BigQuery Public Dataset

**Dataset ID:** `bigquery-public-data.ga4_obfuscated_sample_ecommerce`

**Analysis Period:** November 1, 2020 – January 31, 2021

The dataset contains anonymized e-commerce event data, including user activity, traffic acquisition, product interactions, and purchase events.

The project uses several analytical datasets:

| Dataset | Description |
|---|---|
| `daily_traffic.csv` | Daily website traffic, users, sessions, page views, and purchasers |
| `traffic_sources.csv` | Website traffic performance by source, medium, and campaign |
| `conversion_funnel.csv` | User activity across key e-commerce funnel events |
| `top_pages.csv` | Website pages ranked by performance |
| `top_pages_clean.csv` | Cleaned version of the top pages dataset |
| `device_analysis.csv` | Website activity by device category |
| `daily_revenue.csv` | Daily e-commerce revenue performance |

**Note:** The source dataset is obfuscated sample data. Results should be interpreted as analytical findings from the sample dataset rather than a representation of the store's current business performance.

## Tools & Technologies

- **Google BigQuery** – Source data exploration and retrieval.
- **Python** – Data inspection, preprocessing, and data preparation.
- **Pandas** – Data manipulation and cleaning.
- **PostgreSQL** – Data storage, table creation, data cleaning, and analytical SQL queries.
- **Power BI** – Interactive dashboard development and data visualization.
- **Jupyter Notebook** – Data exploration and documentation.

## Project Workflow

### 1. Data Extraction

Retrieved the required e-commerce analytics data from the Google Analytics 4 public sample dataset in BigQuery.

Selected relevant event data and dimensions to support the business questions.

### 2. Data Exploration & Preparation

Used Python and Pandas to inspect the extracted datasets, understand their structure, and prepare them for further analysis.

The preparation process included checking data types, examining data quality, and organizing datasets into analytical tables.

### 3. Data Storage & SQL Analysis

Imported the prepared datasets into PostgreSQL for structured data management and analysis.

SQL was used to create tables, prepare analytical datasets, and answer business questions related to traffic, engagement, conversion, and page performance.

### 4. Dashboard Development

Developed an interactive Power BI dashboard to present the analysis results through key performance indicators and visualizations.

The dashboard provides an overview of website performance and allows users to explore different aspects of the store's analytics.

### 5. Business Insights

Interpreted the analytical results to identify traffic patterns, engagement behavior, acquisition channel performance, and potential conversion bottlenecks.

## Dashboard

The Power BI dashboard is designed to provide a consolidated overview of website performance.

### Key Performance Indicators

- Total Users
- Total Sessions
- Page Views
- Purchasers

### Dashboard Visualizations

| Visualization | Purpose |
|---|---|
| Daily Website Traffic Trend | Monitor website traffic patterns over time |
| Average Daily Users by Day of Week | Identify differences in visitor activity across weekdays |
| Traffic by Source | Compare traffic acquisition performance |
| User Engagement Analysis | Evaluate page views per session and events per user |
| E-commerce Conversion Funnel | Examine user activity across purchase stages |
| Top 10 Performing Pages | Identify pages with the highest page views |

### Dashboard Preview

<img width="12150" height="6900" alt="google_merch dashboard(1)_page-0001" src="https://github.com/user-attachments/assets/5dd3185f-ec9a-4f31-862d-89ba1b184e5d" />

## Repository Structure

```text
google-merch-store-analysis/
│
├── dataset/
│   ├── conversion_funnel.csv
│   ├── daily_revenue.csv
│   ├── daily_traffic.csv
│   ├── device_analysis.csv
│   ├── top_pages.csv
│   ├── top_pages_clean.csv
│   └── traffic_sources.csv
│
├── sql/
│   ├── create_table.sql
│   └── googlemerch_analysis.sql
│
├── googlemerch.ipynb
└── README.md
```

## Key Analytical Considerations

- The analysis uses aggregated datasets prepared from GA4 event data.
- User counts from daily aggregated records should not be summed to represent distinct users across the entire analysis period.
- Conversion funnel metrics represent users associated with individual events. They should not automatically be interpreted as verified sequential user journeys.
- Traffic source analysis is based on the available source, medium, and campaign dimensions.
- Advertising spend and marketing ROI are outside the scope of this analysis because the required spend data is not included in the selected datasets.

## Project Outcomes

This project demonstrates an end-to-end data analytics workflow, combining data extraction, Python-based preparation, PostgreSQL analysis, and Power BI visualization.

It also demonstrates how website analytics data can be transformed into business-oriented metrics to support better understanding of e-commerce traffic, user engagement, and conversion performance.

## Author

**Alghifarrr**

[GitHub Profile](https://github.com/Alghifarrr)
