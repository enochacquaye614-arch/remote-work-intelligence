# Final Analytical Report

## Remote Work Trends, Employee Experience and Productivity Dashboard

### 1. Executive Overview

This project analyses remote-working trends, employee experience, self-reported productivity, workplace barriers, and employer policies using two survey datasets collected in 2020 and 2021.

The analysis covers 3,019 survey responses:

- 2020 survey: 1,507 responses.
- 2021 survey: 1,512 responses.

The project combines data preparation, data-quality assessment, SQL-based analysis, and Power BI visualisation to provide a structured view of remote and hybrid-working experiences.

The resulting dashboard is designed to help stakeholders explore employee preferences, reported productivity, collaboration experiences, remote-work barriers, and employer policies.

The analysis is descriptive and comparative. It does not use predictive modelling or inferential statistical testing, and it does not establish causal relationships.

### 2. Business Problem and Project Objectives

The expansion of remote and hybrid working arrangements has created important questions for organisations concerning employee productivity, workforce preferences, collaboration, employee experience, and workplace policies.

Organisations need structured evidence to understand how employees experience remote working, which aspects they value, what challenges they encounter, and how their preferences relate to existing workplace arrangements.

This project addresses that need through the following objectives:

1. Examine remote-working participation and future working preferences.
2. Analyse differences in reported remote-working preferences across relevant respondent groups.
3. Assess employee perceptions of productivity and organisational support.
4. Examine collaboration, employee experience, and reported well-being.
5. Identify frequently reported remote-working barriers and changes in those barriers.
6. Analyse reported employer policies and hybrid-working arrangements.
7. Present the findings through an interactive Power BI dashboard to support evidence-based workplace discussions.

### 3. Project Scope

The project focuses on descriptive analysis, comparisons between survey samples, and segmentation by relevant respondent characteristics.

The analytical scope includes:

- Remote-working participation and preferences.
- Reported remote-working time.
- Self-reported productivity.
- Organisational encouragement and preparedness.
- Employee collaboration and experience.
- Remote-working benefits and challenges.
- Changes in reported remote-work barriers.
- Employer policies and hybrid-working arrangements.
- Industry, occupation, and Metro/Regional respondent segmentation where applicable.

The analysis does not attempt to:

- Predict future employee productivity.
- Establish causal relationships between remote working and productivity.
- Treat the two survey datasets as a longitudinal employee panel.
- Interpret self-reported productivity as objectively measured work output.
- Generalise respondent distributions to the entire workforce without evidence of representativeness.

### 4. Data Sources and Structure

The analysis uses two remote-working survey datasets:

| Dataset | Original observations | Original columns | Survey year |
| --- | ---: | ---: | --- |
| 2020_rws.csv | 1,507 | 73 | 2020 |
| 2021_rws.csv | 1,512 | 109 | 2021 |
| **Combined** | **3,019** | Different structures | **2020–2021** |

The datasets contain respondent characteristics, remote-working arrangements, employee perceptions, productivity assessments, workplace experiences, and employer-policy information.

The two datasets have different structures and question coverage. Consequently, the analysis preserves the original survey-year distinction rather than treating the datasets as identical tables.

#### 4.1 Analytical Treatment of the Survey Years

The 2020 and 2021 datasets represent independent cross-sectional survey samples.

Response IDs are unique within their respective survey datasets but are not suitable for matching employees across years. No employee-level linkage or longitudinal analysis was performed.

Questions were assessed individually before comparisons were made. Where question wording, response options, or reference periods differed, findings were interpreted separately or compared with appropriate qualifications.

Manager-specific questions in the 2021 dataset were also kept separate from general employee responses to avoid mixing different respondent populations.

### 5. Data Preparation and Transformation

Data preparation was carried out using Python, SQL, and Power Query as part of the analytical workflow.

The objective was to produce structured, analysis-ready datasets while preserving the original survey information and documenting important quality considerations.

#### 5.1 Data Inspection and Initial Assessment

The original datasets were inspected to establish their dimensions, column structures, data types, missing-value patterns, duplicate records, and available analytical fields.

The initial inspection confirmed:

- 1,507 observations and 73 columns in the 2020 dataset.
- 1,512 observations and 109 columns in the 2021 dataset.
- Different question coverage and structures across the two survey years.

