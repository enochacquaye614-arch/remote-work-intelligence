-- ============================================================
-- PROJECT: REMOTE WORK INTELLIGENCE
-- PURPOSE: SQL DATA VALIDATION AND ANALYTICAL DEVELOPMENT
-- DATASETS: REMOTE WORK SURVEYS 2020 AND 2021
-- ============================================================

USE remote_work_intelligence;

-- ============================================================
-- DATABASE TABLE VERIFICATION
-- ============================================================

SHOW TABLES;

-- Verify survey record counts
SELECT
    '2020 Survey' AS dataset,
    COUNT(*) AS total_records
FROM remote_work_survey_2020
UNION ALL
SELECT
    '2021 Survey' AS dataset,
    COUNT(*) AS total_records
FROM remote_work_survey_2021;

-- ============================================================
-- DATA QUALITY VALIDATION
-- ============================================================

-- Check duplicate Response IDs in 2020

SELECT
    response_id,
    COUNT(*) AS occurrence_count
FROM remote_work_survey_2020
GROUP BY response_id
HAVING COUNT(*) > 1;


-- Check duplicate Response IDs in 2021

SELECT
    response_id,
    COUNT(*) AS occurrence_count
FROM remote_work_survey_2021
GROUP BY response_id
HAVING COUNT(*) > 1;


-- Check missing Response IDs in 2020

SELECT
    COUNT(*) AS missing_response_ids
FROM remote_work_survey_2020
WHERE response_id IS NULL;


-- Check missing Response IDs in 2021

SELECT
    COUNT(*) AS missing_response_ids
FROM remote_work_survey_2021
WHERE response_id IS NULL;

DESCRIBE remote_work_survey_2020;

DESCRIBE remote_work_survey_2021;

-- ============================================================
-- MISSING-VALUE ASSESSMENT
-- ============================================================

-- Missing values in harmonised fields: 2020

SELECT
    '2020 Survey' AS dataset,

    SUM(gender_harmonised IS NULL OR TRIM(gender_harmonised) = '') AS missing_gender,

    SUM(household_harmonised IS NULL OR TRIM(household_harmonised) = '') AS missing_household,

    SUM(industry_harmonised IS NULL OR TRIM(industry_harmonised) = '') AS missing_industry,

    SUM(occupation_broad_harmonised IS NULL OR TRIM(occupation_broad_harmonised) = '') AS missing_occupation,

    SUM(organisation_size_harmonised IS NULL OR TRIM(organisation_size_harmonised) = '') AS missing_organisation_size

FROM remote_work_survey_2020;


-- Missing values in harmonised fields: 2021

SELECT
    '2021 Survey' AS dataset,

    SUM(gender_harmonised IS NULL OR TRIM(gender_harmonised) = '') AS missing_gender,

    SUM(household_harmonised IS NULL OR TRIM(household_harmonised) = '') AS missing_household,

    SUM(industry_harmonised IS NULL OR TRIM(industry_harmonised) = '') AS missing_industry,

    SUM(occupation_broad_harmonised IS NULL OR TRIM(occupation_broad_harmonised) = '') AS missing_occupation,

    SUM(organisation_size_harmonised IS NULL OR TRIM(organisation_size_harmonised) = '') AS missing_organisation_size

FROM remote_work_survey_2021;

-- ============================================================
-- HARMONISED CATEGORY VALIDATION
-- ============================================================

-- Gender categories

SELECT '2020 Survey' AS dataset, gender_harmonised AS category, COUNT(*) AS responses
FROM remote_work_survey_2020
GROUP BY gender_harmonised
UNION ALL
SELECT '2021 Survey', gender_harmonised, COUNT(*)
FROM remote_work_survey_2021
GROUP BY gender_harmonised
ORDER BY category, dataset;


-- Household categories

