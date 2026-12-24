# U.S. SNAP Enrollment & Benefit Distribution Analysis (2012–2019)

**Google Data Analytics Capstone — Track B (Custom Case Study)**  
**Tools Used:** Google Cloud BigQuery (SQL), Tableau Public, GitHub  
**Interactive Dashboard:** [View Live on Tableau Public](https://public.tableau.com/views/U_S_SNAPEnrollmentAnalysis2012-2019/View-Top10States?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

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
└── visualization/
    ├── national_trends.png            # National participation vs. issuance trend
    ├── state_map.png                  # U.S. choropleth map (July 2018 baseline)
    └── top_10_states.png              # Top 10 states by participation
```

---

## Interactive Dashboard

[![Tableau Public](https://img.shields.io/badge/Tableau-View%20Interactive%20Dashboard-E97627?style=for-the-badge&logo=Tableau&logoColor=white)](https://public.tableau.com/views/U_S_SNAPEnrollmentAnalysis2012-2019/View-Top10States?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

Explore the live, interactive dashboard on **Tableau Public** using the top navigation buttons to switch between views:
- **State Map:** Geographic distribution of SNAP participation across U.S. states (July 2018 baseline), with hover tooltips for total persons and average benefit per person.
- **National Trends:** Dual-axis timeline comparing U.S. SNAP participation (millions) against monthly benefit issuance ($ billions) from 2012 to 2019.
- **Top 10 States:** Horizontal bar chart ranking the 10 states with the highest SNAP enrollment in the July 2018 baseline.

### Dashboard Previews

#### U.S. SNAP Participation by State (July 2018 Baseline)
![State Map](visualization/state_map.png)

#### National Participation vs. Monthly Benefit Issuance (2012–2019)
![National Trends](visualization/national_trends.png)

#### Top 10 States by SNAP Participation (July 2018 Baseline)
![Top 10 States](visualization/top_10_states.png)
