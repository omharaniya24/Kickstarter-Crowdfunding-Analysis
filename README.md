# Kickstarter Crowdfunding Analysis

## 📌 Project Overview

The **Kickstarter Crowdfunding Analysis** project is an end-to-end data analytics solution designed to analyze crowdfunding campaign performance and identify the factors that contribute to campaign success. The project combines **Excel, MySQL, Tableau, and Power BI** to transform raw crowdfunding data into meaningful business insights through interactive dashboards, KPI tracking, and trend analysis.

The analysis focuses on campaign success rates, funding behavior, category performance, backer engagement, and geographic trends to help stakeholders understand what drives successful crowdfunding campaigns.

---

## 🎯 Problem Statement

Crowdfunding platforms host thousands of campaigns across multiple categories, countries, and funding goals. Understanding why some campaigns succeed while others fail can be challenging due to the large volume of data and varying project characteristics.

This project aims to answer the following business questions:

* Which project categories are most successful?
* What percentage of projects achieve their funding goals?
* Which countries and cities contribute the highest number of successful campaigns?
* How do funding trends change over time?
* What funding goal ranges are associated with higher success rates?
* Which factors influence campaign performance the most?

---

## 🛠 Tools & Technologies Used

| Tool                | Purpose                                 |
| ------------------- | --------------------------------------- |
| Excel / Power Query | Data Cleaning & Transformation          |
| MySQL               | Data Processing & Analysis              |
| Tableau             | Interactive Dashboard Development       |
| Power BI            | KPI Dashboard & Business Intelligence   |
| GitHub              | Project Documentation & Version Control |

---

## 📂 Project Structure

```text
Kickstarter-Crowdfunding-Analysis
│
├── Dataset
├── Excel
├── SQL
├── Tableau
├── PowerBI
├── Images
├── Presentation
└── README.md
```

---

## 📊 Dataset Information

| Attribute        | Details                                                              |
| ---------------- | -------------------------------------------------------------------- |
| Dataset Name     | Crowdfunding Projects Dataset                                        |
| Data Type        | Structured Tabular Data                                              |
| Records Analyzed | 366K+ Projects                                                       |
| File Format      | CSV / Excel                                                          |
| Analysis Focus   | Funding Performance & Success Analysis                               |
| Analysis Areas   | Success Rate, Funding Trends, Category Performance, Backers Analysis |

---

## 🧹 Data Cleaning & Preparation

The following preprocessing activities were performed before analysis:

* Removed duplicate records
* Handled missing and null values
* Standardized column names
* Corrected inconsistent formats
* Converted date fields into proper date format
* Cleaned category and country fields
* Removed invalid records
* Validated data quality before analysis

### Currency Standardization

The dataset contained multiple international currencies such as:

* USD
* GBP
* EUR
* INR
* CAD

To ensure consistent analysis:

* Funding Goal values were standardized
* Pledged Amount values were standardized
* All calculations were performed using normalized currency values

---

## 📈 Key Performance Indicators (KPIs)

| KPI                        | Value         |
| -------------------------- | ------------- |
| Total Projects             | 366K+         |
| Successful Projects        | 140K+         |
| Failed Projects            | 188K+         |
| Success Rate               | 38.35%        |
| Total Funding Raised       | $4 Billion+   |
| Successful Funding Raised  | $1 Billion+   |
| Total Backers              | 44.52 Million |
| Successful Project Backers | 39.97 Million |
| Average Campaign Duration  | ~80 Days      |

---

## 📊 Dashboard Features

### Power BI Dashboard

* Interactive KPI Cards
* Success Rate Analysis
* Funding Trend Analysis
* Goal Range Analysis
* Category Performance Analysis
* Country & City Analysis
* Dynamic Filters & Slicers

### Tableau Dashboard

* Interactive Visualizations
* Funding Trend Tracking
* Category Comparison
* Geographic Analysis
* Backer Participation Insights
* Drill-Down Analysis

---

## 🔍 Key Insights & Findings

### Overall Campaign Performance

* More than 366K crowdfunding campaigns were analyzed.
* Total funding raised exceeded $4 Billion.
* Overall campaign success rate was 38.35%.
* Less than half of all campaigns achieved their funding goals.

### Funding & Backer Insights

* Successful projects generated nearly $1 Billion in funding.
* Total backer participation exceeded 44 Million supporters.
* Projects with higher backer engagement showed significantly better success rates.

### Category Performance

Top performing categories include:

1. Product Design
2. Tabletop Games
3. Music
4. Documentary
5. Technology

Product Design generated approximately $699 Million in funding and recorded the highest project volume among all categories.

### Geographic Insights

Top contributing locations include:

* Los Angeles, California
* New York, New York
* London, United Kingdom

These locations recorded the highest number of crowdfunding campaigns.

### Goal Range Analysis

| Goal Range     | Success Rate |
| -------------- | ------------ |
| Low Goal       | 45.84%       |
| Medium Goal    | 31.21%       |
| High Goal      | 17.16%       |
| Very High Goal | 7.64%        |

Projects with lower funding goals demonstrated significantly higher success rates.

---

## 💡 Business Recommendations

### 1. Set Realistic Funding Goals

Campaigns with lower and moderate funding targets achieved substantially better success rates.

### 2. Improve Backer Engagement

Higher supporter participation strongly correlates with campaign success.

### 3. Focus on High-Performing Categories

Categories such as Product Design, Technology, Music, and Tabletop Games consistently outperform others.

### 4. Use Data-Driven Campaign Planning

Historical performance data can be leveraged to optimize campaign strategies and improve fundraising outcomes.

### 5. Expand Geographic Reach

Targeting high-performing regions may increase visibility and funding opportunities.

---

## ⚡ Challenges Faced

| Challenge                   | Solution                                  |
| --------------------------- | ----------------------------------------- |
| Large dataset import issues | Cleaned and validated data before loading |
| Null values and duplicates  | Applied data cleaning procedures          |
| Multiple currencies         | Standardized currency values              |
| Inconsistent date formats   | Created proper date fields                |
| KPI calculation issues      | Validated calculations using SQL          |
| Dashboard alignment issues  | Optimized dashboard layouts               |
| Overcrowded visualizations  | Simplified chart designs                  |

---

## 🎓 Skills Demonstrated

### Data Analytics

* Data Cleaning
* Data Transformation
* KPI Development
* Exploratory Data Analysis
* Business Intelligence

### SQL

* Data Extraction
* Aggregation
* Filtering
* KPI Calculations

### Power BI

* DAX Measures
* Data Modeling
* Interactive Dashboards
* KPI Reporting

### Tableau

* Calculated Fields
* Interactive Visualizations
* Dashboard Design
* Trend Analysis

---

## 🚀 Project Outcome

The Crowdfunding Analytics Dashboard successfully transformed raw crowdfunding campaign data into actionable business insights. By integrating data cleaning, SQL analysis, KPI development, and dashboard visualization techniques, the project provides a comprehensive understanding of crowdfunding success factors and supports data-driven decision-making.

---

## 👨‍💻 Author

**Om Haraniya**