SELECT '2020 Survey' AS dataset, household_harmonised AS category, COUNT(*) AS responses
FROM remote_work_survey_2020
GROUP BY household_harmonised
UNION ALL
SELECT '2021 Survey', household_harmonised, COUNT(*)
FROM remote_work_survey_2021
GROUP BY household_harmonised
ORDER BY category, dataset;


-- Industry categories

SELECT '2020 Survey' AS dataset, industry_harmonised AS category, COUNT(*) AS responses
FROM remote_work_survey_2020
GROUP BY industry_harmonised
UNION ALL
SELECT '2021 Survey', industry_harmonised, COUNT(*)
FROM remote_work_survey_2021
GROUP BY industry_harmonised
ORDER BY category, dataset;


-- Broad occupation categories

SELECT '2020 Survey' AS dataset, occupation_broad_harmonised AS category, COUNT(*) AS responses
FROM remote_work_survey_2020
GROUP BY occupation_broad_harmonised
UNION ALL
SELECT '2021 Survey', occupation_broad_harmonised, COUNT(*)
FROM remote_work_survey_2021
GROUP BY occupation_broad_harmonised
ORDER BY category, dataset;


-- Organisation size categories

SELECT '2020 Survey' AS dataset, organisation_size_harmonised AS category, COUNT(*) AS responses
FROM remote_work_survey_2020
GROUP BY organisation_size_harmonised
UNION ALL
SELECT '2021 Survey', organisation_size_harmonised, COUNT(*)
FROM remote_work_survey_2021
GROUP BY organisation_size_harmonised
ORDER BY category, dataset;

/*
VALIDATION NOTES

Results:
- Gender: shared categories align; 2021 contains one additional
  "Other" response.
- Household: all seven categories align.
- Industry: all 19 categories align.
- Broad occupation: all eight categories align.
- Organisation size: four categories align. The final category
  differs in wording between surveys and remains separate.

All category counts reconcile to the dataset record totals:
2020 = 1,507
2021 = 1,512

Comparability decision:
Do not combine categories whose wording or definitions differ
without supporting evidence.
*/

-- ============================================================
-- DESCRIPTIVE DEMOGRAPHIC ANALYSIS
-- ============================================================
-- Gender distribution

SELECT '2020 Survey' AS survey_year, gender_harmonised AS gender, COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2020), 2) AS percentage
FROM remote_work_survey_2020
GROUP BY gender_harmonised
UNION ALL
SELECT '2021 Survey' AS survey_year, gender_harmonised AS gender, COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2) AS percentage
FROM remote_work_survey_2021
GROUP BY gender_harmonised
ORDER BY gender, survey_year;

-- Household distribution

SELECT '2020 Survey' AS survey_year, household_harmonised AS household_category, COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2020), 2) AS percentage
FROM remote_work_survey_2020
GROUP BY household_harmonised
UNION ALL
SELECT '2021 Survey', household_harmonised, COUNT(*),
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY household_harmonised
ORDER BY household_category, survey_year;

-- Industry distribution

SELECT '2020 Survey' AS survey_year, industry_harmonised AS industry, COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2020), 2) AS percentage
FROM remote_work_survey_2020
GROUP BY industry_harmonised
UNION ALL
SELECT '2021 Survey', industry_harmonised, COUNT(*),
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY industry_harmonised
ORDER BY industry, survey_year;

-- Occupational distribution

SELECT '2020 Survey' AS survey_year, occupation_broad_harmonised AS occupation, COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2020), 2) AS percentage
FROM remote_work_survey_2020
GROUP BY occupation_broad_harmonised
UNION ALL
SELECT '2021 Survey', occupation_broad_harmonised, COUNT(*),
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY occupation_broad_harmonised
ORDER BY occupation, survey_year;

-- Organisation size distribution

SELECT '2020 Survey' AS survey_year, organisation_size_harmonised AS organisation_size, COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2020), 2) AS percentage
FROM remote_work_survey_2020
GROUP BY organisation_size_harmonised
UNION ALL
SELECT '2021 Survey', organisation_size_harmonised, COUNT(*),
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY organisation_size_harmonised
ORDER BY organisation_size, survey_year;

