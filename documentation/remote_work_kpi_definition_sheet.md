# Remote Work Intelligence Dashboard

## KPI Definition Sheet

**Project:** Remote Work Trends, Employee Experience and Productivity
Dashboard

**Purpose:** Define the measures and chart calculations used across the
six-page Power BI dashboard so results can be interpreted consistently
and explained during review or presentation.

------------------------------------------------------------------------

## 1. Scope and interpretation rules

  Survey year                    Respondents

  2020                                 1,507
  2021                                 1,512
  **Total survey responses**       **3,019**

The two survey datasets are independent cross-sectional samples, not a
longitudinal panel. Response IDs are survey-specific and must not be
used to match individuals across years. Year comparisons therefore
describe differences between survey samples, not changes in the same
employees.

### General calculation rules

1. **Respondent counts:** Count valid records or valid answers in the
    relevant response category. Exclude blank or missing answers from
    category counts.
2. **Selection counts:** Where a question permits multiple selections,
    count selections rather than assuming each selection represents a
    different respondent. Totals may exceed the respondent count.
3. **Percentages:** Use valid responses to the question as the
    denominator. For subgroup distributions, use valid responses within
    the relevant subgroup when comparing distributions within groups.
4. **Missing responses:** Do not treat missing answers as a substantive
    response category.
5. **Self-reported measures:** Productivity, collaboration, well-being,
    time allocation, preferences and policy perceptions are
    survey-reported, not independently observed outcomes.
6. **Different question wording or reference periods:** Do not make
    direct year-on-year comparisons unless the underlying construct,
    wording and reference period are sufficiently comparable.
7. **Survey representation:** Industry, occupation and Metro/Regional
    distributions describe the survey sample; they do not establish the
    distribution of the wider national workforce.

------------------------------------------------------------------------

## 2. Page 1 --- Remote Work Overview

  KPI / visual      Definition        Calculation /     Display unit
                                      logic

  Total Survey      Total survey      2020 respondent   Responses
  Responses         records across    count + 2021
                    both years        respondent count  

  Total 2020        Number of records Count of 2020     Respondents
  Respondents       in the 2020       survey records
                    prepared survey
                    table

  Total 2021        Number of records Count of 2021     Respondents
  Respondents       in the 2021       survey records
                    prepared survey
                    table

  Respondents by    Distribution      Count grouped by  Respondents
  Industry          across harmonised Industry
                    industry
                    categories

  Respondents by    Distribution      Count grouped by  Respondents
  Occupation        across harmonised Broad Occupation  
                    broad occupation  Group
                    groups

  Remote-Working    2020 respondents' Count of valid    Respondents
  Participation --- reported          responses grouped
  2020              remote-working    by participation  
                    participation     category
                    category

  Remote-Working    2021 respondents' Count of valid    Respondents
  Participation --- reported          responses grouped
  2021              remote-working    by participation  
                    participation     category
                    category

  Future            2020 respondents' Count of valid    Respondents
  Remote-Working    preferred future  responses grouped
  Preferences ---   remote-working    by preference
  2020              category          category

Future            2021 respondents' Count of valid    Respondents
  Remote-Working    preferred future  responses grouped
  Preferences ---   remote-working    by preference
  2021              category          category

### Page 1 validation references

- 2020 respondents: **1,507**
- 2021 respondents: **1,512**
- Total survey responses: **3,019**
- Future preference question, 2020: **1,371 valid** and **136
    missing**
- Future preference question, 2021: **1,512 valid** and **0 missing**

Participation describes reported experience; future preference describes
stated preference. The 2020 and 2021 future-preference questions have
different valid-response denominators.

------------------------------------------------------------------------

## 3. Page 2 --- Remote Work Preferences

All five visuals display **respondent counts and percentages**.

  Visual            Definition        Count calculation Percentage
                                                        calculation

  Remote-Work       Preferred         Count valid       Category count ÷
  Preferences by    remote-working    preference        valid preference
  Industry          time across       responses grouped responses within
                    industry          by Industry and   the industry
                    categories        preference        group × 100
                                      category

  Remote-Work       Preferred         Count valid       Category count ÷
  Preferences by    remote-working    preference        valid preference
  Metro/Regional    time across Metro responses grouped responses within
  Classification    and Regional      by location       the location
                    respondents       classification    group × 100
                                      and preference
                                      category

  Reported          Reported          Count valid       Category count ÷
  Remote-Working    remote-working    responses by      valid responses
  Time --- Last 3   time during the   reported-time     to that question
  Months            last three months category          × 100

  Reported          Reported          Count valid       Category count ÷
  Remote-Working    remote-working    responses by      valid responses
  Time --- So Far   time so far in    reported-time     to that question
  This Year         the relevant      category          × 100
                    survey year

