## ETL Decisions

### Decision 1 — Fixing Date Format
Problem: Dates were in different formats like DD-MM-YYYY and MM/DD/YYYY.
Resolution: Converted all dates into standard YYYY-MM-DD format.

### Decision 2 — Handling NULL Values
Problem: Some rows had missing values in product or revenue fields.
Resolution: Removed incomplete rows or replaced NULL with default values where appropriate.

### Decision 3 — Fixing Category Names
Problem: Categories were inconsistent (e.g., electronics, Electronics, ELECTRONICS).
Resolution: Standardized all categories to proper format (Electronics, Clothing, Groceries).
