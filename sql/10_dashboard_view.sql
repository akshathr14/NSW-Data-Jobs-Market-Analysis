CREATE OR REPLACE VIEW v_dashboard AS
SELECT
    f.month,
    o.occ_title,
    CASE WHEN f.occ_code = '0' THEN 'All occupations' ELSE g.role_group END AS role_group,
    f.ads
FROM fact_vacancies AS f
JOIN dim_occupation AS o ON o.occ_code = f.occ_code
LEFT JOIN dim_role_group AS g ON g.occ_code = f.occ_code
WHERE f.state = 'NSW'
  AND (f.occ_code = '0' OR g.role_group IS NOT NULL);