-- ============================================================
-- REMOTE-WORK PARTICIPATION ANALYSIS
-- ============================================================
-- Inspect 2020 survey columns

SHOW COLUMNS FROM remote_work_survey_2020;

-- Identify remote-work participation columns

SHOW COLUMNS FROM remote_work_survey_2020
WHERE Field LIKE '%thinking_about_remote_working_last_year%'
   OR Field LIKE '%thinking_about_remote_working_in_the_last_3_months%';

-- Inspect 2020 last-year remote-work response options

SELECT
    '9e595e52' AS column_reference,
    thinking_about_remote_working_last_year_how_strongly_do_9e595e52 AS response,
    COUNT(*) AS respondent_count
FROM remote_work_survey_2020
GROUP BY thinking_about_remote_working_last_year_how_strongly_do_9e595e52

UNION ALL

SELECT
    '650a0a7a',
    thinking_about_remote_working_last_year_how_strongly_do_650a0a7a,
    COUNT(*)
FROM remote_work_survey_2020
GROUP BY thinking_about_remote_working_last_year_how_strongly_do_650a0a7a

UNION ALL

SELECT
    'd94542d9',
    thinking_about_remote_working_last_year_how_strongly_do_d94542d9,
    COUNT(*)
FROM remote_work_survey_2020
GROUP BY thinking_about_remote_working_last_year_how_strongly_do_d94542d9

UNION ALL

SELECT
    '0a2e223d',
    thinking_about_remote_working_last_year_how_strongly_do_0a2e223d,
    COUNT(*)
FROM remote_work_survey_2020
GROUP BY thinking_about_remote_working_last_year_how_strongly_do_0a2e223d

UNION ALL

SELECT
    '36b5e9f9',
    thinking_about_remote_working_last_year_how_strongly_do_36b5e9f9,
    COUNT(*)
FROM remote_work_survey_2020
GROUP BY thinking_about_remote_working_last_year_how_strongly_do_36b5e9f9

UNION ALL

SELECT
    '0d334017',
    thinking_about_remote_working_last_year_how_strongly_do_0d334017,
    COUNT(*)
FROM remote_work_survey_2020
GROUP BY thinking_about_remote_working_last_year_how_strongly_do_0d334017;


-- Actual remote-work participation during the last year

SELECT
    thinking_about_your_current_job_how_much_of_your_time_d_f8f5e9dd
        AS remote_work_frequency,
    COUNT(*) AS response_count,
    ROUND(
        COUNT(*) * 100.0 /
        (
SELECT COUNT(*)
            FROM remote_work_survey_2020
            WHERE thinking_about_your_current_job_how_much_of_your_time_d_f8f5e9dd
                  IS NOT NULL
              AND TRIM(thinking_about_your_current_job_how_much_of_your_time_d_f8f5e9dd) <> ''), 2) AS percentage
FROM remote_work_survey_2020
WHERE thinking_about_your_current_job_how_much_of_your_time_d_f8f5e9dd
      IS NOT NULL
  AND TRIM(thinking_about_your_current_job_how_much_of_your_time_d_f8f5e9dd) <> ''
GROUP BY
    thinking_about_your_current_job_how_much_of_your_time_d_f8f5e9dd
ORDER BY response_count DESC;

-- Actual remote-work participation during the last 3 months

SELECT
    thinking_about_your_current_job_how_much_of_your_time_d_1c1e8103
        AS remote_work_frequency,
    COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*)
            FROM remote_work_survey_2020
            WHERE thinking_about_your_current_job_how_much_of_your_time_d_1c1e8103
                  IS NOT NULL
              AND TRIM(thinking_about_your_current_job_how_much_of_your_time_d_1c1e8103) <> ''), 2) AS percentage
FROM remote_work_survey_2020
WHERE thinking_about_your_current_job_how_much_of_your_time_d_1c1e8103
      IS NOT NULL
  AND TRIM(thinking_about_your_current_job_how_much_of_your_time_d_1c1e8103) <> ''
