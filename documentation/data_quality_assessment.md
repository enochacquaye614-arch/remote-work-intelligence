# Remote Work Trends, Employee Experience and Productivity Dashboard

## Data Quality Assessment

## 1. Executive Data Quality Overview

This assessment documents the quality checks, preparation decisions, comparability considerations and analytical limitations for the independent 2020 and 2021 remote-work survey datasets. The checks support descriptive analysis of remote-work participation, preferences, productivity perceptions, employee experience, barriers, hybrid working and employer policies.

| Overview measure | 2020 survey | 2021 survey |
| --- | ---: | ---: |
| Original records | 1,507 | 1,512 |
| Original columns | 73 | 109 |
| Prepared records | 1,507 | 1,512 |
| Prepared columns | 83 | 116 |
| Raw missing cells | 1,958 | 30,191 |
| Duplicate full rows | 0 | 0 |
| Missing Response IDs | 0 | 0 |
| Duplicate Response IDs | 0 | 0 |
| Completely empty rows | 0 | 0 |

**Overall assessment:** Both datasets retained their original respondent counts through preparation. Duplicate-row, Response ID and completely empty-row checks returned no issues. Missing values were retained rather than indiscriminately imputed. Selected categorical fields were harmonised in derived datasets for descriptive comparison, while original survey fields were preserved.

**Validated anomaly checks:** The 2020 workplace-day allocation contains four distinct respondents with at least one negative or above-24-hour value; the 2020 remote-day allocation contains two affected respondents. Two respondents (Response IDs 1406 and 1433) appear in both groups, so four distinct respondents—not six—were affected across the two 2020 allocation assessments. The 2020 birth-year check identified two records reporting 1900; the 2021 check identified none.

**Interpretation guardrail:** The surveys are independent cross-sectional samples, not a longitudinal employee panel. Response IDs are survey-specific and must not be used to match employees across years. Self-reported productivity and experience are perceptions, not objective output measures, and descriptive differences do not establish causation. Question wording, reference periods, routing and category definitions must be considered before making cross-year comparisons.

## 2. Dataset Profile and Integrity Checks

The raw and prepared dataset profiles are summarised below. Preparation preserved the respondent counts while adding derived and harmonised fields.

| Dataset | Raw records | Raw columns | Prepared records | Prepared columns |
| --- | ---: | ---: | ---: | ---: |
| 2020 | 1,507 | 73 | 1,507 | 83 |
| 2021 | 1,512 | 109 | 1,512 | 116 |

The following integrity checks were completed for both raw datasets:

- Missing Response IDs: 0.
- Duplicate Response IDs within each survey: 0.
- Duplicate full rows: 0.
- Completely empty rows: 0.
- Prepared record counts matched the corresponding raw respondent counts.

The raw missing-cell totals were 1,958 in 2020 and 30,191 in 2021. These are counts of missing cells across all columns, not counts of respondents with missing data. Missingness was assessed at question level where results were analysed, and denominators were based on valid responses to the relevant question.

## 3. Detailed Quality Checks and Analytical Assessments

### 3.1 2020 Workplace-Day Time Allocation Quality Assessment

**Scope:** Four workplace-day activity fields covering preparation and commuting, working, personal and family time, and caring and domestic responsibilities.

**Completeness:** All four fields contained 1,507 non-null responses. No missing values were identified.

**Validity checks:**

- One respondent reported a negative duration (-1 hour) for caring and domestic responsibilities.
- Three respondents reported working durations exceeding 24 hours (32, 33, and 60 hours).
- A total of four respondents were flagged for anomalous values.
- The remaining 1,503 respondents had no flagged negative or above-24-hour values.

**Treatment decision:** Original values were retained without modification. Quality flags were created to identify the four affected records. No records were deleted or imputed.

**SQL validation detail:** The four affected respondents and recorded activity values were:

| Response ID | Preparation/commuting (hours) | Working (hours) | Personal/family (hours) | Caring/domestic (hours) | Flag reason |
| ---: | ---: | ---: | ---: | ---: | --- |
| 430 | 1.5 | 10 | 4.5 | -1 | Negative caring/domestic duration |
| 1406 | 3 | 33 | 4 | 4 | Working duration above 24 hours |
| 1433 | 20 | 60 | 20 | 20 | Working duration above 24 hours |
| 1461 | 1 | 32 | 4 | 5 | Working duration above 24 hours |

The SQL checks confirmed zero missing values in all four fields, one negative value and three working-time values above 24 hours. The four flagged rows represent four distinct respondents.

**Important limitation:** The four activity categories do not represent a complete 24-hour daily allocation. Consequently, their combined totals were not used as a strict validity criterion. The 2020 questionnaire also differs from the 2021 questionnaire, which includes sleep as an additional activity.

### 3.2 2020 Remote-Day Time Allocation Quality Assessment

The 2020 survey contained four activities for remote working days: preparing for work and commuting, working, personal and family time, and caring and domestic responsibilities.

All 1,507 records had complete responses across the four activities.

**Quality checks and findings:**

- Missing values: 0 across all four activity columns.
- Negative values: 0 records.
- Working-hour values above 24 hours: 2 records.
- Total flagged records: 2 (0.13%).
- Records without flagged values: 1,505 (99.87%).

The two anomalous records were Response ID 1406 (33 working hours) and Response ID 1433 (40 working hours).

**SQL validation detail:** Response ID 1406 recorded 33 working hours, and Response ID 1433 recorded 40 working hours. The other three activity fields for each respondent were 3, 4 and 4 hours for Response ID 1406, and 20, 20 and 20 hours for Response ID 1433, respectively. The SQL checks confirmed zero missing values and zero negative values across all four remote-day fields.

**Treatment decision:** Original values were retained without imputation, correction, or deletion. Both records were flagged for further consideration during analysis.

**Methodological limitation:** The four activities do not represent the complete 24-hour day because sleep was not included in the 2020 questionnaire. Therefore, their combined hours were not subjected to a strict 24-hour total validation rule.

### 3.3 2020 Birth-Year Quality Assessment

The 2020 survey contained 1,507 non-missing birth-year responses.

**Summary statistics:**

- Minimum birth year: 1900
- Maximum birth year: 2001
- Mean birth year: 1974.79
- Median birth year: 1975
- Missing birth-year values: 0

**Quality issue identified:**

Two respondents reported a birth year of 1900:

- Response ID 229
- Response ID 1222

These values are unusually low relative to the overall distribution and were flagged for review.

