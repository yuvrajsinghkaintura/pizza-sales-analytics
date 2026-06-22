# Pizza Sales Analysis (SQL & Excel Project)

I built this project over the last 4 days to figure out how a pizza restaurant is doing operationally and financially. The main goal was to take messy transaction logs from a relational database, clean them up, and build a highly visual dashboard that anyone on a business team can actually use to make choices.

The raw backend work is in the SQL script, and the final interactive pieces are in the file named "Dashboard (SQL EXCEL).xlsx".

## The Files
*   **"SQL PROJECT !.sql"**: This has all my database creation scripts, table structures, and the raw analytical queries I wrote to aggregate everything.
*   **"Dashboard (SQL EXCEL).xlsx"**: This is the workbook containing the imported tables, pivot steps, trend breakdowns, and the main visual dashboard.

## What I Worked On

1. **Database Setup & Custom Queries (SQL)**
   * Created the database `Pizza_DB` to structure over 48,000 lines of item data.
   * Wrote data aggregation queries to compute core high-level metrics like total revenue, average order value, and total volume sold.
   * Cast numbers to exact decimals to prevent any weird precision issues with financial totals.
   * Built time-based queries using time/date extraction functions to see exactly when orders spike by the hour and day.

2. **Data Pipeline & Excel Layout**
   * Loaded the datasets directly from the MS SQL Server into Excel to keep the data source clean.
   * Separated the workbook into distinct sheets (`KPI`, `Trend for total order`, `% by Sales`, and `Best & worst`) so the math doesn't clutter the actual layout.
   * Constructed a main `Dashboard` tab packed with charts and interactive slicers, letting you filter the whole business profile dynamically.

## Real Numbers From the Project

After connecting the data and running the numbers, here is what the project shows:
*   **Total Revenue:** $817,860.05
*   **Total Orders:** 21,350 unique checkouts
*   **Total Pizzas Sold:** 49,574 items
*   **Average Order Value:** $38.31 per order
*   **Average Pizzas Per Order:** 2.32 pizzas

## Tech Stack Used
*   **MS SQL Server**: Database hosting, table builds, data type casting, and data aggregation.
*   **MS Excel**: Data connections, Pivot Tables, dynamic chart creation, and UI/UX dashboard design.

## How to Navigate
1. Look at "SQL PROJECT !.sql" to see how I handled the backend data aggregation and time-slicing logic.
2. Open "Dashboard (SQL EXCEL).xlsx" to click through the slicers and see how the visual dashboard reacts to the metrics.