The original datasets were preserved, and preparation was performed on working copies to maintain source-data integrity.

#### 5.2 Standardisation and Harmonisation

Selected respondent characteristics were standardised to support consistent analysis across the two survey datasets.

Five shared analytical fields were harmonised:

1. Gender.
2. Household.
3. Industry.
4. Broad occupation group.
5. Organisation size.

All five harmonised fields had zero missing values after preparation.

The 2021 occupation responses were mapped into eight shared broad occupation groups, with all 1,512 records successfully assigned.

Original organisation-size wording was retained where the underlying definitions differed. This avoided introducing an unsupported assumption that differently worded categories were necessarily equivalent.

Categorical labels were also standardised where appropriate, including the removal of inconsistent whitespace and equivalent-label variations.

#### 5.3 Missing-Value Treatment

Missing values were inspected and handled according to their analytical context.

The initial missing-cell assessment recorded:

| Dataset | Missing cells |
| --- | ---: |
| 2020 | 1,958 |
| 2021 | 30,191 |

Missing responses were not indiscriminately replaced with zero or other assumed values.

For analytical questions, valid-response denominators were used so that unanswered questions did not become misleading response categories.

Question-specific missingness was retained as an important reporting consideration, particularly where the number of valid responses differed across survey years.

#### 5.4 Data-Quality Flags and Anomaly Handling

Potentially unusual values were investigated rather than automatically changed.

For example, the 2020 survey contained unusual birth-year entries, including two records with the year 1900. These values were retained and flagged for review instead of being silently corrected.

The time-allocation fields also contained unusual duration values, including negative values and values exceeding 24 hours in a day.

These observations were documented through quality checks. Original responses were preserved to maintain traceability and avoid introducing unverified corrections.

#### 5.5 Preparation of Analysis-Ready Datasets

Following preparation, the datasets had the following structures:

| Prepared dataset | Rows | Columns |
| --- | ---: | ---: |
| 2020 prepared dataset | 1,507 | 83 |
| 2021 prepared dataset | 1,512 | 116 |
| **Combined observations** | **3,019** | **Separate year-specific structures** |

The prepared datasets were exported as CSV files:

- `data/processed/remote_work_survey_2020_prepared.csv`
- `data/processed/remote_work_survey_2021_prepared.csv`

The exports were validated against the prepared in-memory datasets. Record counts and values matched.

#### 5.6 SQL Database Preparation

The prepared datasets were imported into the `remote_work_intelligence` MySQL database.

The principal analytical tables were:

- `remote_work_survey_2020`
- `remote_work_survey_2021`

The canonical tables contained 1,507 and 1,512 records respectively.

An additional 2021 incomplete audit table containing 1,473 records was retained for audit purposes but excluded from the main analytical reporting.

SQL was subsequently used to examine respondent distributions, survey responses, productivity perceptions, remote-work barriers, hybrid-working arrangements, and employer-policy responses.

#### 5.7 Power Query Transformations

Power Query was used to reshape selected multiple-response and barrier-related fields into long-form analytical tables for Power BI.

These transformations supported clearer aggregation and visualisation while retaining links to the corresponding survey respondents.

The resulting long-form tables included:

- `2020_Most_Significant_Barriers_Long`
- `2020_Least_Significant_Barriers_Long`
- `2021_Barrier_Change_Long`

The transformed tables were related to their respective survey tables using Response ID within the same survey year. No cross-year respondent matching was performed.

### 6. Data Quality Assessment and Validation

A structured data-quality assessment was conducted to evaluate the completeness, consistency, uniqueness, and logical validity of the prepared survey datasets.

The assessment focused on identifying potential data issues, preserving original responses, and ensuring that the analytical tables were suitable for reporting.

#### 6.1 Record Completeness and Uniqueness

The following checks were completed on the original survey datasets:

| Quality check | 2020 | 2021 |
| --- | ---: | ---: |
| Total records | 1,507 | 1,512 |
| Duplicate full rows | 0 | 0 |
| Missing Response IDs | 0 | 0 |
| Duplicate Response IDs | 0 | 0 |
| Completely empty rows | 0 | 0 |