**Treatment decision:** Both original values were retained without correction or deletion. Their validity cannot be conclusively established from the available field alone.

**Analytical limitation:** Respondent ages were not calculated because the appropriate age reference year and survey eligibility criteria have not yet been established.

### 3.4 2021 Birth-Year Quality Assessment

The 2021 survey contained 1,512 non-missing birth-year responses.

**Summary statistics:**

- Minimum birth year: 1957
- Maximum birth year: 2002
- Mean birth year: 1979.23
- Median birth year: 1980
- Missing birth-year values: 0

No records reporting a birth year of 1900 were identified in the 2021 dataset.

**SQL validation confirmation:** A direct check of the 2021 source table returned 1,512 respondents, zero missing birth-year values, zero records with birth year 1900, a minimum birth year of 1957 and a maximum of 2002.

**Treatment decision:** All original birth-year values were retained. No missing-value treatment or correction was required based on the checks performed.

**Analytical limitation:** Respondent ages were not calculated because the appropriate age reference year and survey eligibility criteria have not yet been established.

### 3.5 Comparative Birth-Year Assessment: 2020 vs. 2021

A descriptive comparison was conducted using the birth-year fields from both independent survey datasets.

**Key findings:**

- The 2020 sample contained 1,507 respondents, while the 2021 sample contained 1,512.
- Mean birth year increased from 1974.79 in 2020 to 1979.23 in 2021.
- Median birth year increased from 1975 to 1980.
- Standard deviations were similar: 11.88 in 2020 and 11.84 in 2021.
- The 2020 dataset contained two records reporting 1900 as the birth year; no equivalent records were found in 2021.

**Interpretation and limitation:**

The descriptive statistics indicate differences in the birth-year distributions of the two survey samples. However, the datasets do not contain a verified cross-year employee identifier. Therefore, the comparison must not be interpreted as individual-level demographic change or longitudinal evidence.

Original birth-year values were retained, including the two flagged 1900 entries in 2020.

### 3.6 Consolidated Time-Allocation Quality Assessment: 2020 and 2021

Time-allocation responses were assessed separately for workplace and remote working days.

**2020 findings:**

- Workplace day: 1,503 records had no flagged values; 4 records contained negative or above-24-hour values.
- Remote day: 1,505 records had no flagged values; 2 records contained above-24-hour values.
- Response IDs 1406 and 1433 were flagged in both workplace-day and remote-day assessments. Therefore, four distinct respondents were affected across the two assessments, not six.
- All four activity fields were complete in both scenarios.
- The 2020 questionnaire did not include sleep as an activity category; therefore, a strict 24-hour total requirement was not applied.

**2021 findings:**

- Workplace day: 1,482 records were within the 0.05-hour tolerance; 30 records were incomplete.
- Remote day: 1,473 records were within the 0.05-hour tolerance; 39 records were incomplete.
- No complete records fell outside the defined tolerance.
- The 2021 questionnaire included sleep as a fifth activity category.

**Treatment decisions:**

- Original time-allocation values were retained.
- Incomplete records were not imputed.
- Anomalous values were flagged rather than automatically corrected or deleted.
- A 0.05-hour tolerance was applied to complete 2021 records to accommodate minor rounding differences.

**Comparability limitation:**

The activity categories differ between survey years because sleep was included in 2021 but not in 2020. Consequently, direct comparison of the complete daily time-allocation totals across years would be inappropriate. Comparisons of the four shared activities may be considered only after confirming that their question wording and reference periods are sufficiently consistent.

## Cross-Year Dataset Structure Assessment

An initial structural comparison identified substantial differences between the two survey datasets.

| Structural measure | 2020 | 2021 |
| --- | ---: | ---: |
| Original survey columns | 73 | 109 |

Initially, only one exact column name matched between the datasets: `Response ID`.

After trimming leading and trailing whitespace from column names for comparison, seven common names were identified:

1. Response ID
2. What is your gender?
3. What year were you born?
4. Which of the following best describes your current occupation?
5. Which of the following best describes your household?
6. Which of the following best describes your industry?
7. How many people are currently employed by your organisation?

No duplicate column names were introduced by whitespace normalization.

**Interpretation:** The datasets have substantially different structures and question naming conventions. The seven matching names provide an initial basis for cross-year comparison, but question wording, response categories, and measurement definitions must be verified before comparing their values.

**Treatment decision:** The original datasets were retained separately. No raw concatenation was performed at this stage. `Response ID` was not treated as a cross-year employee identifier.

## Cross-Year Categorical Variable Comparability Assessment

A comparison of categorical response options was conducted across the 2020 and 2021 remote-work surveys. Leading, trailing, and repeated whitespace were normalized for diagnostic comparison. The original source values were not modified during this assessment.

| Variable | 2020 Categories | 2021 Categories | Exact Category Matches | Assessment |
| --- | ---: | ---: | ---: | --- |
| Gender | 3 | 4 | 2 | Comparable after harmonising equivalent refusal labels |
| Household | 7 | 7 | 7 | Strong category-label comparability |
| Industry | 19 | 19 | 12 | Comparable after seven shortened-label mappings were verified and harmonised |
| Organisation size | 5 | 5 | 4 | Requires verification of differing final category definitions |

### Gender

Male and Female categories match exactly across both survey years. The refusal responses differ in wording: `Rather not say` in 2020 and `I would rather not say` in 2021. These will be harmonised into a common refusal category for descriptive comparison, while the 2021 `Other` category will remain distinct.

### Household

All seven response categories match after whitespace normalization. This supports cross-year descriptive comparison, subject to confirmation that the question wording and response definitions are consistent.

### Industry

Twelve of the 19 category labels match exactly. The remaining seven 2021 labels are shortened versions of corresponding 2020 industry labels. The initial diagnostic treated these mappings as provisional; subsequent harmonisation work verified the seven label correspondences and applied them in a derived harmonised field. Original survey labels were preserved.

### Organisation Size

Four categories match exactly. The remaining categories differ: `I am the only employee` in 2020 and `I am a sole trader/owner-operator` in 2021. Their equivalence has not been established. They will remain separate unless the original survey definitions confirm that they represent the same classification.

### Comparability Decision

Cross-year descriptive comparisons will prioritize variables with matching question concepts and response definitions. Any harmonisation will be explicitly documented and applied to derived analytical datasets rather than modifying the raw source data. Variables with unresolved category-definition differences will be analysed separately or excluded from direct cross-year comparisons.

