
# Healthcare Analytics & Patient Insights Dashboard

An end-to-end healthcare analytics project using **Python, MySQL, SQL, and Power BI** to explore patient demographics, healthcare encounters, medical conditions, and financial insights.

## Project Overview

This project transforms healthcare data into meaningful insights through data exploration, data cleaning, SQL analysis, and interactive Power BI visualizations.

## Technologies Used

- **Python:** Data exploration, quality checks, and data cleaning
- **Pandas & NumPy:** Data processing
- **MySQL:** Relational database management
- **SQL:** Data analysis and analytical views
- **Power BI:** Interactive dashboards and data visualization
- **DAX:** Calculated measures and analytical metrics

## Dataset Overview

| Dataset | Records |
|---|---:|
| Patients | 1,171 |
| Encounters | 53,346 |
| Conditions | 8,376 |
| **Total** | **62,893** |

## Project Workflow

1. Explore the original healthcare datasets using Python.
2. Perform data quality checks.
3. Clean and prepare the datasets.
4. Import the cleaned data into MySQL.
5. Perform SQL-based healthcare and financial analysis.
6. Create analytical SQL views.
7. Build an interactive Power BI dashboard.

## Power BI Dashboard

The dashboard contains three analytical pages.

### 1. Executive Overview
- Patient and encounter KPIs
- Annual healthcare encounter trends
- Encounter distribution by type
- Claim cost and payer coverage
- Most common health conditions

### 2. Patient & Encounter Analysis
- Gender and marital status distribution
- Patient age groups
- Patient distribution by city
- Encounter class analysis
- Annual patient encounter trends

### 3. Conditions & Financial Analysis
- Most common health conditions
- Claim cost by encounter type
- Payer coverage by encounter type
- Remaining amount not covered by recorded payer coverage
- Overall payer coverage percentage

## Key Insights

| Metric | Result |
|---|---:|
| Total Patients | 1,171 |
| Total Encounters | 53,346 |
| Total Claim Cost | 6,868,312.95 |
| Total Payer Coverage | 3,307,391.57 |
| Payer Coverage | 48.15% |
| Remaining Amount | 3,560,921.38 |

*The remaining amount is calculated as total claim cost minus recorded payer coverage. It does not necessarily represent patient out-of-pocket expenses.*

## Project Structure

```text
Healthcare_Analytics_Dashboard/
├── dataset/
│   ├── raw/
│   └── processed/
├── documentation/
│   └── project_documentation.md
├── python/
│   ├── 01_data_exploration.py
│   ├── 02_data_quality.py
│   ├── 03_data_cleaning.py
│   ├── 04_mysql_connection.py
│   ├── 05_import_patients.py
│   ├── 06_import_encounters.py
│   └── 07_import_conditions.py
├── sql/
│   ├── 01_database_creation.sql
│   ├── 02_data_analysis.sql
│   └── 03_create_views.sql
├── powerbi/
│   └── Healthcare_Analytics_Dashboard.pbix
├── .gitignore
└── README.md
```

## Important Notes

- The raw and processed datasets are excluded from this public repository to protect healthcare data.
- Database connection credentials must be configured locally.
- The main historical trend analysis focuses on 2000–2020.
- Financial results should be interpreted within the limitations of the dataset.

## Author

**Shaboda Hansani Thebuwana**

BICT Undergraduate | Business Intelligence

[GitHub](https://github.com/Shabodathebuwana)