Both datasets passed the assessed record-uniqueness checks. Each response had a populated and unique Response ID within its respective survey year.

These checks support the use of the datasets as separate respondent-level survey tables.

#### 6.2 Missing-Value Assessment

The initial missing-cell assessment identified:

- 2020: 1,958 missing cells.
- 2021: 30,191 missing cells.

Missingness was not treated as a single dataset-wide problem. Instead, it was assessed in relation to individual questions and their valid-response populations.

This was particularly important for questions with different response counts, manager-only questions, and questions that were not answered by every respondent.

For reporting purposes, missing answers were excluded from the relevant question denominator rather than being treated as a substantive response.

#### 6.3 Harmonised Field Validation

Five shared respondent characteristics were harmonised across the two survey years:

- Gender.
- Household.
- Industry.
- Broad occupation group.
- Organisation size.

All five harmonised fields recorded zero missing values after preparation.

The 2021 occupation mapping was also validated: all 1,512 records were assigned to one of the eight shared broad occupation groups.

This supported consistent respondent segmentation in the dashboard while preserving differences in the original survey structures.

#### 6.4 Time-Allocation Anomaly Checks

Time-allocation fields were assessed for unusual values, including negative durations and values exceeding 24 hours.

##### 2020 workplace-day assessment

- Four numerical fields were assessed.
- Each field contained 1,507 records with no missing values.
- Three values exceeded 24 hours.
- One negative duration was identified.
- Four distinct respondents were flagged: 430, 1406, 1433, and 1461.
- 1,503 respondents had no identified workplace-day anomalies.

##### 2020 remote-day assessment

- Four numerical fields were assessed.
- Each field contained 1,507 records with no missing values.
- Two values exceeded 24 hours.
- No negative values were identified.
- Two distinct respondents were flagged: 1406 and 1433.
- 1,505 respondents had no identified remote-day anomalies.

Across both assessments, four distinct respondents were flagged. A total of 1,503 respondents had no identified anomaly in either assessment.

The original values were preserved rather than automatically corrected. This maintained source-data integrity and allowed unusual responses to remain traceable.

#### 6.5 Birth-Year Validation

Birth-year values were reviewed for unusual entries.

##### 2020 dataset

- Total records: 1,507.
- Missing birth-year values: 0.
- Records with year 1900: 2.
- Records not flagged by this check: 1,505.
- Recorded range: 1937–2001.

The two records containing 1900 were retained and flagged for review rather than automatically classified as invalid.

##### 2021 dataset

- Total records: 1,512.
- Missing birth-year values: 0.
- Records with year 1900: 0.
- Recorded range: 1957–2002.

No records were flagged by the specific 1900-year check in the 2021 dataset.

These checks identify unusual values but do not independently establish the correct birth year for any respondent.

#### 6.6 SQL Import and Record-Count Validation

The prepared CSV files were imported into MySQL and checked against the expected record counts.

| SQL table | Expected records | Imported records |
| --- | ---: | ---: |
| `remote_work_survey_2020` | 1,507 | 1,507 |
| `remote_work_survey_2021` | 1,512 | 1,512 |
| `remote_work_survey_2021_incomplete` | 1,473 | 1,473 |

The two canonical analytical tables retained the full prepared survey populations.

The incomplete 2021 table was maintained as an audit copy and excluded from the primary analysis to prevent an incomplete dataset from being mixed into the main reporting population.

#### 6.7 Power BI Model and Analytical Validation

The Power BI model was checked to confirm that the survey-year filter operated correctly across the two independent survey tables.

A dedicated Survey Year dimension was used to filter both datasets without creating a direct relationship between the 2020 and 2021 tables.

The combined respondent-count validation produced:

| Survey-year selection | Expected respondents | Dashboard result |
| --- | ---: | ---: |
| 2020 | 1,507 | 1,507 |
| 2021 | 1,512 | 1,512 |
| Both years | 3,019 | 3,019 |

The long-form barrier tables were also checked:

- 2020 most-significant barriers: 15,070 rows.
- 2020 least-significant barriers: 15,070 rows.
- 2021 barrier changes: 24,192 rows.

The 2021 barrier-change table contained 16 barriers, with 1,512 responses per barrier. The response categories for each barrier were validated to total 100%.