## Industry Category Harmonisation Assessment

The 2020 and 2021 surveys contain 19 industry categories each. Twelve category labels match exactly after whitespace normalization. Seven additional categories have consistent wording differences, with the 2021 survey using shortened versions of the corresponding 2020 labels.

The following seven shortened-label mappings were verified during preparation and applied in the derived harmonised industry field:

| 2020 Category | 2021 Category | 2020 Responses | 2021 Responses |
| --- | --- | ---: | ---: |
| Accommodation and Food Services | Accommodation and Food | 32 | 27 |
| Administrative and Support Services | Administrative and Support | 76 | 70 |
| Arts and Recreation Services | Arts and Recreation | 38 | 35 |
| Electricity, Gas, Water and Waste Services | Electricity, Gas, Water and Waste | 29 | 28 |
| Financial and Insurance Services | Financial and Insurance | 173 | 204 |
| Professional, Scientific and Technical Services | Professional, Scientific and Technical | 259 | 163 |
| Rental, Hiring and Real Estate Services | Rental, Hiring and Real Estate | 25 | 22 |

The frequency assessment confirms that all seven corresponding categories have non-zero responses in both survey years. The shortened labels were treated as equivalent industry categories during the final harmonisation process. A separate mapping dictionary was applied to the derived analytical dataset; original survey values remain unchanged.

The two survey samples are independent. Differences in category response counts must not be interpreted as changes in the size of the corresponding industries or as longitudinal changes in workforce composition.

## Organisation-Size Category Comparability Assessment

The organisation-size question contains five response categories in each survey year. Four categories match exactly:

- More than 200
- Between 20 and 199
- Between 5 and 19
- Between 1 and 4

The remaining categories differ:

| Survey Year | Category | Responses |
| --- | --- | ---: |
| 2020 | I am the only employee | 63 |
| 2021 | I am a sole trader/owner-operator | 50 |

The two descriptions may represent related employment arrangements, but their equivalence has not been established. A sole trader or owner-operator may not necessarily be classified in the same way as an individual who is the only employee of an organisation.

**Decision:** The four identical categories are suitable for cross-year descriptive comparison, subject to confirmation of the underlying question definitions. The final categories will remain separate until their equivalence can be verified from the original survey documentation.

No automatic mapping will be applied to these two categories. Original response labels will be retained in the source datasets.

## Consolidated Cross-Year Categorical Comparability Decisions

The categorical assessment identified four variables suitable for cross-year descriptive analysis, subject to their respective harmonisation requirements.

| Variable | Decision | Harmonisation Treatment |
| --- | --- | --- |
| Gender | Comparable after harmonisation | Standardize refusal response wording; retain Other separately |
| Household | Comparable | Whitespace normalization only |
| Industry | Comparable after verified harmonisation | Seven shortened 2021 labels mapped to their corresponding 2020 labels in the derived harmonised field |
| Organisation Size | Partially comparable | Compare four identical categories; retain differing final categories separately |

The following principles will guide subsequent analytical preparation:

1. Original survey datasets will remain unchanged.
2. Harmonisation will be performed only in derived analytical datasets.
3. Original response labels will be retained where category equivalence is uncertain.
4. The seven shortened 2021 industry labels were verified and mapped in the derived harmonised field; original labels remain preserved.
5. Organisation-size categories with differing definitions will not be merged without supporting evidence.
6. Cross-year comparisons will be descriptive because the 2020 and 2021 surveys contain independent respondent samples.

These decisions document the categorical harmonisation rules applied during analytical preparation.

## Future Remote-Work Preference: Cross-Year Comparison

The 2020 and 2021 surveys contain similarly worded questions asking respondents how much of their work time they would prefer to work remotely if COVID-19 were cured or eradicated.

The questions measure a similar hypothetical future preference and are suitable candidates for descriptive cross-year comparison after response-label harmonisation.

| Measure | 2020 | 2021 |
| --- | ---: | ---: |
| Total respondents | 1,507 | 1,512 |
| Valid responses | 1,371 | 1,512 |
| Missing responses | 136 | 0 |
| Valid response rate | 90.98% | 100% |

The response label `I would not have preferred to work remotely` in 2020 was standardized to `I would prefer not to work remotely`, matching the 2021 wording.

Percentages were calculated using valid responses for each year rather than total survey respondents.

Key descriptive findings:

- The preference for working remotely 50% of the time decreased from 22.17% in 2020 to 18.45% in 2021, a difference of -3.72 percentage points.
- The preference for working remotely 100% of the time increased from 12.11% to 14.81%, a difference of +2.70 percentage points.
- The preference not to work remotely increased from 6.49% to 7.28%, a difference of +0.79 percentage points.

The most frequently selected response in both years was 50% remote working.

**Analytical limitation:** The surveys contain independent respondent samples. These differences describe the observed distributions and do not establish individual-level changes or causal relationships. The 2020 missing responses are excluded from the percentage denominator.

## 2021 Current vs Preferred Hybrid-Working Frequency Assessment

**Objective:** Assess whether respondents who had experienced working partly remotely and partly at their employer's workplace preferred to maintain or change the frequency of this arrangement.

**Survey context:** Respondents were first asked whether they had worked part of their day remotely and part at their employer's workplace during the preceding six months. Those questions were followed by questions on how often they currently worked this way and how often they would prefer to work this way.

**Response completeness:**

- Total survey respondents: 1,512
- Valid responses to current hybrid-working frequency: 921
- Missing current-frequency responses: 591
- Valid responses to preferred hybrid-working frequency: 921
- Missing preferred-frequency responses: 591
- Respondents included in the paired comparison: 921

**Respondent-level comparison:**

| Preference direction | Respondents | Percentage |
| --- | ---: | ---: |
| Prefer the same frequency | 428 | 46.47% |
| Prefer more remote work | 292 | 31.70% |
| Prefer less remote work | 201 | 21.82% |
| Total | 921 | 100.00% |

**Data preparation and validation:**

- Standardized category labels using whitespace normalization.
- Converted the ordered frequency categories into ordinal ranks.
- Compared each respondent's preferred frequency against their current frequency.
- Confirmed that all 921 valid respondent pairs were classified.
- Retained missing responses rather than imputing values.

**Interpretation:** The largest group (46.47%) preferred to maintain its current hybrid-working frequency. However, 31.70% preferred more remote work, compared with 21.82% who preferred less remote work. This represents a net difference of 91 respondents favouring more rather than less remote work.

