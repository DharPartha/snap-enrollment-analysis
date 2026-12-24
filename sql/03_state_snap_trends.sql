SELECT
  st.state_name,
  st.state AS state_abbr,
  s.Date,
  COUNT(DISTINCT s.FIPS) AS reporting_counties,
  SUM(s.SNAP_All_Participation_Persons) AS total_persons,
  SUM(s.SNAP_All_Participation_Households) AS total_households,
  SUM(s.SNAP_All_Issuance) AS total_issuance_usd,
  ROUND(SAFE_DIVIDE(SUM(s.SNAP_All_Issuance), SUM(s.SNAP_All_Participation_Persons)), 2) AS avg_benefit_per_person
FROM `bigquery-public-data.sdoh_snap_enrollment.snap_enrollment` AS s
JOIN `bigquery-public-data.geo_us_boundaries.states` AS st
  ON LEFT(s.FIPS, 2) = st.state_fips_code
WHERE s.Date IS NOT NULL
  AND s.SNAP_All_Participation_Persons IS NOT NULL
GROUP BY st.state_name, st.state, s.Date
ORDER BY st.state_name, s.Date;
