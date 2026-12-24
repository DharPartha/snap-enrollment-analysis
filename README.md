# U.S. SNAP Enrollment & Benefit Distribution Analysis (2012–2019)

**Google Data Analytics Capstone — Track B (Custom Case Study)**  
**Tools Used:** Google Cloud BigQuery (SQL), Tableau Public, GitHub  
**Interactive Dashboard:** *[Link to Tableau Public Dashboard — coming soon]*

---

## Executive Summary

Between 2012 and 2019, national participation in the Supplemental Nutrition Assistance Program (SNAP) peaked in **July 2013 at 47.41 million people** before declining **19.96%** to **37.95 million** by **January 2019**. Despite this nationwide contraction, demand remained heavily concentrated—just **10 states accounted for 57.87%** of all participants—and three states (Nevada, New Mexico, and Pennsylvania) bucked the national trend with net enrollment growth.

Auditing the raw USDA county-level records in BigQuery also uncovered critical policy and reporting anomalies—most notably a **72.05% spike in total issuance ($4.64B → $7.99B)** in January 2019 caused by early benefit distribution during the federal government shutdown, alongside double-counted state headcounts and zero-issuance reporting gaps that must be controlled for in executive reporting.

---

## Repository Structure

```text
snap-enrollment-analysis/
├── README.md                          # Full 6-phase case study report (Ask → Act)
├── sql/
│   ├── 00a_inspect_schema.sql         # Table schema & data types inspection
│   ├── 00b_preview_sample_rows.sql    # Initial raw record preview
│   ├── 01_data_audit.sql              # Null, coverage, and math-integrity audit
│   ├── 02_national_snap_trends.sql    # Bi-annual national aggregations
│   └── 03_state_snap_trends.sql       # State-level aggregations via FIPS join
├── data/
│   ├── national_snap_trends.csv       # Exported national summary (15 snapshots)
│   └── state_snap_trends.csv          # Exported state summary (754 rows, 51 jurisdictions)
└── visuals/
    ├── 01_national_trends.png         # National participation vs. issuance trend
    ├── 02_state_map.png               # U.S. choropleth map (July 2018 baseline)
    └── 03_top10_states.png            # Top 10 states by participation