**Limitations:** The comparison is based on self-reported survey responses from 2021. The ordinal categories indicate the direction of preference, not an exact change in remote-working hours. The findings describe respondent preferences and do not establish causal relationships with productivity or employee satisfaction.

### 2021 Employer Remote-Work Policy Change Assessment

**Objective:** Examine whether employers changed or updated their remote-working policies following the onset of COVID-19.

**Survey question:** Has your employer changed or updated their policy on remote work since COVID-19 (February/March 2020)?

**Response completeness:**

- Total respondents: 1,512
- Valid responses: 1,512
- Missing responses: 0
- Response coverage: 100%

**Response distribution:**

| Response | Respondents | Percentage |
| --- | ---: | ---: |
| Yes | 1,103 | 72.95% |
| No | 409 | 27.05% |
| Total | 1,512 | 100.00% |

**Interpretation:** A substantial majority (72.95%) reported that their employers changed or updated remote-working policies following the onset of COVID-19. The remaining 27.05% reported no change.

**Data-quality assessment:** All respondents provided a valid answer. No missing values were identified. Percentages were calculated using the full respondent population of 1,512.

**Limitation:** The question identifies whether a policy change occurred but does not establish the direction, extent, or effectiveness of the change.

### 2021 Employer-Required Workplace Attendance Assessment

**Objective:** Examine the proportion of working time employees are required to spend at their employer's physical workplace under existing employer attendance policies.

**Eligibility condition:** Only respondents who answered Yes to having an employer policy requiring workplace attendance some of the time were included.

**Response completeness:**

- Total survey respondents: 1,512
- Respondents reporting an attendance policy: 762
- Eligible respondents: 762
- Valid follow-up responses: 762
- Missing follow-up responses among eligible respondents: 0

**Required attendance distribution:**

| Required workplace attendance | Respondents | Percentage |
| --- | ---: | ---: |
| 50% | 126 | 16.54% |
| 20% | 117 | 15.35% |
| 100% | 113 | 14.83% |
| 60% | 85 | 11.15% |
| 40% | 84 | 11.02% |
| 80% | 62 | 8.14% |
| 30% | 60 | 7.87% |
| 10% | 35 | 4.59% |
| 90% | 30 | 3.94% |
| Less than 10% | 30 | 3.94% |
| 70% | 20 | 2.62% |
| **Total** | **762** | **100.00%** |

**Key observations:**

- The 50% workplace attendance category was the most frequently reported requirement (16.54%).
- The 20% category accounted for 15.35%.
- 14.83% reported a full-time workplace attendance requirement.
- Employer attendance requirements varied considerably across the response categories.

**Data-quality assessment:** The follow-up question had 750 missing responses across the full survey population. Cross-tabulation established that all 552 respondents who answered No and all 198 who answered Unsure on the preceding attendance-policy question had missing follow-up responses. This pattern is consistent with conditional survey routing. All 762 eligible respondents answered the follow-up question.

**Limitation:** These results describe reported employer policy requirements, not necessarily employees' actual attendance behaviour.

### 2021 Employer Remote-Working Policy and Employee Perception Assessment

**Objective:** Examine employee agreement with employer remote-working policies and their overall perception of those policies.

**Response completeness:**

- Total respondents: 1,512
- All five questions had 1,512 valid responses.
- Missing responses: 0 for each question.
- Response coverage: 100%.

**Employer policy agreement results:**

| Statement | Agree | Neutral | Disagree |
| --- | ---: | ---: | ---: |
| My employer's remote working policy suits me | 68.45% | 18.32% | 13.23% |
| I get to choose how much work I do remotely | 56.88% | 16.14% | 26.98% |
| I choose which days I work remotely | 64.09% | 13.76% | 22.16% |
| My direct manager has discretion to allow or deny remote work | 65.21% | 18.25% | 16.53% |

Agreement combines Strongly agree and Somewhat agree. Disagreement combines Strongly disagree and Somewhat disagree.

**Overall employer policy perception:**

| Perception | Respondents | Percentage |
| --- | ---: | ---: |
| Strongly Positive | 539 | 35.65% |
| Somewhat Positive | 512 | 33.86% |
| Neither positive nor negative | 297 | 19.64% |
| Somewhat Negative | 108 | 7.14% |
| Strongly Negative | 56 | 3.70% |

**Key findings:**

- 68.45% agreed that their employer's remote-working policy suited them.
- 56.88% agreed that they could choose how much work they did remotely, the lowest agreement rate among the four policy statements.
- 64.09% agreed that they could choose their remote-working days.
- 65.21% agreed that their direct manager had discretion over remote-working permissions.
- Overall, 69.51% expressed a positive perception of their employer's remote-working policy, while 10.85% expressed a negative perception.

**Data-quality assessment:** All five questions had complete responses. Percentages were calculated using 1,512 valid responses per question. Agreement and disagreement categories were grouped only for summary reporting; original response categories remain unchanged.

**Limitation:** These are self-reported perceptions and agreement levels. They do not establish that employer policy characteristics caused changes in employee productivity, satisfaction, or retention.

### 2021 Employee Remote-Work Experience Assessment

#### Objective

Assess respondents' reported experiences with organisational remote-work support, workplace readiness, collaboration, career perceptions and changes in working habits.

#### Data completeness

Seven employee remote-work experience statements were identified in the 2021 survey. All seven contained 1,512 valid responses, with zero missing values. Percentages were calculated using 1,512 as the denominator for each statement.

#### Response distribution

| Statement | Agree (%) | Neutral (%) | Disagree (%) |
| --- | ---: | ---: | ---: |
| Organisation encouraged remote work | 62.76 | 20.83 | 16.40 |
| Organisation was well prepared | 69.11 | 16.01 | 14.88 |
| Remote work was common | 67.06 | 15.54 | 17.39 |
| Easy to get permission | 69.38 | 17.86 | 12.76 |
| Easy collaboration with colleagues | 69.78 | 15.94 | 14.29 |
| Remote work reduces promotion chances | 28.31 | 33.80 | 37.90 |
| Took more regular breaks | 51.79 | 22.82 | 25.40 |

#### Key findings

1. Collaboration received the highest agreement, with 69.78% reporting that they could easily collaborate with colleagues while working remotely.
2. Organisational preparedness received 69.11% agreement, indicating generally positive perceptions of organisational readiness.
3. A total of 69.38% agreed that obtaining permission to work remotely was easy.
4. The negatively worded promotion statement received 28.31% agreement, 33.80% neutral responses and 37.90% disagreement. This indicates differing perceptions of potential career implications.
5. Agreement that respondents took more regular breaks while working remotely was 51.79%, the lowest among the positively worded statements.

