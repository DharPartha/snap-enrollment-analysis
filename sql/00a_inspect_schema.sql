SELECT column_name, data_type, is_nullable
FROM `bigquery-public-data.sdoh_snap_enrollment.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name = 'snap_enrollment'
ORDER BY ordinal_position;
