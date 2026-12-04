# Remote Work Trends, Employee Experience and Productivity Dashboard

## Project Overview

How do employees experience remote working, and what does the evidence suggest about productivity, workplace preferences, and organisational support?

This project analyses two independent remote-working survey datasets from 2020 and 2021 to explore employee experiences, self-reported productivity, remote-working preferences, workplace barriers, and employer policies.

Using Python, MySQL, Power Query, and Power BI, I developed an end-to-end analytics solution that transforms raw survey responses into structured insights and an interactive dashboard.

The project was completed as a simulated HR and workplace strategy consulting engagement.

## Business Problem

The adoption of remote and hybrid working arrangements has created important questions for organisations:

- How do employees participate in and prefer remote working?
- How do employees perceive their productivity when working remotely?
- What benefits and challenges do employees associate with remote working?
- Which barriers have reportedly improved or worsened?
- What hybrid-working arrangements do employees prefer?
- How do employees describe their employers' remote-work and workplace-attendance policies?

This project addresses these questions through descriptive analysis and interactive reporting.

## Project Objectives

1. Analyse remote-working participation and future preferences.
2. Examine remote-working patterns across relevant respondent groups.
3. Evaluate self-reported productivity and organisational support.
4. Explore collaboration, employee experience, and reported well-being.
5. Identify important remote-working barriers and reported changes.
6. Analyse employer policies and hybrid-working arrangements.
7. Develop an interactive Power BI dashboard to communicate findings.

## Datasets

The project uses two survey datasets:

| Dataset | Records | Original columns |
| --- | ---: | ---: |
| 2020 survey | 1,507 | 73 |
| 2021 survey | 1,512 | 109 |
| **Combined** | **3,019** | Different structures |

The datasets have different structures and question coverage.

**Important methodological consideration:** These are independent cross-sectional survey samples, not a longitudinal panel. Response IDs are unique within each survey year and were not used to match employees across years.

The survey responses are self-reported and should not be interpreted as objective measures of employee productivity or performance.

## Tools and Technologies

| Tool | Purpose |
| --- | --- |
| Python | Data inspection, cleaning, preparation, and validation |
| Pandas | Data manipulation and quality assessment |
| MySQL | Data storage, SQL analysis, and analytical summaries |
| Power Query | Data transformation and long-form restructuring |
| Power BI | Interactive dashboard development and visual analytics |
| DAX | Measures and dashboard calculations |
| Git and GitHub | Version control and project documentation |

## Project Workflow

### 1. Data Inspection and Preparation

- Inspected the structure and quality of both survey datasets.
- Assessed missing values, duplicate records, and unusual observations.
- Harmonised selected shared respondent characteristics.
- Preserved original responses and documented anomalies.
- Exported analysis-ready datasets.

### 2. SQL Analysis

- Imported the prepared datasets into MySQL.
- Examined respondent characteristics and survey distributions.
- Analysed remote-working participation and preferences.
- Investigated productivity perceptions and organisational support.
- Examined barriers, hybrid-working arrangements, and employer policies.

### 3. Power Query Transformation

- Restructured selected multiple-response questions into long-form tables.
- Prepared barrier-related datasets for analysis.
- Maintained respondent relationships within their respective survey years.

### 4. Power BI Development

- Designed a relational data model.
- Created a Survey Year dimension.
- Implemented interactive year and category filters.
- Developed six analytical dashboard pages.
- Validated respondent counts and filter behaviour.

## Dashboard Pages

The final Power BI dashboard contains six pages:

| Page | Focus |
| --- | --- |
| 01 | Remote Work Overview |
| 02 | Remote Work Preferences |
| 03A | Productivity and Employee Experience |
| 03B | Productivity and Employee Experience_2 |
| 04 | Remote Work Barriers |
| 05 | Employer Policies & Hybrid Work |

## Key Findings

### 1. Higher self-reported productivity in the 2021 sample

The proportion reporting that they were more productive while working remotely increased from **53.48% in 2020 to 63.89% in 2021**, a difference of 10.41 percentage points.

This represents a difference between independent survey samples, not a measured improvement among the same employees.

### 2. Remote-working benefits and challenges

In the 2020 survey, work-life balance, commuting, and personal commitments were frequently selected as positive aspects of remote working.

Socialising, working relationships, and learning were among the most frequently selected disadvantages.

### 3. Isolation and motivation remained notable challenges

In the 2021 survey, isolation had the highest reported worsening count at 365 respondents (24.14%), followed by motivation at 288 (19.05%) and collaboration at 261 (17.26%).

### 4. Hybrid-working preferences varied

Among 921 respondents with hybrid-working experience:

- 46.47% preferred the same amount of hybrid working.
- 31.70% preferred more.
- 21.82% preferred less.

The findings indicate that hybrid-working preferences are not uniform.

### 5. Workplace-attendance policy communication

A total of 198 respondents were unsure whether their employer had a policy requiring workplace attendance, highlighting an opportunity for clearer communication.

## Business Recommendations

Based on the descriptive findings, the project proposes that organisations:

1. Strengthen employee connection, collaboration, and peer interaction.
2. Consider flexible, role-aware hybrid-working arrangements.
3. Monitor employee experience alongside productivity perceptions.
4. Maintain investment in technology, systems, health, safety, and cyber security.
5. Communicate workplace-attendance expectations clearly.
6. Use consistent survey questions and reference periods in future workforce measurement.

These are evidence-informed recommendations, not proven interventions.

## Data Quality and Validation

The project included structured validation checks:

- No duplicate full rows were identified in either original dataset.
- No missing or duplicate Response IDs were identified.
- Five harmonised respondent fields had zero missing values after preparation.
- All 1,512 records in the 2021 dataset were mapped to eight shared broad occupation groups.
- Prepared CSV exports were reconciled against their in-memory datasets.
- SQL record counts matched the expected prepared dataset populations.
- Power BI respondent-count cards were validated for 2020, 2021, and combined selections.
- Long-form barrier tables were checked against expected record counts.
- Unusual time-allocation and birth-year values were flagged rather than silently altered.

## Project Limitations

- The datasets contain independent survey samples, not matched employees.
- Productivity and experience measures are self-reported.
- Question wording and reference periods differ across some survey years.
- Missing responses vary by question.
- Multiple-selection results represent selections rather than unique respondents.
- Manager-only questions represent a separate respondent population.
- Survey representativeness has not been established.
- The analysis is descriptive and does not establish causation.

## Project Structure

The project is organised into the following main directories:

```text
remote-work-intelligence/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── documentation/
│   ├── data_quality_assessment.md
│   └── kpi_definition_sheet.md
│
├── reports/
│   ├── executive_summary.md
│   ├── final_analytical_report.md
│   └── presentation/
│
├── sql/
│   └── remote_work_analysis.sql
│
├── screenshots/
│
├── Remote_Work_Intelligence_Dashboard.pbix
│
├── README.md
└── .gitignore
```

## Project Deliverables

- Prepared 2020 and 2021 survey datasets.
- MySQL analytical database and SQL analysis script.
- Power BI dashboard containing six analytical pages.
- KPI Definition Sheet.
- Data Quality Assessment.
- Executive Summary.
- Final Analytical Report.
- Dashboard screenshots and supporting validation evidence.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw survey inspection and preparation through SQL analysis and interactive Power BI reporting.

Beyond building visualisations, the work emphasises data quality, appropriate denominators, independent survey populations, transparent assumptions, and responsible interpretation.

The final dashboard provides a structured foundation for understanding remote-working experiences and supporting evidence-informed workplace strategy discussions.