Preferred         Stated preferred  Count valid       Category count ÷
  Remote-Working    amount of         responses by      valid responses
  Time              remote-working    preferred-time    to that question
                    time              category          × 100

**Interpretation:** Reported time measures reported behaviour; preferred
time measures stated preference. The two reported-time visuals have
different reference windows and should not automatically be treated as
equivalent. For subgroup percentages, use the valid responses within
each subgroup.

------------------------------------------------------------------------

## 4. Page 3A --- Productivity & Support

All eight visuals display **respondent counts only**.

  Visual            Definition        Calculation /     Unit
                                      logic

  2020              2020 respondents' Count valid       Respondents
  Self-Reported     assessment of     responses by
  Remote-Work       remote-work       productivity
  Productivity      productivity      category

  2021              2021 respondents' Count valid       Respondents
  Self-Reported     assessment of     responses by
  Remote-Work       remote-work       productivity
  Productivity      productivity      category

  2020              2020 respondents' Count valid       Respondents
  Organisational    perception of     responses by
  Encouragement for organisational    encouragement
  Remote Working    encouragement     category

  2021              2021 respondents' Count valid       Respondents
  Organisational    perception of     responses by
  Encouragement for organisational    encouragement
  Remote Working    encouragement     category

  2020              2020 respondents' Count valid       Respondents
  Organisational    assessment of     responses by
  Preparedness for  organisational    preparedness
  Remote Working    preparedness      category

  2021              2021 respondents' Count valid       Respondents
  Organisational    assessment of     responses by
  Preparedness for  organisational    preparedness
  Remote Working    preparedness      category

  2020 Ease of      2020 respondents' Count valid       Respondents
  Obtaining         reported ease of  responses by
  Permission for    obtaining         permission-ease
  Remote Work       permission        category

2021 Ease of      2021 respondents' Count valid       Respondents
  Obtaining         reported ease of  responses by
  Permission for    obtaining         permission-ease
  Remote Work       permission        category
  
Productivity is self-reported, not an objective measure of employee
output. Encouragement, preparedness and permission are distinct
dimensions of organisational support. The two survey years are
independent samples.

------------------------------------------------------------------------

## 5. Page 3B --- Collaboration & Experience

The first six visuals display **respondent or selection counts**. The
final visual displays **average hours**.

  Visual            Definition        Calculation /     Unit
                                      logic

  2020 Employee     2020 respondents' Count valid       Respondents
  Perceptions of    assessment of     responses by
  Remote-Work       remote-work       collaboration
  Collaboration     collaboration     category

  2021 Employee     2021 respondents' Count valid       Respondents
  Perceptions of    assessment of     responses by
  Remote-Work       remote-work       collaboration
  Collaboration     collaboration     category

  2020 Employee     2020 respondents' Count valid       Respondents
  Willingness to    willingness to    responses by
  Recommend Remote  recommend remote  recommendation
  Working           working           category

  2021 Employee     2021 respondents' Count valid       Respondents
  Well-being on     reported          responses by
  Remote-Work Days  well-being on     well-being
                    remote-work days  category

  2020 Best Aspects Positive aspects  Count selections  Selections
  of Remote Working selected by       by best-aspect
                    respondents       category

  2020 Worst        Negative aspects  Count selections  Selections
  Aspects of Remote or challenges     by worst-aspect
  Working           selected by       category
                    respondents

2021 Average      Average reported  Average valid     Hours per day
  Daily Time        daily time spent  numeric
  Allocation on     on activities     reported-hour
  Remote-Work Days  during            values for each
                    remote-work days  activity

The 2020 willingness-to-recommend measure and 2021 well-being measure
are different constructs and are not direct year-on-year comparators.
Best/worst-aspect totals may exceed respondent counts if multiple
selections were allowed. Time allocation is self-reported; calculate
each activity's average using valid numeric responses and do not treat
missing values as zero.

------------------------------------------------------------------------

## 6. Page 4 --- Remote Work Barriers

  Visual            Definition        Calculation /     Unit
                                      logic

  Most Significant  Barriers          Count selections  Selections
  Remote-Work       identified as     by barrier
  Barriers --- 2020 most significant  category

  Least Significant Barriers          Count selections  Selections
  Remote-Work       identified as     by barrier
  Barriers --- 2020 least significant category

Remote-Work       Respondents'      Count responses   Responses
  Barrier Changes   assessment of how by barrier and
  --- 2021          individual        reported change
                    barriers changed  category
                    over the
                    preceding six
                    months

