# Data Analytics Portfolio

SQL, Power BI and Excel projects by **Azmarah Rizvi**, a data analyst based in Dubai.

Each project starts from raw data and ends with something a business user can act on: cleaned datasets, answers to management questions, and interactive dashboards with clear KPIs.

**Skills shown:** SQL (joins, CTEs, window functions, CASE, data cleaning) · Power BI (Power Query, DAX, data modelling, parameters) · Excel · KPI design · business insights

---

## Projects

| Project | Tools | What it shows |
| --- | --- | --- |
| [Consumer Goods Ad-Hoc Insights](Projects/Ad-Hoc-Insights) | MySQL | Answering 10 management questions with SQL |
| [Sales Report (SQL + Power BI)](Projects/Sales-Dashboard-SQL-PowerBI) | MySQL, Power BI | Connecting Power BI to SQL, parameterised queries, sales KPIs |
| [HR Analytics Dashboard](Projects/HR-Analytics-Dashboard) | Excel, Power BI | Combining and reshaping messy attendance sheets, HR KPIs |
| [Power BI Practice: Kevin Cookie Company](Practice/PowerBI-Practice) | Excel, Power BI | DAX measures, revenue, cost and profit analysis |
| [SQL Practice: COVID and Housing](Practice/SQL-Practice) | SQL Server | Data exploration and data cleaning in SQL |

---

### 1. Consumer Goods Ad-Hoc Insights (SQL)

*Codebasics Resume Project Challenge.* AtliQ Hardware, a computer hardware company, needed quick answers to 10 business questions from its sales database: six tables covering customers, products, prices, manufacturing costs, discounts and monthly sales.

- Answered questions such as unique product growth from 2020 to 2021, the products with the highest and lowest manufacturing costs, the top customers by pre-invoice discount in India, monthly gross sales, the best-selling quarter, each channel's share of gross sales, and the top 3 products in each division.
- **SQL used:** joins across fact and dimension tables, CTEs, `CASE WHEN`, aggregations, percentage calculations and window functions (`ROW_NUMBER() OVER (PARTITION BY …)`).
- 📄 Files: `Queries.sql`, `Metadata.txt` (data dictionary), `ad-hoc-requests.pdf` (the questions).

### 2. Sales Report: SQL with Power BI

*Guided project.* A sales dashboard for a chocolate company, built on a MySQL database.

![Sales dashboard](images/sales-dashboard.png)

- Connected Power BI directly to **MySQL**, and explored the data with SQL first (joins across sales, geography and products).
- **DAX measures:** Total Sales, Total Boxes, Shipment Count, Low Box Shipments (under 50 boxes) and LBS %.
- **Parameterised queries** in Power Query, so the report updates for a chosen product or date range.
- Visuals: sales by country, sales over time, and a salesperson performance table.
- 📄 Files: `Sales.sql`, `Sales Report.pbix`, and a PDF report explaining each insight.

### 3. HR Analytics Dashboard

*Guided project.* An attendance dashboard to help HR plan office days and spot unusual sick-leave patterns.

![HR dashboard](images/hr-dashboard.png)

- **Requirements:** work-from-home vs office preferences, weekly attendance, and sick-leave percentage.
- **Power Query:** combined monthly Excel sheets that each had different column names, by building a reusable transformation template and **unpivoting** the date columns into one clean date column. This also works for future months.
- **KPIs:** Presence %, WFH % and Sick Leave %, by employee, by weekday and over time.
- 📄 Files: `HR Dashboard.pbix`, the masked attendance data (`.xlsx`) and a PDF explaining the method.

### 4. Power BI Practice: Kevin Cookie Company

*Guided practice.* A revenue, cost and profit dashboard for a cookie company.

![Kevin Cookie Company dashboard](images/kevin-cookie-dashboard.png)

- **DAX measures:** units sold, order count, distinct customers, total profit and profit margin.
- Analysis by cookie type, customer, quarter and day of the week.
- 📄 Files: `Kevin Cookie Company Dashboard.pbix`, `DAX Tutorial Dashboard.pbix`, the Excel source data and a PDF report.

### 5. SQL Practice: COVID Data Exploration and Housing Data Cleaning

*Guided practice*, in SQL Server.

- **COVID data exploration:** infection and death rates by country and continent, vaccination progress using **window functions** (rolling totals), **CTEs**, **temp tables** and **views** for later visualisation.
- **Nashville housing data cleaning:** standardised date formats, filled missing property addresses using self-joins, split addresses into street, city and state (`SUBSTRING`, `CHARINDEX`, `PARSENAME`), and removed duplicates with `ROW_NUMBER()`.
- 📄 Files: `Data Exploration.sql`, `Data Cleaning.sql`, and the source datasets (`.xlsx`).

---

## How to view the dashboards

- **Screenshots** are shown above. Each project folder also has a PDF report explaining the insights.
- **The interactive version:** download the `.pbix` file and open it in [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (free).

## About me

Data analyst and AI engineer with 2.5 years of experience at OctopusBI and Qoria, building SQL data models, ETL pipelines and Power BI dashboards. B.Sc. (Hons) in IT, specialising in Data Science (First Class).

[LinkedIn](https://linkedin.com/in/azmarahrizvi) · azmarahrizvi22@gmail.com