The dashboard's year and category filters were also tested to confirm that the visuals responded appropriately to the selected filters.

#### 6.8 Overall Data-Quality Assessment

The validation process confirmed that the prepared datasets retained their expected record counts, contained no identified duplicate full rows or duplicate Response IDs, and passed the documented import and dashboard-count checks.

However, the presence of missing responses and unusual time-allocation and birth-year values means that the data should not be described as completely error-free.

The analytical approach therefore prioritised traceability, preservation of original responses, question-specific denominators, and transparent reporting of limitations.

The validation evidence provides reasonable support for the descriptive analysis presented in the dashboard, subject to the documented data-quality considerations.

### 7. SQL Analysis and Analytical Methodology

SQL was used to examine the prepared survey datasets and produce structured summaries for the remote-work analysis.

The analysis was organised around the project's main business questions: respondent characteristics, remote-working participation, employee productivity, workplace experience, barriers, and employer policies.

The SQL workflow was organised into ten sections within `sql/remote_work_analysis.sql`.

#### 7.1 Respondent Population and Demographic Analysis

The initial analysis established the respondent populations for each survey year and examined the distribution of relevant respondent characteristics.

The analysis included:

- Total survey responses by year.
- Gender distribution.
- Household characteristics.
- Industry distribution.
- Broad occupation groups.
- Organisation-size categories.
- Metro/Regional classification where applicable.

These summaries provided context for interpreting the other findings and supported respondent segmentation in Power BI.

The respondent distributions describe the survey samples and should not be interpreted as representative estimates of the entire workforce.

#### 7.2 Remote-Working Participation and Preferences

The analysis examined respondents' reported remote-working participation and their preferences for future remote-working arrangements.

The relevant survey questions were assessed using their respective valid-response populations.

The analysis considered:

- Reported remote-working frequency.
- Future remote-working preferences.
- Differences in response distributions between survey years.
- Variation across relevant respondent groups.

Question wording and reference periods were considered before comparing results. Where the questions differed, the results were interpreted with appropriate qualifications rather than assumed to measure identical constructs.

#### 7.3 Productivity and Organisational Support

The productivity analysis focused on employee perceptions of their productivity while working remotely.

Responses were grouped into:

- More productive.
- About the same.
- Less productive.

The percentage for each category was calculated using valid responses to the relevant productivity question as the denominator.

Organisational support was examined through questions concerning:

- Organisational encouragement of remote working.
- Organisational preparedness.
- Ease of obtaining permission to work remotely.

The 2021 manager-only productivity assessment was kept separate from employee self-reported productivity. Manager assessments were not combined with employee responses because they represent different respondent groups and perspectives.

#### 7.4 Collaboration and Employee Experience

The analysis examined employee perceptions of collaboration and selected aspects of remote-working experience.

The 2020 survey included questions on willingness to recommend remote working and the best and worst aspects of remote working.

The 2021 survey included employee well-being and time-allocation questions, as well as separate manager-only experience questions.

Multiple-selection responses were treated as selections rather than unique respondents. Consequently, selection percentages were calculated using the total number of selections for the relevant question set.

For numerical time-allocation measures, averages were based on available valid numeric responses. Missing values were not treated as zero.

Questions that measured different constructs across the two survey years were presented separately rather than treated as direct year-on-year comparisons.

#### 7.5 Remote-Work Barrier Analysis

The barrier analysis used transformed long-form datasets to support consistent aggregation of multiple-response questions.

The 2020 analysis examined the most and least significant remote-working barriers selected by respondents.

The 2021 analysis examined how respondents reported that individual barriers had changed over the preceding six months.

The analysis distinguished between:

- Reported improvement.
- No reported change.
- Reported worsening.
- Barriers that were not applicable to the respondent.

The 2021 barrier-change analysis included 16 barriers and 1,512 responses per barrier, producing 24,192 records.

Percentages were calculated using the valid responses for each barrier. The results were interpreted as reported changes in barriers, not as direct measures of overall barrier prevalence.

#### 7.6 Employer Policies and Hybrid-Working Analysis

The 2021 survey was used to examine reported employer policies and hybrid-working arrangements.

The analysis included:

