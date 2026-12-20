# FNB-CASE-STUDY





# 1. Project Description
This project analyses daily trading data for one product sold by a
simulated large retail store. The objective is to transform the raw
sales data into useful performance metrics, identify trends, evaluate
promotional performance, and communicate findings through interactive
dashboards and a final presentation.
The case study dataset contains daily records with four fields:
Field             Description
---
`Date`            Date on which the sales occurred
`Sales`           Total sales value in South African rand (R)
`Cost Of Sales`   Total cost of sales in rand (R)
`Quantity Sold`   Total number of units sold
The analysis will answer the following case-study questions:
What was the daily selling price per unit?
What was the average unit selling price over the full dataset?
What was the daily gross-profit percentage?
What was the daily gross-profit percentage per unit?
For three selected promotional periods:
What was the price elasticity of demand?
Did the product perform better or worse at a promotional price?
What other useful patterns, KPIs, and insights can be identified?
Important data limitation: The supplied dataset has no explicit
promotion flag, product name, or promotion calendar. Candidate
promotional periods must therefore be identified using price and sales
patterns, then validated against reliable promotion information where
available. Do not label a period as a confirmed promotion based on a
price drop alone. If confirmation is unavailable, clearly describe it as
a potential promotional period and state the assumption used.
# 2. Project Planning
The project will be completed in clear stages so that the work is
reproducible and easy to assess.
---
Stage                   Activities              Main output
---
1. Understand the      Review the case-study   Project scope and
brief                   questions, dataset      objectives
fields, and expected  
outputs
2. Plan the work       Create a mind map, task Planning documents
breakdown, and Gantt  
chart
3. Inspect the data    Load the Excel workbook Data audit
into Databricks;  
inspect schema, date  
range, missing values,  
duplicates, and unusual
values
4. Clean and prepare   Correct data types,     Clean analysis table
handle missing/invalid  
records transparently,  
and create analysis  
columns
5. Calculate metrics   Calculate unit selling  SQL analysis
price, average unit  
price, gross profit,  
gross-profit  
percentages, and  
supporting KPIs
6. Analyse promotions  Identify three          Promotion analysis
candidate periods,  
compare relevant  
periods, calculate  
price elasticity, and  
explain limitations
7. Build               Create charts and       Interactive dashboards
visualisations          dashboards in the  
selected platforms
8. Interpret findings  Write evidence-based    Insights and
observations and        conclusions
recommendations
9. Present results     Prepare a concise final Final presentation and
presentation and        GitHub repository
quality-check all files
Planning documents
[ ] `planning/mind-map.png` --- project mind map (PNG)
[ ] `planning/mind-map.pdf` --- project mind map (PDF)
[ ] `planning/gantt-chart.png` --- project Gantt chart (PNG)
[ ] `planning/gantt-chart.pdf` --- project Gantt chart (PDF)
The Gantt chart should show the planned tasks, start and end dates,
duration, dependencies, and completion status. Update it if the project
schedule changes.
# 3. Data Processing
All primary data preparation and SQL analysis will be performed in
Databricks.
3.1 Import the Excel data
Upload the supplied Excel workbook to the Databricks workspace or an
accessible volume/catalog location.
Import the `Sales Master` sheet.
Create a raw/bronze table that preserves the original values.
Create a cleaned/silver table for analysis.
Record the source file, import date, row count, and any
transformations.
3.2 Data quality checks
The following checks should be performed before calculating metrics:
Confirm that `Date` is stored as a date.
Confirm that `Sales` and `Cost Of Sales` are numeric currency
values.
Confirm that `Quantity Sold` is numeric.
Check for null values and duplicate dates.
Check for zero or negative sales, costs, or quantities.
Check for unusually high or low values.
Confirm whether each row represents one day, as described in the
case study.
Document any records excluded or corrected and the reason.
Do not silently remove unusual records. Investigate and document them
first.
3.3 Required calculated fields
Use the following definitions consistently. Guard against division by
zero and return `NULL`/blank where a metric cannot validly be
calculated.
---
Metric                              Calculation
---
Daily selling price per unit        `Sales / Quantity Sold`
Average unit selling price          `SUM(Sales) / SUM(Quantity Sold)`
(overall)
Daily gross profit (R)              `Sales - Cost Of Sales`
Daily gross-profit percentage       `(Sales - Cost Of Sales) / Sales \* 100`
Cost per unit                       `Cost Of Sales / Quantity Sold`
Gross profit per unit (R)           `(Sales - Cost Of Sales) / Quantity Sold`
Daily gross-profit percentage per   `((Sales - Cost Of Sales) / Quantity Sold) / (Sales / Quantity Sold) \* 100`
unit
The last metric is mathematically equivalent to the daily gross-profit
percentage when the same daily quantity is used in both per-unit
calculations. Explain this in the analysis rather than presenting the
two metrics as independent measures.
3.4 Price elasticity of demand
For each of the three selected periods, calculate price elasticity using
percentage changes in quantity demanded and price:
`Price Elasticity of Demand = % change in quantity sold / % change in unit selling price`
Use a clearly stated comparison baseline (for example, a comparable
pre-promotion period) and explain why it is appropriate. A negative
elasticity is commonly expected for a demand curve; interpret the
magnitude and sign carefully. Avoid calculating elasticity from a single
day without a defensible comparison period.
Because the dataset does not identify promotions, the project must
explain how the three periods were selected and whether they were
confirmed or only potential promotions. Consider seasonality,
day-of-week effects, and other factors that could influence sales. Treat
the results as descriptive rather than proof that a promotion caused a
change.
3.5 Additional analysis ideas
Subject to what the data supports, investigate:
Sales, quantity, and gross-profit trends over time.
Highest- and lowest-performing days.
Average selling price trends.
Relationships between unit price and quantity sold.
Volatility in daily sales and quantity.
Periods with negative gross profit or unusually low margins.
Monthly and quarterly summaries.
Outliers that may require investigation.
# 4. Project Presentation
The findings will be communicated through dashboards and a final
presentation. Each dashboard should have a clear purpose, readable
labels, appropriate currency/percentage formats, and filters where
useful.
Dashboard and presentation deliverables
[ ] `dashboards/databricks/` --- Databricks SQL queries and
dashboard export/screenshots
[ ] `dashboards/lovable/` --- Lovable dashboard link, source/export
files where available, and screenshots
[ ] `dashboards/data-studio/` --- Google Data Studio (Looker Studio)
dashboard link and screenshots
[ ] `dashboards/power-bi/` --- Power BI `.pbix` file and
screenshots/PDF export
[ ] `presentation/final-presentation.pptx` --- final presentation
[ ] `presentation/final-presentation.pdf` --- PDF copy of the final
presentation
Suggested dashboard sections:
Executive overview: total sales, total units sold, total cost of
sales, gross profit, and overall gross margin.
Sales performance: daily/monthly sales and quantity trends.
Pricing analysis: daily unit selling price and average unit
selling price.
Profitability: gross profit, gross margin, and gross profit per
unit.
Promotion analysis: three selected periods, price changes,
quantity changes, elasticity, and interpretation.
The final presentation should briefly cover the business question,
dataset, preparation steps, methodology, key metrics, promotion
analysis, dashboard highlights, limitations, recommendations, and
conclusion.
5. Repository Structure
Keep the repository organised as follows. Add the files as they are
completed; do not leave empty placeholder files in the final submission.
``` text
retail-sales-performance-analysis/
│
├── README.md
├── data/
│   ├── Sales\_Case\_Study\_2021.xlsx
│   └── README.md
│
├── planning/
│   ├── mind-map.png
│   ├── mind-map.pdf
│   ├── gantt-chart.png
│   └── gantt-chart.pdf
│
├── sql/
│   └── sales\_analysis.sql
│
├── notebooks/
│   └── sales\_analysis\_databricks.ipynb
│
├── dashboards/
│   ├── databricks/
│   ├── lovable/
│   ├── data-studio/
│   └── power-bi/
│       └── sales\_dashboard.pbix
│
├── presentation/
│   ├── final-presentation.pptx
│   └── final-presentation.pdf
│
└── images/
    └── dashboard-previews/
```
Required project files
---
Deliverable             Suggested file/location                      Purpose
---
GitHub README           `README.md`                                  Project overview,
process, outputs, and
instructions
Mind map                `planning/mind-map.pdf` and `.png`           Visual breakdown of
project scope and
workstreams
Gantt chart             `planning/gantt-chart.pdf` and `.png`        Timeline, tasks,
dependencies, and
progress
SQL coding file         `sql/sales\_analysis.sql`                     Reproducible Databricks
SQL transformations and
analysis
Excel file              `data/Sales\_Case\_Study\_2021.xlsx`            Original source
dataset; include only
if sharing is permitted
Databricks dashboard    `dashboards/databricks/`                     Dashboard link,
queries, and/or
exported evidence
Lovable dashboard       `dashboards/lovable/`                        Published URL and
screenshots/source
files
Data Studio dashboard   `dashboards/data-studio/`                    Looker Studio report
URL and screenshots
Power BI dashboard      `dashboards/power-bi/sales\_dashboard.pbix`   Power BI report file
and optional PDF export
Final presentation      `presentation/`                              Final PowerPoint and
PDF submission
# 6. Tools and Technologies
Databricks SQL: data ingestion, cleaning, transformations,
calculations, and analysis.
Microsoft Excel: original dataset and preliminary
inspection/validation.
Databricks SQL Dashboards: analysis and dashboarding within
Databricks.
Lovable: web-based presentation of selected project KPIs and
insights.
Google Data Studio / Looker Studio: interactive reporting.
Microsoft Power BI: interactive business intelligence dashboard.
GitHub: version control, documentation, and project submission.
# 7. Reproducibility and Usage
Download or obtain the source Excel workbook.
Upload it to Databricks.
Run the SQL script in `sql/sales\_analysis.sql` in the documented
order.
Review the data-quality checks before using the analysis outputs.
Build or refresh the dashboards using the documented tables/views.
Update the presentation and README when the analysis changes.
Document the Databricks catalog, schema, table/view names, and any
required setup in the SQL file or a separate project note. Do not commit
passwords, access tokens, personal information, or other credentials.
# 8. Findings and Conclusion
Complete this section after the analysis is finished.
Average unit selling price: To be calculated.
Total sales and quantity sold: To be calculated.
Total gross profit and overall gross margin: To be calculated.
Three promotion periods and elasticity results: To be calculated
and validated.
Most important sales/profitability insight: To be determined
from the results.
Recommendations: To be based on the evidence produced by the
analysis.
# 9. Data Confidentiality
The case-study document is marked CONFIDENTIAL. Before publishing
the source workbook, screenshots, or detailed results to a public GitHub
repository, confirm that sharing is permitted. If not, keep the
repository private or publish only approved, anonymised outputs. Do not
upload confidential company or client information.