GROUP BY
    thinking_about_your_current_job_how_much_of_your_time_d_1c1e8103
ORDER BY response_count DESC;

-- =========================================================
-- Actual remote-work participation during
-- the last quarter of 2020 (October–December)
-- =========================================================
SELECT thinking_about_your_current_job_how_much_of_your_work_t_4153e84e AS remote_work_frequency,
    COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*)
            FROM remote_work_survey_2021
            WHERE thinking_about_your_current_job_how_much_of_your_work_t_4153e84e
                  IS NOT NULL
              AND TRIM(thinking_about_your_current_job_how_much_of_your_work_t_4153e84e) <> ''), 2) AS percentage
FROM remote_work_survey_2021
WHERE thinking_about_your_current_job_how_much_of_your_work_t_4153e84e IS NOT NULL
  AND TRIM(thinking_about_your_current_job_how_much_of_your_work_t_4153e84e) <> ''
GROUP BY thinking_about_your_current_job_how_much_of_your_work_t_4153e84e
ORDER BY response_count DESC;

-- =========================================================
-- Actual remote-work participation so far in 2021
-- =========================================================

SELECT thinking_about_your_current_job_how_much_of_your_work_t_c0f25004 AS remote_work_frequency, COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*)
            FROM remote_work_survey_2021
            WHERE thinking_about_your_current_job_how_much_of_your_work_t_c0f25004 IS NOT NULL
              AND TRIM(thinking_about_your_current_job_how_much_of_your_work_t_c0f25004) <> ''), 2) AS percentage
FROM remote_work_survey_2021
WHERE thinking_about_your_current_job_how_much_of_your_work_t_c0f25004
  AND TRIM(thinking_about_your_current_job_how_much_of_your_work_t_c0f25004) <> ''
GROUP BY thinking_about_your_current_job_how_much_of_your_work_t_c0f25004
ORDER BY response_count DESC;

SELECT COUNT(*) AS total_records,
    COUNT(thinking_about_your_current_job_how_much_of_your_work_t_c0f25004) AS non_null_responses,
    COUNT(DISTINCT thinking_about_your_current_job_how_much_of_your_work_t_c0f25004) AS distinct_categories
FROM remote_work_survey_2021;

-- =========================================================
-- PRODUCTIVITY ANALYSIS
-- 2020 Employee Self-Reported Productivity
-- =========================================================

SELECT 
    this_question_is_about_your_productivity_productivity_m_4fcfba16 AS productivity_category,
    COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 / (SELECT 
                    COUNT(*)
                FROM
                    remote_work_survey_2020
                WHERE
                    this_question_is_about_your_productivity_productivity_m_4fcfba16 IS NOT NULL
                        AND TRIM(this_question_is_about_your_productivity_productivity_m_4fcfba16) <> ''),
            2) AS percentage
FROM
    remote_work_survey_2020
WHERE
    this_question_is_about_your_productivity_productivity_m_4fcfba16 IS NOT NULL
        AND TRIM(this_question_is_about_your_productivity_productivity_m_4fcfba16) <> ''
GROUP BY this_question_is_about_your_productivity_productivity_m_4fcfba16
ORDER BY response_count DESC;

-- =========================================================
-- 2021 Employee Self-Reported Productivity
-- =========================================================

SELECT
    this_question_is_about_your_productivity_productivity_m_1d63e0b7 AS productivity_category, COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*)
            FROM remote_work_survey_2021
            WHERE this_question_is_about_your_productivity_productivity_m_1d63e0b7 IS NOT NULL
              AND TRIM(this_question_is_about_your_productivity_productivity_m_1d63e0b7) <> ''), 2) AS percentage
FROM remote_work_survey_2021
WHERE this_question_is_about_your_productivity_productivity_m_1d63e0b7 IS NOT NULL
  AND TRIM(this_question_is_about_your_productivity_productivity_m_1d63e0b7) <> ''