- Whether respondents had worked under a hybrid arrangement.
- Current hybrid-working frequency.
- Preferred hybrid-working frequency.
- Whether employers reportedly required workplace attendance.
- Required workplace-attendance amounts.
- General satisfaction with employer remote-work policies.

The current and preferred hybrid-working frequency questions were analysed among the 921 respondents who reported hybrid-working experience.

The workplace-attendance policy question was analysed using all 1,512 survey responses, while the required-attendance-amount question used its own valid-response population of 762.

The distinction between these denominators was maintained to avoid misleading comparisons.

#### 7.7 Calculation and Denominator Principles

The following calculation principles were applied throughout the analysis:

##### Respondent count

The number of valid survey responses belonging to a particular category.

##### Response percentage

The number of valid responses in a category divided by the total valid responses to that question, multiplied by 100.

##### Multi-selection share

The number of selections for a category divided by the total selections recorded for the relevant multi-selection question set, multiplied by 100.

##### Average time allocation

The sum of valid numerical time-allocation responses divided by the number of valid numerical responses.

These calculation rules ensured that missing responses, multi-selection questions, and different respondent populations were handled according to their analytical context.

#### 7.8 Analytical Interpretation

The SQL analysis was designed to describe patterns in the survey data rather than establish causal relationships.

Differences between the 2020 and 2021 samples were interpreted as differences between independent survey populations. Manager-only findings were kept separate from employee findings, and question-specific denominators were used throughout.

The resulting summaries provided the analytical foundation for the Power BI dashboard and the findings discussed in this report.

### 8. Power BI Data Model and Dashboard Design

Microsoft Power BI was used to develop an interactive dashboard presenting the findings from the prepared 2020 and 2021 survey datasets.

The dashboard was designed to organise the analysis into clear business themes, allowing users to explore remote-working participation, employee preferences, productivity perceptions, workplace experiences, barriers, and employer policies.

#### 8.1 Data Model Design

The Power BI model contains separate survey tables for 2020 and 2021, reflecting the different structures and question coverage of the original datasets.

A dedicated Survey Year dimension was created to support consistent filtering across the two survey tables.

The model uses active, one-to-many, single-direction relationships from the Survey Year dimension to each survey table.

No direct relationship was created between the 2020 and 2021 survey tables because the datasets represent independent samples and their Response IDs cannot be used to establish cross-year respondent relationships.

The model also includes transformed long-form barrier tables connected to their corresponding survey tables through Response ID within the relevant survey year.

This structure supports analysis of multiple-response barrier questions while preserving the distinction between the two survey populations.

#### 8.2 Survey Year Filtering

A Survey Year slicer was implemented and synchronised across the applicable dashboard pages.

The filter was tested against the expected respondent totals:

- 2020 selection: 1,507 respondents.
- 2021 selection: 1,512 respondents.
- Both years selected: 3,019 respondents.

The dashboard also includes relevant category filters, such as Industry, Metro/Regional classification, and Occupation, on applicable pages.

The Employer Policies and Hybrid Work page is based on the 2021 survey and therefore uses the 2021 dataset.

#### 8.3 Dashboard Structure

The final Power BI report contains six analytical pages.

##### Page 1 — Remote Work Overview

This page provides a high-level summary of the survey populations and remote-working patterns.

It includes:

- Total survey responses.
- 2020 respondent count.
- 2021 respondent count.
- Respondent distribution by industry.
- Respondent distribution by occupation.
- Remote-working participation for both survey years.
- Future remote-working preferences for both survey years.

The page is intended to provide an initial overview before users explore the more detailed analytical pages.

##### Page 2 — Remote Work Preferences

This page examines remote-working preferences and reported working arrangements across relevant respondent groups.

It includes:

- Remote-work preferences by industry.
- Remote-work preferences by Metro/Regional classification.
- Reported remote-working time over the last three months.
- Reported remote-working time so far this year.
- Preferred remote-working time.

The page supports examination of how remote-working arrangements and preferences vary across the available respondent categories.

##### Page 3A — Productivity and Support

This page presents employee perceptions of productivity and organisational support for remote working.

It includes:

- 2020 self-reported remote-work productivity.
- 2021 self-reported remote-work productivity.
- Organisational encouragement of remote working for both years.
- Organisational preparedness for remote working for both years.
- Ease of obtaining permission to work remotely for both years.

