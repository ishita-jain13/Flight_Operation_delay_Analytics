# Flight Operations & Delay Analytics

An end-to-end data analytics project exploring flight operations, airline performance, departure delays, airport trends, and cancellation patterns using Excel, PostgreSQL, Python, and Power BI.

## Project Overview

This project analyzes flight operations data to identify patterns in flight delays, compare airline performance, evaluate airport-level operations, and understand cancellation trends.

The project follows an end-to-end analytics workflow, starting with data validation and exploration, followed by SQL analysis, Python-based exploratory data analysis, and an interactive Power BI dashboard.

## Business Objectives

- Evaluate flight performance across different airlines.
- Identify weekdays and departure hours associated with higher delays.
- Compare departure delays across origin airports.
- Analyze flight cancellations and their recorded reasons.
- Examine the distribution of delay minutes across different delay categories.
- Present actionable operational insights through interactive dashboards.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data exploration, PivotTables, charts and reporting |
| PostgreSQL | Data validation, querying and business analysis |
| pgAdmin 4 | SQL query execution and database management |
| Python | Data cleaning, exploratory data analysis and visualization |
| Pandas & NumPy | Data manipulation and analysis |
| Matplotlib & Seaborn | Data visualization |
| Power BI | Interactive dashboard development |

## Dataset Overview

The dataset contains **314,627 flight records** and **24 columns** covering flight schedules, airline information, routes, operational status, delays and cancellation details.

Key attributes include:

- Flight information: `flight_id`, `flight_date`
- Airline details: `airline_code`, `airline_name`
- Airport details: `origin_airport`, `dest_airport`
- Schedule information: `scheduled_departure_hour`, `day_of_week`
- Flight status: `status`
- Delay information: `departure_delay_minutes`, `arrival_delay_minutes`
- Delay categories: carrier, weather, NAS, security and late aircraft delays
- Cancellation details: `cancellation_reason`

### Flight Status Distribution

| Flight Status | Number of Flights |
|---|---:|
| Completed | 309,873 |
| Cancelled | 3,973 |
| Diverted | 781 |
| **Total** | **314,627** |

## Project Workflow

## Excel Analysis

The project uses Microsoft Excel for data quality assessment, PivotTable analysis, visualizations and business reporting.

**[View / Download Excel Workbook](https://docs.google.com/spreadsheets/d/15_Ju3JeZsptQdMyUJt_o-0c_6Ffa02gE/edit?usp=sharing)**

### 2. SQL Analysis — PostgreSQL

Performed structured analysis using 35 SQL queries organized into eight categories:

1. Data Validation
2. Basic Analysis
3. Airline Analysis
4. Time Analysis
5. Airport & Route Analysis
6. Delay Cause Analysis
7. Advanced Analysis
8. Business Analysis

SQL concepts used include:
- Aggregate functions
- GROUP BY and HAVING
- CASE statements
- Joins
- Common Table Expressions (CTEs)
- Window functions
- Ranking and comparative analysis

Selected query results were exported as CSV files.

### 3. Python Exploratory Data Analysis

Used Python to perform data exploration and investigate operational patterns.

**Libraries:** Pandas, NumPy, Matplotlib and Seaborn.

Analysis included:
- Data structure and missing-value assessment
- Flight status distribution
- Airline-wise delay analysis
- Weekday and hourly delay patterns
- Airport-level performance
- Cancellation reason analysis
- Delay category analysis

Created six analysis output files and six visualizations.

### 4. Power BI Dashboard

Developed an interactive four-page dashboard using a dimensional data model containing a fact table and supporting dimension tables.

**Page 1 — Executive Overview**
- Key operational KPIs
- Monthly flight volume
- Flight status distribution
- Average departure delay by weekday

**Page 2 — Airline Performance**
- Airline-wise flight volume
- Average departure and arrival delays
- Flight volume versus departure delay
- Airline performance summary

**Page 3 — Airport & Time Analysis**
- Airport-wise departure delays
- Flight volume by departure hour
- Average departure delay by hour

**Page 4 — Delay & Cancellation Analysis**
- Cancelled flights and cancellation rate
- Weather-related cancellations
- Monthly cancellation trend
- Cancellation reason distribution
- Total recorded delay minutes by category

Interactive slicers and synchronized filters allow users to explore the report.

## Key Findings

- The dataset contains 314,627 flights, of which 309,873 were completed.
- Approximately 1.26% of flights were cancelled.
- Weather was the most frequently recorded cancellation reason, with 2,516 cancellations.
- Frontier Airlines recorded an average departure delay of approximately 20.64 minutes in the analyzed data.
- Sunday recorded the highest average departure delay among weekdays, at approximately 18.39 minutes.
- Tuesday recorded the lowest average departure delay among weekdays, at approximately 12.25 minutes.
- The 6 PM departure hour recorded the highest average departure delay, at approximately 26.27 minutes.
- DFW recorded the highest average departure delay among the analyzed origin airports, at approximately 20.14 minutes.

*These findings describe patterns in the analyzed dataset and should not be interpreted as proof of causation. Comparisons can also be affected by sample sizes and missing values.*

## Power BI Dashboard

The interactive Power BI report contains four pages covering executive insights, airline performance, airport and time analysis, and delay and cancellation patterns.

**[View / Download Power BI Dashboard](https://drive.google.com/file/d/1HzLHuCWJiPDZBRdcnAG4QCVTH2u1ZLCN/view?usp=drive_link)**

*Note: Download the `.pbix` file and open it using Microsoft Power BI Desktop to explore the interactive report.*

## Dashboard Screenshots

### Executive Overview
![Executive Overview](PowerBI/screenshots/01_executive_overview.png)

### Airline Performance
![Airline Performance](PowerBI/screenshots/02_airline_performance.png)

### Airport & Time Analysis
![Airport & Time Analysis](PowerBI/screenshots/03_airport_time_analysis.png)

### Delay & Cancellation Analysis
![Delay & Cancellation Analysis](PowerBI/screenshots/04_delay_cancellation_analysis.png)

### Data Model
![Power BI Data Model](PowerBI/screenshots/05_data_model.png)

## Repository Structure

```text
flight-operations-delay-analytics/
│
├── Excel/
│   └── Flight_Operations_Analytics.xlsx
│
├── SQL/
│   ├── 01_data_validation.sql
│   ├── 02_basic_analysis.sql
│   ├── 03_airline_analysis.sql
│   ├── 04_time_analysis.sql
│   ├── 05_airport_route_analysis.sql
│   ├── 06_delay_cause_analysis.sql
│   ├── 07_advanced_analysis.sql
│   └── 08_business_analysis.sql
│
├── Python/
│   ├── flight_analysis.ipynb
│   ├── analysis_outputs/
│   └── visualizations/
│
├── PowerBI/
│   ├── Flight_Operations_Analytics.pbix
│   └── screenshots/
│
├── Results/
│   ├── csv/
│   └── screenshots/
│
├── README.md
└── .gitignore
```

## Skills Demonstrated

- Data Cleaning & Data Quality Assessment
- Exploratory Data Analysis
- SQL Querying and Business Analysis
- Excel Reporting and PivotTables
- Python Data Analysis
- Data Visualization
- Power BI Dashboard Development
- KPI Analysis
- Translating Data into Business Insights

## Conclusion

This project demonstrates an end-to-end data analytics workflow, combining multiple analytical tools to transform raw flight operations data into structured analysis, meaningful insights and interactive visual reports.

**The objective was not just to analyze flight data, but to understand operational patterns and communicate findings through data-driven reporting.**
