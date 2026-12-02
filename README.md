# 📊 Marketing Campaign Performance Dashboard (SQL + Excel + Power BI)

An end-to-end marketing analytics solution that consolidates raw campaign logs from **MySQL**, combines them with planned budgets in **Excel**, and visualizes KPIs in **Power BI**.

![Dashboard Preview](Screenshot%202026-12-02%20194057.png)

## 🛠️ Tech Stack & Workflow
* **MySQL:** Cleaned raw campaign logs (`TRIM`, `UPPER`) and built an aggregated view (`vw_campaign_performance`) to optimize query performance.
* **Microsoft Excel:** Maintained structured campaign budget and target ROAS lookup tables (`tbl_Budgets`).
* **Power BI:** Built a Star Schema data model (`Dim_Date`, `Dim_Channel`, `Dim_Campaign`) and wrote DAX measures for **ROI %**, **CPA**, **CTR %**, **Conversion Rate %**, and **Budget Variance**.

## 🗂️ Data Model (Star Schema)
![Data Model](Screenshot%202026-12-02%20195026.png)

## 📈 Key Business Insights
* **Top Performing Channel:** Email generated the highest ROI and lowest Cost Per Acquisition (CPA).
* **Budget Tracking:** Identified channels exceeding planned monthly budgets using dynamic Budget Variance tracking.
*
