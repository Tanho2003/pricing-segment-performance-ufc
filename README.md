# Pricing & Segment Performance Validation (UFC Market Data)

## Overview
This project performs a descriptive analysis of pricing and segment performance using UFC fight records and pre-event market pricing data. The objective is to evaluate how return distributions vary across segments such as weight class, finish method, and title vs. non-title bouts under a consistent stake model.

This analysis is descriptive, not predictive, and is presented strictly for analytics portfolio purposes.

---

## Dataset
- 6,528 fights (2010–2024)
- 302 title bouts
- Grain: 1 row per fight
- Key dimensions: weight class, finish method, title bout flag, winner

---

## Stake Model & Metrics
- profit = net profit per $100 stake
- avg_profit_per_100 = mean profit across all fights in the segment
- Metrics computed separately for favorites and underdogs

---

## Repo Structure
pricing-segment-performance-ufc/
├── src/
├── sql/
├── powerbi/
├── assets/
└── data/


---

## Quickstart

1. Clone the repo

git clone https://github.com/Tanho2003/pricing-segment-performance-ufc.git

cd pricing-segment-performance-ufc

2. Create virtual environment & install dependencies
   
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

3. Set environment variable
    
Create a file named `.env` in the project root:

DATABASE_URL=postgresql://postgres:Kendeptrai115$@localhost:5432/ufc_db

4. Create schema
   
Run in psql or PgAdmin:
\i sql/ufc_db.sql

5. Run pipeline

python src/main.py
python src/sql_push.py

6. Open dashboard  
Open `powerbi/dashboard_ufc.pbix` in Power BI Desktop.

---

## Key Findings
- Title bouts: Favorites show lower average returns than commonly assumed (avg ≈ -9.6 per $100 under the defined stake model).
- Finish methods: Certain finish-method segments exhibit consistently negative average returns in this dataset.
- Segment variation: Underdog performance varies significantly by weight class; some title-bout segments show positive average returns (e.g., Bantamweight, Lightweight, Women’s Bantamweight).

---

## Dashboard
![Dashboard](assets/dashboard_screenshot.png)

---

## Assumptions & Limitations
- Descriptive analysis only (no predictive modeling).
- Results depend on the chosen stake model and available pricing data.
- Small segment sizes can be noisy and should be interpreted cautiously.
- Dataset may contain reporting or labeling inconsistencies from source data.

---

## Author
Tan Ho  
Data Science & Business Analytics @ UIC  
LinkedIn: https://www.linkedin.com/in/tan-ho-a85020267/  
GitHub: https://github.com/Tanho2003