### Page 4 validation references

  Validation measure                            Reference value

  2020 most-significant barrier selections           **15,070**
  2020 least-significant barrier selections          **15,070**
  2021 barrier-change responses                      **24,192**
  Number of barriers assessed in 2021                    **16**
  Responses per 2021 barrier                          **1,512**

The 2020 visuals represent selections, not unique respondents. The 2021
visual measures reported changes in barriers, not simply barrier
frequency. Each of the 16 barriers has 1,512 responses;
response-category percentages total 100% per barrier in the validated
summary. The 2021 100% stacked bar chart communicates category shares;
the underlying summary also contains counts and percentages.

------------------------------------------------------------------------

## 7. Page 5 --- Employer Policies & Hybrid Work

All seven retained visuals display **respondent counts**.

  Visual                 Definition        Calculation / logic   Unit

  Employer Policy        Respondents'      Count valid responses Respondents
  Changes Since COVID-19 reports of        by policy-change
                         changes to        category
                         employer
                         remote-work
                         policy since
                         COVID-19

  Hybrid-Working         Whether           Count by Yes/No       Respondents
  Arrangements (Yes/No)  respondents have  response
                         worked part of a
                         day remotely and
                         part at the
                         employer's
                         workplace

  Current Hybrid-Working Frequency of      Count valid responses Respondents
  Frequency              respondents'      by current-frequency  
                         current           category
                         combination of
                         remote and
                         workplace working
                         during a day

  Preferred              Preferred         Count valid responses Respondents
  Hybrid-Working         frequency of      by
  Frequency              combining remote  preferred-frequency
                         and workplace     category
                         working during a
                         day

  Employer Policy        Whether           Count by              Respondents
  Requiring Workplace    respondents       Yes/No/Unsure
  Attendance             report that their response
                         employer requires
                         some workplace
                         attendance

  Required               Amount of work    Count valid responses Respondents
  Workplace-Attendance   time respondents  by
  Amount                 report being      required-attendance
                         required to spend category
                         at the employer's
                         workplace

General Employer       Respondents'      Count valid responses Respondents
  Remote-Work Policy     reported          by satisfaction
  Satisfaction           satisfaction with category
                         employer
                         remote-work
                         policy
  
### Page 5 validation references

  Validation measure                                Reference value

  Hybrid-working arrangements --- Yes                       **921**
  Hybrid-working arrangements --- No                        **591**
  Total 2021 respondents                                  **1,512**
  Current hybrid-frequency valid responses                  **921**
  Preferred hybrid-frequency valid responses                **921**
  Workplace-attendance policy --- Yes                       **762**
  Workplace-attendance policy --- No                        **552**
  Workplace-attendance policy --- Unsure                    **198**
  Required workplace-attendance valid responses             **762**

Current and preferred hybrid-frequency visuals are based on the 921
respondents who reported hybrid-working experience. Required
workplace-attendance amount is based on the 762 respondents who answered
Yes to the attendance-policy question. These are survey-reported
experiences and perceptions, not independently verified employer policy
records.

------------------------------------------------------------------------

## 8. Dashboard filter and denominator guidance

- The Survey Year slicer applies to the year-comparable pages where
    configured. The employer policies and hybrid-work page uses 2021
    data.
- Industry, occupation and Metro/Regional slicers filter relevant
    respondent groups where configured.
- Counts should be interpreted in the context of active year and
    subgroup filters.
- Question-specific valid-response denominators must be used for
    percentages and averages.
- A filtered chart's denominator should reflect valid responses
    remaining under active report filters, not a fixed overall sample
    size unless the measure is explicitly designed that way.

------------------------------------------------------------------------

## 9. Analytical limitations

1. **Independent samples:** The 2020 and 2021 surveys are independent
    cross-sectional samples, not a panel of matched employees.
2. **Reference-period differences:** Questions may refer to different
    periods. Similar labels do not guarantee directly comparable
    measures.
3. **Self-reported data:** Productivity, well-being, collaboration,
    preferences, time allocation and policy experience are
    self-reported.
4. **Multiple selections:** Barrier and best/worst-aspect totals may
    represent selections rather than unique respondents.
5. **Missing responses:** Valid denominators differ by question.
    Missingness should be disclosed and not silently imputed.
6. **Representativeness:** Sample distributions should not be
    generalised to the wider workforce without evidence of a
    representative sampling design.
7. **Association versus causation:** Differences across industries,
    occupations or locations are descriptive and do not demonstrate
    causal effects.

------------------------------------------------------------------------

## 10. Final note

This sheet documents the retained dashboard visuals and the calculation
and interpretation rules established during project development. Where a
precise DAX expression or field-level calculation has not been
independently reviewed, the definition is expressed as business logic
rather than claiming an exact implementation formula. Dashboard measures
should remain aligned with these definitions and validated source
denominators.