GROUP BY this_question_is_about_your_productivity_productivity_m_1d63e0b7
ORDER BY response_count DESC;

-- =========================================================
-- 2021 Manager Assessment of Employee Productivity
-- =========================================================

SELECT
    now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e AS employee_productivity_category, COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*)
            FROM remote_work_survey_2021
            WHERE now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e IS NOT NULL
              AND TRIM(now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e) <> ''), 2) AS percentage
FROM remote_work_survey_2021
WHERE now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e IS NOT NULL
  AND TRIM(now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e) <> ''
GROUP BY now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e
ORDER BY response_count DESC;

-- =========================================================
-- EMPLOYEE EXPERIENCE
-- 2020 Best Aspects of Remote Working
-- Total recorded selections
-- =========================================================

WITH best_aspects AS (
    SELECT compare_remote_working_to_working_at_your_employers_wor_dbdf616c AS aspect
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_32f837f7
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_0a43fab3
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_d2368dfd
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_addd6860
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_bb650cd1
    FROM remote_work_survey_2020),

valid_selections AS (
    SELECT aspect
    FROM best_aspects
    WHERE aspect IS NOT NULL
      AND TRIM(aspect) <> '')

SELECT aspect, COUNT(*) AS selection_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM valid_selections), 2) AS selection_percentage
FROM valid_selections
GROUP BY aspect
ORDER BY selection_count DESC;

-- =========================================================
-- 2020 Worst Aspects of Remote Working
-- Denominator: Total recorded selections
-- =========================================================

WITH worst_aspects AS (
    SELECT compare_remote_working_to_working_at_your_employers_wor_3331a62a AS aspect
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_75e4c474
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_2e3df6a1
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_0e09dc18
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_15329784
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_1b555599
    FROM remote_work_survey_2020),

valid_selections AS (SELECT aspect
    FROM worst_aspects
    WHERE aspect IS NOT NULL
      AND TRIM(aspect) <> '')

SELECT aspect, COUNT(*) AS selection_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM valid_selections), 2) AS selection_percentage
FROM valid_selections
GROUP BY aspect
ORDER BY selection_count DESC;


SELECT
    'Best Aspects' AS aspect_group,
    COUNT(*) AS total_selections,
    COUNT(DISTINCT aspect) AS distinct_aspects
FROM (
    SELECT compare_remote_working_to_working_at_your_employers_wor_dbdf616c AS aspect
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_32f837f7
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_0a43fab3
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_d2368dfd
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_addd6860
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_bb650cd1
    FROM remote_work_survey_2020) AS best;
    

SELECT
    'Worst Aspects' AS aspect_group,
    COUNT(*) AS total_selections,
    COUNT(DISTINCT aspect) AS distinct_aspects
FROM (
    SELECT compare_remote_working_to_working_at_your_employers_wor_3331a62a AS aspect
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_75e4c474
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_2e3df6a1
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_0e09dc18
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_15329784
    FROM remote_work_survey_2020
    UNION ALL
    SELECT compare_remote_working_to_working_at_your_employers_wor_1b555599
    FROM remote_work_survey_2020) AS worst;
    

-- ============================================================
-- 2021 EMPLOYEE EXPERIENCE AND WELL-BEING
-- ============================================================
-- Organisational Remote-Work Experience
-- Organisation Encouraged Remote Working

SELECT thinking_about_remote_working_in_the_last_6_months_how_8fe02363 AS response,
    COUNT(*) AS response_count, ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS response_percentage
FROM remote_work_survey_2021
WHERE thinking_about_remote_working_in_the_last_6_months_how_8fe02363 IS NOT NULL
GROUP BY thinking_about_remote_working_in_the_last_6_months_how_8fe02363
ORDER BY response_count DESC;


--  Distribution across the remaining six
-- organisational remote-work experience statements