The separate year-specific visuals preserve the distinction between the survey populations and their respective questions.

##### Page 3B — Collaboration and Experience

This page explores collaboration, employee experience, and selected aspects of remote working.

It includes:

- 2020 employee perceptions of remote-work collaboration.
- 2021 employee perceptions of remote-work collaboration.
- 2020 willingness to recommend remote working.
- 2021 employee well-being on remote-work days.
- 2020 best aspects of remote working.
- 2020 worst aspects of remote working.
- 2021 average daily time allocation on remote-work days.

The page presents different survey constructs separately where the questions are not directly comparable.

##### Page 4 — Remote Work Barriers

This page examines the challenges associated with remote working.

It includes:

- Most significant remote-work barriers in 2020.
- Least significant remote-work barriers in 2020.
- Reported changes in remote-work barriers in 2021.

The 2020 visuals present multiple-selection responses, while the 2021 visual presents respondents' reported changes in individual barriers over the preceding six months.

These measures are interpreted according to their respective question structures.

##### Page 5 — Employer Policies and Hybrid Work

This page focuses on the 2021 survey's employer-policy and hybrid-working questions.

It includes:

- Employer policy changes since COVID-19.
- Whether respondents had worked under hybrid arrangements.
- Current hybrid-working frequency.
- Preferred hybrid-working frequency.
- Whether employers required workplace attendance.
- Required workplace-attendance amount.
- General satisfaction with employer remote-work policies.

The page uses the 2021 prepared dataset and supports relevant industry, Metro/Regional, and occupation filtering.

#### 8.4 Visualisation and Reporting Principles

The dashboard was designed to prioritise readability, analytical consistency, and appropriate interpretation.

The following principles were applied:

1. **Clear analytical grouping:** Related questions were organised into dedicated pages to make the report easier to navigate.
2. **Consistent respondent counts:** Count-based visuals display the number of responses represented by each category.
3. **Appropriate percentage denominators:** Percentages use valid responses for the relevant question or subgroup.
4. **Separate year-specific comparisons:** Questions with different wording or constructs are not presented as directly equivalent measures.
5. **Multiple-selection awareness:** Multi-selection results are interpreted as selection counts or shares rather than unique respondent percentages.
6. **Manager and employee separation:** Manager-only responses are not combined with general employee responses.
7. **Interactive filtering:** Applicable pages include year and respondent-category filters to support further exploration.

#### 8.5 Dashboard Validation

The dashboard was tested to confirm that the Survey Year slicer and applicable category filters operated correctly.

The respondent-count cards were reconciled against the expected survey populations for 2020, 2021, and the combined selection.

The long-form barrier tables were also checked against their expected row counts and response totals.

The validation process confirmed that the dashboard presented the expected respondent populations and that the tested filters affected the applicable visuals.

The completed report was saved as `Remote_Work_Intelligence_Dashboard.pbix`.

### 9. Detailed Findings and Business Recommendations

This section presents the major findings identified through the SQL analysis and Power BI dashboard. The findings are organised around productivity, employee experience, remote-working barriers, hybrid-working preferences, and employer policies.

The recommendations are intended to support workplace strategy discussions. They should be considered alongside organisational context and further employee feedback.

#### 9.1 Self-Reported Productivity

The productivity analysis identified a higher proportion of respondents reporting that they were more productive while working remotely in the 2021 survey sample.

| Productivity perception | 2020 | 2021 |
| --- | ---: | ---: |
| More productive | 53.48% | 63.89% |
| About the same | 29.00% | 21.83% |
| Less productive | 17.52% | 14.29% |

The proportion reporting higher productivity increased by 10.41 percentage points between the two samples.

**Business implication:** The results provide a positive indication of how respondents perceived their productivity under remote-working arrangements. However, organisations should not rely on self-reported productivity alone when evaluating workforce performance.

**Recommendation:** Combine employee feedback with appropriate operational performance indicators, clearly defined objectives, and regular performance reviews.

#### 9.2 Benefits and Challenges of Remote Working

The 2020 survey identified work-life balance, commuting, and personal commitments as frequently selected benefits of remote working.

