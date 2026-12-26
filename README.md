# Middle-Mile Freight & On-Time Performance (OTP) Analytics

End-to-end logistics analytics portfolio project evaluating 1,000 synthetic middle-mile shipments (modeled on retail accounts: **Covington**, **DeFuniak**, and **Lubbock**) across On-Time Performance (OTP), late-delivery spend, cost per mile, and carrier reliability.

- **Interactive Dashboard:** https://public.tableau.com/views/Middle-MileFreightOn-TimePerformanceOTP/Dashboard1?:language=es-ES&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link 
- **Tools Used:** PostgreSQL · Microsoft Excel · Power BI Desktop · Tableau Public

## Key Metrics (1,000 Shipments)
- **On-Time Performance (OTP):** 92.1%
- **Total Late Spend:** $174,963 USD
- **Average Cost per Mile:** $5.22 USD
- **Delay Drivers Analyzed:** Appointment Missed, Detention, Equipment, Weather

## What's Inside
- `lowes_otp_qa_summary.xlsx` — Synthetic dataset (1,000 shipment records, QA checks, and summary export).
- `*.sql` — PostgreSQL schema and `vw_lowes_shipment_kpis` analytical view.
- `*.pbix` — Local Power BI Desktop report for deep-dive analysis.
- <img width="1223" height="535" alt="image" src="https://github.com/user-attachments/assets/2f831103-f765-4977-ac5a-7ce1be4208a2" />

-
-   — Web-hosted interactive view with global `Sub Account` filtering, KPI summary, OTP by sub-account, late spend by delay reason, and carrier scorecard.

> **Note:** All shipment data, carrier names, and cost figures are **synthetic** and created strictly for portfolio demonstration purposes.