#### Analytical interpretation and limitations

The findings suggest generally positive perceptions of organisational support, remote-work preparedness and collaboration among survey respondents. However, career-related concerns and working habits show more mixed responses.

These results represent self-reported experiences and perceptions. They do not establish actual productivity, promotion outcomes, or causal relationships between remote working and employee performance.

#### Data treatment

- All seven questions were retained.
- No missing-value imputation was required.
- Original response categories were preserved.
- Agreement, neutrality and disagreement were calculated by combining the relevant response categories.
- The negatively worded promotion statement was interpreted separately to avoid reversing its meaning.

#### Conclusion

The 2021 responses indicate generally favourable experiences with organisational remote-work support and collaboration, alongside mixed perceptions of career implications and working habits. These findings can inform the employee experience section of the Remote Work Intelligence dashboard.

### 2021 Employee Well-being Assessment

#### Objective-

Assess respondents' self-reported well-being and activity perceptions in relation to remote-working days and in-person interaction with colleagues.

#### Data completeness-

Three employee well-being statements were identified. Each contained 1,512 valid responses, with zero missing values. Percentages were calculated using 1,512 respondents as the denominator.

#### Response summary

| Statement | Agree (%) | Neutral (%) | Disagree (%) |
| --- | ---: | ---: | ---: |
| Feel better on remote-working days | 59.46 | 29.50 | 11.04 |
| More active on remote-working days | 56.94 | 25.40 | 17.66 |
| Feel better when seeing colleagues in person | 53.17 | 32.94 | 13.89 |

#### Key findings-

1. A total of 59.46% agreed that they felt better on days when working remotely.
2. 56.94% agreed that they were more active on remote-working days.
3. 53.17% agreed that they felt better on days when they saw colleagues in person.
4. In-person interaction recorded the highest neutral response at 32.94%, indicating that a considerable proportion of respondents neither agreed nor disagreed with the statement.

#### Analytical interpretation and limitations-

The results indicate generally positive self-reported perceptions of both remote-working days and in-person interaction. These findings suggest that employee well-being experiences may involve benefits associated with both working arrangements.

However, the survey does not establish that remote working or in-person interaction causes improvements in well-being or physical activity. The responses are subjective perceptions and should not be interpreted as clinical measurements or objective activity records.

#### Data treatment-

- All three statements were retained.
- No missing-value imputation was required.
- Original response categories were preserved.
- Agreement, neutrality and disagreement were calculated by combining the relevant response categories.
- All percentages used the valid response count of 1,512.

#### Conclusion-

The 2021 survey responses indicate positive perceptions of well-being during remote-working days and during days involving in-person interaction. Both findings provide useful context for evaluating employee experience across different working arrangements.

### 2021 Workplace-Based Remote-Work Barrier Assessment

#### Objective_

Assess the barriers associated with working at an employer's workplace while some colleagues work remotely, using the survey's biggest-barrier and smallest-barrier questions.

#### Question structure and response validation

The survey contained 14 biggest-barrier questions and 14 smallest-barrier questions, covering eight recurring barrier categories:

1. Noisy work environment
2. Interruptions
3. Connectivity/internet issues
4. Lack of appropriate work and meeting spaces
5. Problems with audio-visual setup
6. Difficulty collaborating with remote colleagues
7. Difficulty innovating
8. Lack of privacy

Of the 1,512 respondents, 896 provided all 14 responses in each question group, while 616 had all 14 responses missing in both groups.

The response structure was validated:

- Biggest-barrier selections: 896 × 14 = 12,544.
- Smallest-barrier selections: 896 × 14 = 12,544.
- No partial response patterns were identified among the 896 respondents who answered these questions.

#### Biggest-barrier results

| Barrier | Selection count | Selection share |
| --- | ---: | ---: |
| Difficulty collaborating with remote colleagues | 2,113 | 16.84% |
| Interruptions | 2,036 | 16.23% |
| Noisy work environment | 1,662 | 13.25% |
| Connectivity/internet issues | 1,609 | 12.83% |
| Problems with audio-visual setup | 1,508 | 12.02% |
| Lack of appropriate work and meeting spaces | 1,387 | 11.06% |
| Difficulty innovating | 1,294 | 10.32% |
| Lack of privacy | 935 | 7.45% |
| **Total** | **12,544** | **100.00%** |

Difficulty collaborating with remote colleagues had the largest share of biggest-barrier selections (16.84%), followed by interruptions (16.23%). Lack of privacy had the smallest share (7.45%).

#### Smallest-barrier results

| Barrier | Selection count | Selection share |
| --- | ---: | ---: |
| Noisy work environment | 1,886 | 15.04% |
| Connectivity/internet issues | 1,863 | 14.85% |
| Lack of privacy | 1,640 | 13.07% |
| Interruptions | 1,607 | 12.81% |
| Lack of appropriate work and meeting spaces | 1,581 | 12.60% |
| Problems with audio-visual setup | 1,422 | 11.34% |
| Difficulty innovating | 1,397 | 11.14% |
| Difficulty collaborating with remote colleagues | 1,148 | 9.15% |
| **Total** | **12,544** | **100.00%** |

Noisy work environment had the largest share of smallest-barrier selections (15.04%), while difficulty collaborating with remote colleagues had the smallest share (9.15%).

#### Analytical interpretation

Collaboration difficulties ranked highest among biggest-barrier selections but lowest among smallest-barrier selections. Interruptions also featured prominently among the biggest barriers. Noisy work environments ranked first among smallest-barrier selections.

These results suggest that collaboration and interruptions were relatively prominent concerns in the survey's comparative barrier questions.

#### Data-quality decisions and limitations

- The 616 respondents with missing barrier responses were retained; missing values were not replaced with zero.
- No imputation was performed.
- Selection shares were calculated using 12,544 recorded selections as the denominator for each group.
- Percentages represent shares of recorded selections, not percentages of respondents experiencing a particular barrier.
- The results reflect comparative selections across the survey's question combinations, not an independent measurement of absolute barrier prevalence or severity.
- Missingness was observed among respondents both with and without reported hybrid-work experience. Therefore, the missing responses cannot be attributed exclusively to hybrid-work status or assumed to represent a confirmed skip pattern.
- Findings are descriptive and self-reported; they do not establish causal relationships.