Socialising, working relationships, and learning were among the most frequently selected disadvantages.

**Business implication:** Remote working may offer flexibility and personal convenience while creating challenges for informal communication, employee relationships, and knowledge sharing.

**Recommendation:** Organisations should maintain flexible working arrangements while establishing structured opportunities for collaboration, mentoring, team interaction, and professional development.

#### 9.3 Changes in Remote-Work Barriers

The 2021 barrier analysis identified isolation, motivation, and collaboration among the barriers with the highest reported worsening counts.

Software/systems and health/safety recorded the highest improvement counts, while cyber security had the highest number of respondents reporting that it stayed about the same.

**Business implication:** Operational improvements do not necessarily eliminate employee-experience challenges. Organisations may have functioning remote-work systems while employees continue to experience isolation or difficulties with motivation and collaboration.

**Recommendation:** Organisations should monitor both operational readiness and employee experience. Regular feedback mechanisms can help identify emerging challenges and inform appropriate support measures.

#### 9.4 Hybrid-Working Preferences

Among the 921 respondents who reported hybrid-working experience:

- 46.47% preferred to maintain their current hybrid-working frequency.
- 31.70% preferred more hybrid working.
- 21.82% preferred less hybrid working.

The results demonstrate variation in employee preferences.

**Business implication:** A uniform hybrid-working policy may not reflect the preferences or operational needs of every employee group.

**Recommendation:** Organisations should consider role requirements, team responsibilities, employee feedback, and operational needs when reviewing hybrid-working schedules.

#### 9.5 Employer Workplace-Attendance Policies

The 2021 survey found that 762 respondents reported an employer policy requiring workplace attendance, 552 reported no such policy, and 198 were unsure.

**Business implication:** Uncertainty about workplace-attendance requirements may indicate a need for clearer communication about organisational expectations.

**Recommendation:** Employers should communicate workplace-attendance policies clearly, including expected attendance frequency, applicable roles, and available flexibility.

#### 9.6 Future Remote-Working Preferences

The future remote-working preference results showed that the 50% category was the most frequently selected in both survey samples.

However, the distribution of preferences varied, including a higher proportion selecting 100% remote working in the 2021 sample.

**Business implication:** Employee preferences should be considered when reviewing future workplace arrangements, but the findings should not be interpreted as evidence that one arrangement is universally preferred.

**Recommendation:** Organisations should periodically assess employee preferences using consistent survey questions and clearly defined reference periods.

#### 9.7 Consolidated Business Recommendations

The findings support six broad areas of consideration:

| Priority area | Recommended action | Supporting evidence |
| --- | --- | --- |
| Employee connection | Strengthen team interaction, collaboration, and peer support | Isolation, socialising, and working relationships emerged as notable challenges |
| Flexible work arrangements | Review hybrid schedules using role requirements and employee feedback | Hybrid preferences varied among respondents |
| Productivity monitoring | Combine employee perceptions with operational performance indicators | Higher self-reported productivity does not establish higher objective output |
| Employee experience | Monitor motivation, collaboration, and well-being | Isolation and motivation were among the most frequently worsening barriers |
| Policy communication | Clarify workplace-attendance expectations | 198 respondents were unsure about attendance policies |
| Continuous measurement | Use consistent questions and reference periods in future surveys | Survey wording, coverage, and valid-response populations differed |

These recommendations are evidence-informed considerations rather than proven interventions. Their effectiveness would need to be assessed through implementation monitoring and further evaluation.

### 10. Analytical Limitations and Assumptions

Although the project underwent data preparation, validation, and analytical checks, several limitations should be considered when interpreting the findings.

#### 10.1 Independent Survey Samples

The 2020 and 2021 datasets contain independent survey respondents. Response IDs are not suitable for matching individuals across the two years.

Consequently, differences between the datasets describe differences in survey responses and do not demonstrate changes experienced by the same employees.

#### 10.2 Self-Reported Measures

Productivity, workplace experience, preferences, and reported barriers are based on survey responses.

These measures reflect respondents' perceptions and should not be treated as independently verified measures of employee output, performance, or organisational effectiveness.

#### 10.3 Differences in Question Wording and Reference Periods

Some survey questions differ in wording, response options, or reference periods.