WITH experience_responses AS (
    SELECT 'Organisation was well prepared' AS statement,
        thinking_about_remote_working_in_the_last_6_months_how_fcb533cc AS response
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Remote work was common',
        thinking_about_remote_working_in_the_last_6_months_how_e865deb0
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Easy to get permission to work remotely',
        thinking_about_remote_working_in_the_last_6_months_how_9baf524f
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Easy to collaborate remotely',
        thinking_about_remote_working_in_the_last_6_months_how_acb26968
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Remote work reduces promotion chances',
        thinking_about_remote_working_in_the_last_6_months_how_03ec7681
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'More regular breaks while working remotely',
        thinking_about_remote_working_in_the_last_6_months_how_1ca5e9e2
    FROM remote_work_survey_2021),

response_counts AS (
    SELECT statement, response, COUNT(*) AS response_count
    FROM experience_responses
    WHERE response IS NOT NULL
    GROUP BY statement, response)

SELECT statement, response, response_count,
    ROUND(response_count * 100.0 / SUM(response_count) OVER (PARTITION BY statement), 2) AS response_percentage
FROM response_counts
ORDER BY statement, response_count DESC;


-- Remote-Work Well-being

WITH wellbeing_responses AS (
    SELECT 'Feel better on remote-work days' AS statement,
        how_strongly_do_you_agree_or_disagree_with_the_followin_12eff569
            AS response
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'More active on remote-work days',
        how_strongly_do_you_agree_or_disagree_with_the_followin_323b4e5a
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Feel better on in-person days',
        how_strongly_do_you_agree_or_disagree_with_the_followin_65c37ac7
    FROM remote_work_survey_2021),

response_counts AS (
    SELECT statement, response, COUNT(*) AS response_count
    FROM wellbeing_responses
    WHERE response IS NOT NULL
    GROUP BY statement, response)

SELECT statement, response, response_count,
    ROUND(response_count * 100.0 / SUM(response_count) OVER (PARTITION BY statement), 2) AS response_percentage
FROM response_counts
ORDER BY statement, response_count DESC;

-- ============================================================
-- 2021 MANAGER EXPERIENCE
-- Eligible respondents: managers
-- Valid responses per statement: 595
-- ============================================================

WITH manager_responses AS (

    SELECT 'Discretion to offer or deny remote work' AS statement,
        how_strongly_do_you_agree_or_disagree_with_the_followin_1a145e43
            AS response
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Remote work helps retain employees',
        how_strongly_do_you_agree_or_disagree_with_the_followin_a33801f4
    FROM remote_work_survey_2021
    UNION ALL
    SELECT'Remote work helps recruit employees',
        how_strongly_do_you_agree_or_disagree_with_the_followin_a0885642
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Team works well remotely',
        how_strongly_do_you_agree_or_disagree_with_the_followin_6a31e48a
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Easy to manage employees remotely',
        how_strongly_do_you_agree_or_disagree_with_the_followin_58a396a6
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Easy to manage poor performers remotely',
        how_strongly_do_you_agree_or_disagree_with_the_followin_67de2bb1
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Well-prepared to manage employees remotely',
        how_strongly_do_you_agree_or_disagree_with_the_followin_59cbef48
    FROM remote_work_survey_2021
    UNION ALL
    SELECT'Remote management increases focus on results',
        how_strongly_do_you_agree_or_disagree_with_the_followin_da03ee4b
    FROM remote_work_survey_2021
    UNION ALL
    SELECT 'Easy to contact employees working remotely',
        how_strongly_do_you_agree_or_disagree_with_the_followin_2f0e25e5
    FROM remote_work_survey_2021),

response_counts AS (
    SELECT statement, response, COUNT(*) AS response_count
    FROM manager_responses
    WHERE response IS NOT NULL
    GROUP BY statement, response)

SELECT statement, response, response_count,
    ROUND(response_count * 100.0 / SUM(response_count) OVER (PARTITION BY statement), 2) AS response_percentage
FROM response_counts
ORDER BY statement, response_count DESC;


-- Validate manager assessment of employee productivity