**Validation status:** Passed. Both question groups contained 12,544 recorded selections, with all 896 responding participants completing the 14 questions in their respective group.

### 2020 Remote-Work Barrier Assessment

#### Objective_-

Examine the barriers respondents considered most and least significant when performing their own work remotely.

#### Question structure and response validation_-

The survey contained 10 most-significant-barrier questions and 10 least-significant-barrier questions.

All 1,507 respondents answered all 10 questions in each group. No missing responses or incomplete response patterns were identified.

- Most significant selections: 1,507 × 10 = 15,070.
- Least significant selections: 1,507 × 10 = 15,070.
- Fourteen distinct barrier categories were identified in each group.

#### Most significant barriers

| Barrier | Selection count | Selection share |
| --- | ---: | ---: |
| Lack of motivation | 2,211 | 14.67% |
| Difficulty collaborating remotely | 1,763 | 11.70% |
| Feeling left out and/or isolated | 1,561 | 10.36% |
| IT equipment | 1,299 | 8.62% |
| Connectivity | 1,155 | 7.66% |
| Management discourages remote working | 1,106 | 7.34% |
| Tasks that cannot be done remotely | 1,071 | 7.11% |
| Living situation | 919 | 6.10% |
| Cyber security | 815 | 5.41% |
| Workspace | 768 | 5.10% |
| Caring responsibilities | 708 | 4.70% |
| Poor management | 698 | 4.63% |
| Lack of remote working skills | 516 | 3.42% |
| Organisation's software and systems | 480 | 3.19% |
| **Total** | **15,070** | **100.00%** |

Lack of motivation had the largest share of most-significant-barrier selections (14.67%), followed by difficulty collaborating remotely (11.70%) and feeling left out or isolated (10.36%).

#### Least significant barriers

| Barrier | Selection count | Selection share |
| --- | ---: | ---: |
| Lack of motivation | 2,406 | 15.97% |
| Caring responsibilities | 1,630 | 10.82% |
| Living situation | 1,254 | 8.32% |
| Feeling left out and/or isolated | 1,135 | 7.53% |
| Workspace | 1,096 | 7.27% |
| Connectivity | 1,060 | 7.03% |
| Management discourages remote working | 992 | 6.58% |
| IT equipment | 928 | 6.16% |
| Lack of remote working skills | 892 | 5.92% |
| Poor management | 870 | 5.77% |
| Tasks that cannot be done remotely | 746 | 4.95% |
| Organisation's software and systems | 736 | 4.88% |
| Cyber security | 705 | 4.68% |
| Difficulty collaborating remotely | 620 | 4.11% |
| **Total** | **15,070** | **100.00%** |

Lack of motivation also had the largest share of least-significant-barrier selections (15.97%). Difficulty collaborating remotely had the smallest share (4.11%).

#### Cross-year comparability assessment

The 2020 questions examined barriers to respondents performing their own work remotely. The 2021 questions examined barriers encountered when respondents worked at their employer's workplace while some colleagues worked remotely.

Although some categories have similar concepts, the question contexts, category definitions, and number of question combinations differ.

Consequently:

- The two years' barrier counts and percentages should not be combined.
- Barrier rankings should not be presented as direct year-on-year changes.
- Similar categories may be discussed as conceptual overlaps, with explicit contextual qualifications.
- Each year's findings should be presented independently.

#### Data-quality decisions and limitations-

- All 1,507 respondents had complete responses in both question groups.
- No missing-value treatment or imputation was required for these columns.
- Selection shares use 15,070 recorded selections as the denominator for each group.
- Percentages represent shares of selections, not percentages of respondents.
- Results describe relative selections within the survey design and should not be interpreted as absolute barrier prevalence or severity.

**Validation status:** Passed. Both groups contained 15,070 selections, with no missing or incomplete respondent records.

## Productivity Assessment (2020–2021)

### 1. Respondents' Self-Reported Remote Productivity

Both surveys included a question asking respondents to compare their hourly productivity when working remotely with their productivity at their employer's workplace. The question defines productivity in terms of the amount and quality of work achieved per hour.

| Validation | 2020 | 2021 |
| --- | ---: | ---: |
| Total respondents | 1,507 | 1,512 |
| Valid responses | 1,507 | 1,512 |
| Missing responses | 0 | 0 |
| Response categories | 11 | 11 |

The response categories were consistent across both years, apart from a minor wording difference in the lowest productivity category. The categories were harmonised for descriptive comparison while the original survey data remained unchanged.

#### Grouped productivity distribution

| Productivity perception | 2020 Count | 2020 % | 2021 Count | 2021 % | Change (pp) |
| --- | ---: | ---: | ---: | ---: | ---: |
| More productive | 806 | 53.48% | 966 | 63.89% | +10.41 |
| About the same | 437 | 29.00% | 330 | 21.83% | -7.17 |
| Less productive | 264 | 17.52% | 216 | 14.29% | -3.23 |
| **Total** | **1,507** | **100%** | **1,512** | **100%** | |

**Key observations:**

- The proportion reporting higher productivity while working remotely increased by 10.41 percentage points.
- The proportion reporting about the same productivity declined by 7.17 percentage points.
- The proportion reporting lower productivity declined by 3.23 percentage points.
- More productive was the largest grouped category in both survey years.

These findings describe differences between two independent survey samples. They do not establish individual-level changes or prove that remote working caused productivity to increase.

### 2. Managers' Perceived Focus on Results (2021)

The survey included a statement asking whether managing people remotely makes managers more focused on results.

| Response | Count | Percentage of valid responses |
| --- | ---: | ---: |
| Strongly agree | 151 | 25.38% |
| Somewhat agree | 256 | 43.03% |
| Neither agree nor disagree | 138 | 23.19% |
| Somewhat disagree | 43 | 7.23% |
| Strongly disagree | 7 | 1.18% |
| **Total valid responses** | **595** | **100%** |

- Combined agreement: 68.40%.
- Neutral: 23.19%.
- Combined disagreement: 8.40%.

There were 917 missing responses. The survey recorded 697 managers, of whom 595 answered this question. Therefore, 102 managers did not provide a valid response, while 815 non-managers were also represented among the missing responses.

Percentages use 595 valid responses as the denominator, not the full survey population or all managers.

The results indicate that most managers who answered agreed with the statement. This measures their reported perception and does not demonstrate an objective improvement in management performance.

