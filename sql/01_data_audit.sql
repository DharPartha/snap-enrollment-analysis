SELECT
  COUNT(*) AS total_rows,
  MIN(Date) AS earliest_date,
  MAX(Date) AS latest_date,
  COUNT(DISTINCT Date) AS distinct_dates,
  COUNT(DISTINCT FIPS) AS distinct_counties,
  COUNTIF(FIPS IS NULL OR TRIM(FIPS) = '') AS null_fips,
  COUNTIF(Date IS NULL) AS null_dates,
  COUNTIF(SNAP_All_Participation_Persons IS NULL) AS null_persons,
  COUNTIF(SNAP_All_Issuance IS NULL) AS null_issuance,
  COUNTIF(
    IFNULL(SNAP_PA_Participation_Persons, 0) + IFNULL(SNAP_NPA_Participation_Persons, 0)
    != IFNULL(SNAP_All_Participation_Persons, 0)
  ) AS math_mismatch_rows
FROM `bigquery-public-data.sdoh_snap_enrollment.snap_enrollment`;