SELECT COUNT(*) AS total_survey_respondents,
    COUNT(now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e) AS valid_manager_assessments,
    COUNT(*) - COUNT(now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e) AS missing_responses,
    COUNT(DISTINCT now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e) AS distinct_response_categories
FROM remote_work_survey_2021;


-- Manager assessment of employee productivity

SELECT now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e AS productivity_assessment, COUNT(*) AS response_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS response_percentage
FROM remote_work_survey_2021
WHERE now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e IS NOT NULL
GROUP BY now_think_about_the_productivity_of_the_employees_you_m_2a5f5f6e
ORDER BY response_count DESC;


-- =========================================================
-- EMPLOYER POLICIES AND HYBRID WORK
-- Employer changes to remote-work policy since COVID-19
-- =========================================================

SELECT these_questions_are_about_the_remote_working_arrangemen_5796ec29 AS policy_change_status,
    COUNT(*) AS respondent_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2) AS percentage
FROM remote_work_survey_2021
GROUP BY these_questions_are_about_the_remote_working_arrangemen_5796ec29
ORDER BY respondent_count DESC;


-- =========================================================
-- Employer policy requiring workplace attendance
-- =========================================================

SELECT does_your_employer_have_a_policy_that_workers_must_be_a_e9f0d181 AS workplace_attendance_policy,
    COUNT(*) AS respondent_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2) AS percentage
FROM remote_work_survey_2021
GROUP BY does_your_employer_have_a_policy_that_workers_must_be_a_e9f0d181
ORDER BY respondent_count DESC;


-- =========================================================
-- Required workplace attendance frequency
-- Denominator: respondents reporting an attendance policy
-- =========================================================

SELECT how_much_of_your_work_time_does_your_employers_policy_r_4c28abb0 AS required_workplace_attendance,
    COUNT(*) AS respondent_count, ROUND(COUNT(*) * 100.0 / 762, 2) AS percentage
FROM remote_work_survey_2021
WHERE does_your_employer_have_a_policy_that_workers_must_be_a_e9f0d181 = 'Yes'
GROUP BY how_much_of_your_work_time_does_your_employers_policy_r_4c28abb0
ORDER BY respondent_count DESC;


-- =========================================================
-- Employee agreement with employer remote-work policy
-- =========================================================

SELECT 'Policy suits me' AS policy_statement,
    thinking_about_your_employers_policy_on_remote_working_1d41a08e AS response,
    COUNT(*) AS respondent_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2) AS percentage
FROM remote_work_survey_2021
GROUP BY thinking_about_your_employers_policy_on_remote_working_1d41a08e
UNION ALL
SELECT 'I choose how much work I do remotely',
    thinking_about_your_employers_policy_on_remote_working_477f4ba3,
    COUNT(*), ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY thinking_about_your_employers_policy_on_remote_working_477f4ba3
UNION ALL
SELECT 'I choose which days I work remotely',
    thinking_about_your_employers_policy_on_remote_working_c8a923a0,
    COUNT(*), ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY thinking_about_your_employers_policy_on_remote_working_c8a923a0
UNION ALL
SELECT 'My direct manager has discretion to allow or deny remote work',
    thinking_about_your_employers_policy_on_remote_working_8f1d4b0c,
    COUNT(*), ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2)
FROM remote_work_survey_2021
GROUP BY thinking_about_your_employers_policy_on_remote_working_8f1d4b0c
ORDER BY policy_statement, respondent_count DESC;


-- =========================================================
-- Final employee sentiment toward employer policy
-- =========================================================

SELECT how_do_you_feel_about_your_employers_remote_working_policy AS overall_policy_sentiment, COUNT(*) AS respondent_count, 
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM remote_work_survey_2021), 2) AS percentage
FROM remote_work_survey_2021
GROUP BY how_do_you_feel_about_your_employers_remote_working_policy
ORDER BY respondent_count DESC;

SHOW COLUMNS FROM remote_work_survey_2020;

