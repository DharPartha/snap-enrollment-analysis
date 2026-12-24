SELECT
  Date,
  COUNT(DISTINCT FIPS) AS reporting_counties,
  SUM(SNAP_All_Participation_Persons) AS total_persons,
  SUM(SNAP_All_Participation_Households) AS total_households,
  SUM(SNAP_All_Issuance) AS total_issuance_usd,
  ROUND(SAFE_DIVIDE(SUM(SNAP_All_Issuance), SUM(SNAP_All_Participation_Persons)), 2) AS avg_benefit_per_person,
  ROUND(SAFE_DIVIDE(SUM(SNAP_All_Participation_Persons), SUM(SNAP_All_Participation_Households)), 2) AS avg_household_size
FROM `bigquery-public-data.sdoh_snap_enrollment.snap_enrollment`
WHERE Date IS NOT NULL
  AND SNAP_All_Participation_Persons IS NOT NULL
GROUP BY Date
ORDER BY Date;