### 3. Managers' Assessment of Employees' Remote Productivity (2021)

Managers were separately asked to assess the hourly productivity of employees they manage when those employees work remotely.

| Productivity perception | Count | Percentage |
| --- | ---: | ---: |
| More productive | 498 | 71.45% |
| About the same | 112 | 16.07% |
| Less productive | 87 | 12.48% |
| **Total valid responses** | **697** | **100%** |

There were 815 missing responses. The 697 valid responses match the number of respondents who identified as managers.

The results indicate that most responding managers perceived employees they manage as more productive when working remotely. This is a manager assessment, not a direct employee-reported productivity measure or an objective productivity measurement.

### 4. Data Quality and Analytical Decisions

1. No missing responses were identified for the main self-reported productivity question in either year.
2. The two main productivity questions were treated as comparable descriptive measures, with a minor response-label wording difference documented and harmonised.
3. Manager-specific questions were analysed separately from the full respondent population.
4. The manager-focus question used 595 valid responses as its denominator.
5. The managed-employee productivity question used 697 valid manager responses as its denominator.
6. Missing responses were retained as missing and were not replaced with zero or another category.
7. Productivity categories were grouped into more productive, about the same, and less productive for summary analysis.
8. All productivity findings represent subjective perceptions. They should not be interpreted as objective measures of employee output or evidence of causation.

### 5. Dashboard Implications

The productivity analysis supports:

- A cross-year comparison of respondents' perceived remote productivity.
- A grouped productivity distribution showing more productive, about the same, and less productive responses.
- A separate 2021 manager-focus measure.
- A separate 2021 manager assessment of employee remote productivity.

The three measures must remain distinct because they represent different questions and respondent populations.

## Additional Employee Experience Assessment (2020–2021)

### 1. 2020 Best and Worst Aspects of Remote Working

The 2020 survey asked respondents to compare remote working with working at their employer's workplace and identify the best and worst aspects across six question groups.

Each respondent provided six best-aspect selections and six worst-aspect selections.

| Validation | Best aspects | Worst aspects |
| --- | ---: | ---: |
| Question columns | 6 | 6 |
| Responses per question | 1,507 | 1,507 |
| Total selections | 9,042 | 9,042 |
| Missing responses | 0 | 0 |

#### Consolidated best aspects

| Aspect | Selections | Percentage |
| --- | ---: | ---: |
| My work-life balance | 1,829 | 20.23% |
| Preparing for work and commuting | 1,485 | 16.42% |
| Managing my personal commitments | 1,082 | 11.97% |
| My daily expenses | 972 | 10.75% |
| Managing my family responsibilities | 733 | 8.11% |
| My job satisfaction | 633 | 7.00% |
| My mental wellbeing | 562 | 6.22% |
| The number of hours I work | 502 | 5.55% |
| My personal relationships | 417 | 4.61% |
| My working relationships | 285 | 3.15% |
| My opportunities to socialise | 274 | 3.03% |
| My on-the-job learning opportunities | 268 | 2.96% |

#### Consolidated worst aspects

| Aspect | Selections | Percentage |
| --- | ---: | ---: |
| My opportunities to socialise | 1,653 | 18.28% |
| My working relationships | 1,647 | 18.21% |
| My on-the-job learning opportunities | 1,070 | 11.83% |
| The number of hours I work | 930 | 10.29% |
| My mental wellbeing | 724 | 8.01% |
| My job satisfaction | 586 | 6.48% |
| My personal relationships | 464 | 5.13% |
| My daily expenses | 455 | 5.03% |
| My work-life balance | 453 | 5.01% |
| Managing my family responsibilities | 380 | 4.20% |
| Managing my personal commitments | 352 | 3.89% |
| Preparing for work and commuting | 328 | 3.63% |

#### Key observations

- Work-life balance was the most frequently selected best aspect of remote working, accounting for 20.23% of selections.
- Preparing for work and commuting was the second most frequently selected best aspect at 16.42%.
- Opportunities to socialise and working relationships were the two leading worst aspects, accounting for 18.28% and 18.21% of selections respectively.
- On-the-job learning opportunities also appeared prominently among the worst aspects at 11.83%.

The percentages represent shares of the 9,042 selections in each group of six questions. They do not represent percentages of unique respondents.

### 2. 2021 Changes in Remote-Work Barriers

The 2021 survey asked respondents whether 16 remote-work barriers had improved, worsened or stayed about the same over the previous six months.

Each barrier question had 1,512 valid responses and no missing values.

The six original response options were consolidated into four analytical groups:

- Improved: Somewhat improved + Significantly improved.
- Stayed the same: Stayed about the same.
- Worsened: Somewhat worsened + Significantly worsened.
- Not a barrier: Not a barrier for me.

#### Consolidated results

| Barrier | Improved % | Stayed same % | Worsened % | Not a barrier % |
| --- | ---: | ---: | ---: | ---: |
| Caring responsibilities | 28.11% | 36.11% | 9.06% | 26.72% |
| Connectivity | 27.65% | 39.55% | 13.36% | 19.44% |
| Organisation software and systems | 32.87% | 40.54% | 11.11% | 15.48% |
| Difficulty collaborating remotely | 31.15% | 34.19% | 17.26% | 17.39% |
| Poor management | 21.96% | 40.28% | 15.54% | 22.22% |
| IT equipment | 27.71% | 41.27% | 15.15% | 15.87% |
| Feeling left out and/or isolated | 18.32% | 36.11% | 24.14% | 21.43% |
| Extra costs | 27.18% | 35.78% | 15.94% | 21.10% |
| Cyber security | 23.81% | 43.72% | 11.38% | 21.10% |
| Tasks that cannot be done remotely | 21.03% | 39.68% | 14.35% | 24.93% |
| Workspace | 29.30% | 38.16% | 14.68% | 17.86% |
| Motivation | 31.15% | 34.26% | 19.05% | 15.54% |
| Management discourages remote working | 26.65% | 32.21% | 15.28% | 25.86% |
| Living situation | 25.73% | 42.53% | 8.66% | 23.08% |
| Lack of remote-working skills | 26.72% | 34.99% | 8.33% | 29.96% |
| Health and safety when working remotely | 32.87% | 37.24% | 9.99% | 19.91% |

#### Key observations-