SELECT
    'on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436'
        AS activity_field,
    COUNT(*) AS total_records,
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436 IS NULL)
        AS missing_values,
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436 < 0)
        AS negative_values,
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436 > 24)
        AS values_above_24_hours,
    MIN(on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436)
        AS minimum_value,
    MAX(on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436)
        AS maximum_value
FROM remote_work_survey_2020

UNION ALL

SELECT
    'on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7',
    COUNT(*),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7 IS NULL),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7 < 0),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7 > 24),
    MIN(on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7),
    MAX(on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7)
FROM remote_work_survey_2020

UNION ALL

SELECT
    'on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6',
    COUNT(*),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6 IS NULL),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6 < 0),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6 > 24),
    MIN(on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6),
    MAX(on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6)
FROM remote_work_survey_2020

UNION ALL

SELECT
    'on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf',
    COUNT(*),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf IS NULL),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf < 0),
    SUM(on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf > 24),
    MIN(on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf),
    MAX(on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf)
FROM remote_work_survey_2020;

SELECT
    response_id,
    on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436
        AS activity_1_hours,
    on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7
        AS activity_2_hours,
    on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6
        AS activity_3_hours,
    on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf
        AS activity_4_hours
FROM remote_work_survey_2020
WHERE
    on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436 < 0
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_adcc2436 > 24
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7 < 0
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_891a94c7 > 24
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6 < 0
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_19be53c6 > 24
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf < 0
    OR on_a_day_when_you_attend_your_employer_s_workplace_how_c4c5e8cf > 24
ORDER BY response_id;

SELECT
    'Remote activity 1' AS activity_field,
    COUNT(*) AS total_records,
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9 IS NULL) AS missing_values,
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9 < 0) AS negative_values,
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9 > 24) AS values_above_24_hours,
    MIN(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9) AS minimum_value,
    MAX(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9) AS maximum_value
FROM remote_work_survey_2020

UNION ALL

SELECT
    'Remote activity 2',
    COUNT(*),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617 IS NULL),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617 < 0),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617 > 24),
    MIN(on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617),
    MAX(on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617)
FROM remote_work_survey_2020

UNION ALL

SELECT
    'Remote activity 3',
    COUNT(*),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972 IS NULL),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972 < 0),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972 > 24),
    MIN(on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972),
    MAX(on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972)
FROM remote_work_survey_2020

UNION ALL

SELECT
    'Remote activity 4',
    COUNT(*),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2 IS NULL),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2 < 0),
    SUM(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2 > 24),
    MIN(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2),
    MAX(on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2)
FROM remote_work_survey_2020;

SELECT
    response_id,
    on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9
        AS activity_1_hours,
    on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617
        AS activity_2_hours,
    on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972
        AS activity_3_hours,
    on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2
        AS activity_4_hours
FROM remote_work_survey_2020
WHERE
    on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9 < 0
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_7bfb84c9 > 24
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617 < 0
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_83357617 > 24
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972 < 0
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_5c0c0972 > 24
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2 < 0
    OR on_a_day_when_you_do_remote_work_how_many_hours_would_y_7ab015f2 > 24
ORDER BY response_id;


SELECT
    birth_year_quality_flag,
    COUNT(*) AS respondent_count,
    SUM(what_year_were_you_born IS NULL) AS missing_birth_years,
    MIN(what_year_were_you_born) AS earliest_birth_year,
    MAX(what_year_were_you_born) AS latest_birth_year
FROM remote_work_survey_2020
GROUP BY birth_year_quality_flag
ORDER BY respondent_count DESC;

SELECT
    COUNT(*) AS total_respondents,
    SUM(what_year_were_you_born IS NULL) AS missing_birth_years,
    SUM(what_year_were_you_born = 1900) AS records_with_birth_year_1900,
    MIN(what_year_were_you_born) AS earliest_birth_year,
    MAX(what_year_were_you_born) AS latest_birth_year
FROM remote_work_survey_2021;

