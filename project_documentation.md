
# Healthcare Analytics & Patient Insights Dashboard

## 1. Project Overview

This project analyzes healthcare data to identify patient trends, healthcare conditions, encounter patterns, and financial insights.

The project uses Python for data exploration and cleaning, MySQL for data storage, SQL for data analysis, and Power BI for interactive dashboard development.

## 2. Technologies Used

- Python
- Pandas
- NumPy
- MySQL
- SQL
- Power BI
- DAX

## 3. Dataset Overview

The project uses healthcare records containing three main datasets:

| Dataset | Records |
|---|---:|
| Patients | 1,171 |
| Encounters | 53,346 |
| Conditions | 8,376 |
| **Total** | **62,893** |

## 4. Data Processing

Python was used to:

- Explore the original datasets.
- Check data quality.
- Identify missing and duplicate values.
- Clean and prepare the datasets.
- Import the cleaned data into MySQL.

## 5. Database Design

The MySQL database is named `healthcare_analytics`.

It contains three main tables:

- `patients`
- `encounters`
- `conditions`

The tables are connected using patient IDs and encounter IDs.

## 6. SQL Analysis

SQL queries were developed to analyze:

- Patient demographics.
- Encounter distribution.
- Annual healthcare trends.
- Common health conditions.
- Healthcare claim costs.
- Payer coverage.
- Remaining amounts not covered by recorded payer coverage.

Three analytical SQL views were also created.

## 7. Power BI Dashboard

The interactive Power BI report contains three pages:

### Page 1 – Executive Overview
- Total patients
- Total encounters
- Total claim cost
- Total payer coverage
- Payer coverage percentage
- Annual encounter trends
- Encounter distribution
- Common health conditions

### Page 2 – Patient & Encounter Analysis
- Gender distribution
- Marital status
- Patient age groups
- Top cities
- Encounter types
- Annual patient encounter trends

### Page 3 – Conditions & Financial Analysis
- Most common health conditions
- Claim cost by encounter type
- Payer coverage by encounter type
- Remaining amount not covered by recorded payer coverage
- Overall payer coverage percentage

## 8. Key Findings

- The dataset contains 1,171 patients and 53,346 healthcare encounters.
- Total recorded claim cost is 6,868,312.95.
- Total recorded payer coverage is 3,307,391.57.
- Overall payer coverage is approximately 48.15%.
- The remaining amount not covered by recorded payer coverage is 3,560,921.38.

## 9. Important Data Limitations

- Encounter records cover different historical years, with the main trend analysis focused on 2000–2020.
- Missing marital status values are classified as Unknown.
- Remaining amounts are calculated as claim cost minus recorded payer coverage. They should not be interpreted as confirmed patient out-of-pocket expenses.
- The dataset contains limitations that should be considered when interpreting the results.

## 10. Project Structure

```text
Healthcare_Analytics_Dashboard/
├── dataset/
│   ├── raw/
│   └── processed/
├── documentation/
│   └── project_documentation.md
├── python/
├── sql/
├── powerbi/
│   └── Healthcare_Analytics_Dashboard.pbix
├── .gitignore
└── README.md
```
