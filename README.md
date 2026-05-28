# Superstore Sales Analysis

## Author
Tanishq

## Date
2026

## My Story Behind This Project

**Why I built this:**
I chose this project because I wanted to solve a real business problem
using SQL — not just practice syntax on fake data. Retail businesses make
hundreds of decisions every day around pricing, discounts and regional
strategy. I wanted to see if data could actually answer the questions a
manager would ask. By the end I discovered the store was losing nearly
$100,000 in profit purely from heavy discounting — something management
could fix immediately with the right data insight.

**What was the hardest part:**
The most challenging part was the setup — making sure PostgreSQL was
installed correctly, the CSV columns matched the table structure exactly,
and the data imported cleanly. My first import failed because my table had
21 columns but the CSV only had 13. That taught me to always inspect your
data with head -1 before writing a single line of SQL.

**What surprised me most:**
The discount finding genuinely shocked me. I expected discounts to hurt
profit slightly — but the data showed that orders with discounts above 40%
were losing an average of $106 per order. And there were 933 such orders —
meaning the store was consistently destroying its own profit on nearly 10%
of all orders. That is the kind of finding that changes how a business operates.

**What I learned:**
I learned that more orders does not always mean more profit. Office Supplies
had 6,026 orders — three times more than Technology. But Technology made more
total profit. I also learned that SQL execution order is not top to bottom —
understanding that FROM runs before SELECT completely changed how I think
about writing queries.

**What I would do differently next time:**
I would add proper date columns to the dataset so I could analyse sales trends
over time — which months are most profitable, which seasons have the most
discounts. I would also connect the data to a visualisation tool like Tableau
or Python to present findings in charts rather than just text tables.

## Project Overview
End-to-end SQL data analysis project using the Sample Superstore dataset.
This project covers data importing, cleaning, exploration and analysis.

## Tools Used
- PostgreSQL 18.4
- VS Code
- Terminal (macOS Tahoe)

## Dataset
- File: SampleSuperstore.csv
- Rows: 9994
- Columns: ship_mode, segment, country, city, state, postal_code, region,
  category, sub_category, sales, quantity, discount, profit

## Project Structure
superstore_project/
├── data/                    → raw CSV file (never edited)
├── queries/                 → all SQL files
│   ├── 01_create_table.sql  → creates the superstore table
│   ├── 02_exploration.sql   → exploration queries
│   ├── 03_cleaning.sql      → data cleaning checks
│   └── 04_analysis.sql      → business analysis queries
├── outputs/                 → findings and results
└── README.md                → this file

## Progress
- [x] Installed PostgreSQL 18.4
- [x] Created project folder structure
- [x] Downloaded and saved SampleSuperstore.csv
- [x] Created superstore database
- [x] Created superstore table with 13 columns
- [x] Imported 9994 rows successfully
- [x] Data exploration completed
- [x] Data cleaning completed
- [x] Data analysis completed
- [x] Final findings documented

## How to Run This Project
1. Create the database:
   psql -c "CREATE DATABASE superstore;"

2. Create the table:
   psql -d superstore -f queries/01_create_table.sql

3. Import the data:
   psql -d superstore -c "\COPY superstore FROM 'data/SampleSuperstore.csv' DELIMITER ',' CSV HEADER;"

4. Run exploration:
   psql -d superstore -f queries/02_exploration.sql

5. Run cleaning checks:
   psql -d superstore -f queries/03_cleaning.sql

6. Run analysis:
   psql -d superstore -f queries/04_analysis.sql

## Business Questions Answered
1. Which region generates the most profit?
2. Which product category is most profitable?
3. Which sub-category loses the most money?
4. How do discounts affect profit?
5. Which customer segment is most valuable?

## Key Findings

### 1. Region Performance
- West region is most profitable with $108,418 total profit
- Central region has lowest profit per order at only $17.09
- West makes almost 3x more profit than Central

### 2. Category Performance
- Technology is most profitable at $145,455 despite fewer orders
- Furniture barely makes money at only $8.70 profit per order
- Office Supplies has most orders but Technology makes more profit

### 3. Sub-category Losses
- Tables loses $17,725 — biggest money losing sub-category
- Bookcases loses $3,472
- Supplies loses $1,188
- These losses are directly caused by heavy discounting

### 4. Discount Problem
- Orders with 0% discount make average profit of $66.90
- Orders with above 40% discount LOSE average of $106.71
- Heavy discounts above 40% caused total losses of $99,558
- Recommendation: cap all discounts at maximum 20%

### 5. Customer Segments
- Home Office customers most valuable at $33.82 profit per order
- Consumer segment has most orders but lowest profit per order
- Corporate customers more profitable per order than Consumers

## Recommendations to Business
1. Stop giving discounts above 20% — losing $99,558 in profit
2. Focus on selling more Technology products
3. Investigate why Tables sub-category loses money
4. Invest more in West region marketing
5. Target Home Office customers for high value orders