For example, certain remote-working participation questions refer to the last three months, while others refer to a different period.

Direct comparisons were therefore limited to questions considered sufficiently comparable. Other measures were presented separately.

#### 10.4 Missing Responses

Missing responses varied across questions and survey years.

The analysis used question-specific valid-response denominators. This approach prevents unanswered questions from being incorrectly included as substantive response categories, but it does not eliminate potential non-response bias.

#### 10.5 Multi-Selection Questions

Some questions allowed respondents to select more than one answer.

The resulting counts and percentages represent selections rather than unique respondents. These measures should not be interpreted as the proportion of employees selecting exactly one response.

#### 10.6 Manager-Only Questions

Certain 2021 questions were directed only at respondents who identified as managers.

The resulting manager assessments have a different respondent population from general employee responses and were therefore kept separate.

#### 10.7 Representativeness

The available survey information does not establish that the respondents represent the entire workforce or national working population.

The findings should be interpreted as descriptions of the surveyed populations rather than population-wide estimates.

#### 10.8 Descriptive Nature of the Analysis

The project focuses on descriptive analysis and comparisons of survey responses.

It does not establish causal relationships between remote working, employee productivity, employee well-being, or organisational outcomes.

The recommendations are therefore evidence-informed considerations, not proven interventions.

### 11. Data Governance and Analytical Assumptions

The project followed several data-handling principles to support responsible analysis and reporting.

#### 11.1 Data Preservation

Original survey files were preserved, and preparation was performed on working copies.

Unusual observations were flagged for review rather than silently overwritten or removed.

#### 11.2 Respondent Identification

Response IDs were used for respondent-level validation and for linking transformed records to their corresponding survey-year tables.

They were not used to identify or match respondents across survey years.

#### 11.3 Privacy-Conscious Reporting

The dashboard focuses on aggregated survey responses and category-level analysis.

Respondent-level identifiers were not used as headline reporting measures. Demographic and organisational segmentation should be interpreted responsibly, particularly where small subgroups could make individuals easier to distinguish.

#### 11.4 Missing-Value Assumptions

Missing responses were treated as unavailable answers rather than as zero or as evidence of a particular preference.

Valid-response denominators were applied according to the relevant question.

#### 11.5 Category Harmonisation

Harmonisation was limited to fields where a consistent analytical interpretation was appropriate.

Original category distinctions were preserved where definitions differed, rather than assuming that similarly named or differently worded categories were automatically equivalent.

#### 11.6 Interpretation of Reported Policies

Employer-policy findings represent respondents' reports and perceptions.

They were not independently verified against organisational policy documents.

### 12. Conclusion

The Remote Work Trends, Employee Experience and Productivity Dashboard provides a structured analysis of remote-working participation, employee preferences, self-reported productivity, workplace experience, reported barriers, and employer policies across two independent survey samples.

The analysis identified a higher proportion of respondents reporting greater productivity in the 2021 sample, while also highlighting challenges involving isolation, motivation, collaboration, and working relationships.

Hybrid-working preferences varied among respondents, indicating that workplace arrangements should consider both employee preferences and organisational requirements. The findings also highlight the importance of clear communication about workplace-attendance expectations.

Through Python-based preparation, SQL analysis, Power Query transformations, and Power BI visualisation, the project demonstrates an end-to-end analytical workflow supported by documented validation checks and transparent methodological decisions.

The resulting dashboard provides a foundation for evidence-informed workplace discussions. Its findings should be considered alongside further employee feedback, organisational context, and objective operational measures.

### 13. Supporting Project Assets

The following project assets support the analysis and provide evidence of the workflow:

| Asset | Location |
| --- | --- |
| Original survey datasets | `data/raw/` |
| Prepared survey datasets | `data/processed/` |
| SQL analysis script | `sql/remote_work_analysis.sql` |
| KPI Definition Sheet | `documentation/kpi_definition_sheet.md` |
| Executive Summary | `reports/executive_summary.md` |
| Final Analytical Report | `reports/final_analytical_report.md` |
| Power BI dashboard | `Remote_Work_Intelligence_Dashboard.pbix` |
| Dashboard screenshots | Project screenshot directory |

The supporting assets should be retained with the project repository where file size, privacy, and distribution permissions allow.