- Feeling left out and/or isolated recorded the highest worsening percentage at 24.14%.
- Motivation recorded the second-highest worsening percentage at 19.05%.
- Difficulty collaborating remotely followed at 17.26%.
- Organisation software and systems and health and safety recorded the highest improvement percentages at 32.87% each.
- Cyber security had the highest percentage of respondents reporting that the barrier stayed about the same, at 43.72%.

These findings describe respondents' reported changes over the previous six months. They do not establish the causes of those changes or prove that a particular employer intervention produced an improvement.

### 3. Analytical and Data Quality Decisions

1. The 2020 best/worst aspect analysis combines six question columns per group, with 9,042 selections in each group.
2. Consolidated 2020 percentages use total selections as their denominator, not unique respondents.
3. The 2021 barrier-change analysis contains 16 distinct barrier questions.
4. Each 2021 barrier question uses its own 1,512 valid responses as the denominator.
5. The original six response options were retained conceptually and grouped into four summary categories only for descriptive analysis.
6. "Not a barrier for me" remains distinct from improved, unchanged and worsened.
7. The 2020 best/worst aspect questions and 2021 barrier-change questions measure different concepts and reference periods. Their results should not be combined into a direct cross-year comparison.

### 4. Dashboard Implications

Potential dashboard visuals include:

- A ranked comparison of the best and worst aspects of remote working in 2020.
- A 100% stacked bar chart showing the four change categories for each 2021 barrier.
- A ranked view of barriers with the highest reported worsening percentages.

These visuals should preserve the different denominators and reference periods.

## Actual Remote-Work Participation and Frequency Assessment (2020–2021)

### Objective-_

Assess respondents' reported actual remote-working frequency across the reference periods covered by the 2020 and 2021 surveys.

### 2020 survey

Both actual remote-work frequency questions had 1,507 valid responses and zero missing values.

- Last year: The most common response was less than 10% of working time (268 responses; 17.78%), followed by rarely or never (250; 16.59%).
- Last three months: The most common response was 100% remote working (543; 36.03%), followed by 90% (146; 9.69%).

### 2021 survey

Both actual remote-work frequency questions had 1,512 valid responses and zero missing values.

- Last quarter of 2020 (October–December): The most common response was 100% remote working (366; 24.21%), followed by 50% (182; 12.04%).
- This year: The most common response was 100% remote working (258; 17.06%), followed by 50% (165; 10.91%) and 20% (163; 10.78%).

### Key observations_-

- All four questions had complete responses, with no missing values.
- The 2020 last-three-months distribution had a substantial concentration of respondents reporting entirely remote work.
- In the 2021 survey, entirely remote work was the most frequently selected category in both reference periods.
- The proportion reporting 100% remote work was lower in the 2021 current-year question than in the last-quarter-of-2020 question.

### Data-quality and analytical decisions

- Retain all valid responses.
- No missing-value treatment is required for these four questions.
- Preserve the original response categories during cleaning.
- Do not treat the response categories as exact continuous measurements without a documented conversion rule.
- Do not directly compare the four distributions as equivalent year-on-year periods because their reference windows differ.
- Interpret results as self-reported remote-working frequency rather than independently verified working arrangements.

### Conclusion-_

The questions provide useful descriptive evidence of actual remote-working participation across the survey periods. They complement the preferred remote-working frequency analysis by distinguishing reported working arrangements from respondents' preferences.

## Data Cleaning, Preparation and Harmonisation

### Preparation approach

The 2020 and 2021 remote-work survey datasets were prepared independently. Original raw files were preserved, and all cleaning and harmonisation operations were performed on working copies.

| Dataset | Original records | Original columns | Prepared records | Prepared columns |
| --- | ---: | ---: | ---: | ---: |
| 2020 | 1,507 | 73 | 1,507 | 83 |
| 2021 | 1,512 | 109 | 1,512 | 116 |

### Cleaning and standardisation decisions

- Standardised column names by removing leading/trailing whitespace and collapsing repeated whitespace.
- Standardised categorical response whitespace, including non-breaking spaces and leading/trailing spaces.
- Preserved original survey response fields.
- Created separate harmonised fields for cross-year categorical comparisons.
- Retained missing values rather than applying unsupported imputation.
- Retained anomalous time-allocation and birth-year values, with quality flags where appropriate.
- Preserved the original survey identifiers. Response IDs were not treated as cross-year employee identifiers.

### Cross-year harmonisation

Five categorical fields were assessed for comparability:

| Field | Harmonisation decision |
| --- | --- |
| Gender | Standardised equivalent preference-not-to-say labels; retained Other separately |
| Household | Standardised internal whitespace; all seven categories aligned |
| Industry | Mapped seven verified shortened 2021 labels to their corresponding 2020 labels; 19 categories aligned |
| Occupation | Mapped 42 detailed 2021 categories to eight broad occupational groups |
| Organisation size | Retained four identical categories for comparison; kept differently worded final categories separate |

All five harmonised fields contained 1,507 non-missing records in 2020 and 1,512 non-missing records in 2021.

### Export and integrity verification

Prepared datasets were exported to:

- `data/processed/remote_work_survey_2020_prepared.csv`
- `data/processed/remote_work_survey_2021_prepared.csv`

Initial export verification confirmed:

- Expected record and column counts.
- Column names preserved.
- Zero duplicate rows in either exported dataset.
- Original raw datasets remained unchanged.

Value-level verification was conducted separately against the in-memory working datasets.

### Analytical limitations

The two surveys are independent respondent samples, not a longitudinal employee panel. Response IDs do not identify the same individuals across years.

Harmonised categories support selected broad descriptive comparisons, but they do not eliminate differences in survey wording, reference periods, question routing or response context.

All findings should therefore be interpreted within the limitations of the original survey design. Self-reported productivity and employee experience should not be presented as objective performance measurements or evidence of causation.

## Page 2: Remote Work Preferences — Interpretation Limitations

The 2020 and 2021 surveys represent independent respondent samples rather than repeated observations of the same employees. Therefore, differences between the two survey years should not be interpreted as employee-level changes.

The reported remote-working measures also cover different reference periods:

- **2020:** Remote-working time during the last three months.
- **2021:** Remote-working time so far in the year.

Consequently, reported participation is presented separately for each survey year rather than as a direct year-on-year trend.

Future remote-work preferences are more directly comparable because the question wording is consistent across both surveys. Preference percentages exclude missing responses:

- **2020:** 1,371 valid responses; 136 missing.
- **2021:** 1,512 valid responses; no missing responses.

All findings describe self-reported survey responses and should be interpreted within these limitations.
