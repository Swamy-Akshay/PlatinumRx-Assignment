# PlatinumRx Data Analyst Assignment

## Objective

The objective of this assignment is to demonstrate practical data analysis skills across SQL, Spreadsheet analysis, and Python by working on structured datasets and solving real-world style problems.

---

## Project Structure

```
PlatinumRx_Assignment/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
│
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
│
└── README.md
```

---

## Phase 1: SQL Proficiency

### Database Setup

Two systems were created:

* Hotel Management System
* Clinic Management System

Tables were defined with appropriate relationships and sample data was inserted to ensure queries could be tested properly.

---

### Query Execution Approach

* Queries were executed using SQLite in VS Code
* Each query was tested independently to verify correctness
* Intermediate checks (`SELECT *`) were used to validate joins and data consistency
* Aggregations were verified against sample data to avoid logical errors

---

### Hotel System Queries

Key operations performed:

* Latest booking per user using window function
* Monthly billing calculation using joins and aggregation
* Filtering based on bill value using `HAVING`
* Identification of most and least ordered items using ranking
* Second highest bill per month using `DENSE_RANK()`

---

### Clinic System Queries

Analysis includes:

* Revenue grouped by sales channel
* Identification of top customers based on total spending
* Month-wise revenue, expense, and profit calculation
* Ranking clinics based on profitability across city and state

---

### Observations / Challenges

* SQLite required use of `strftime()` instead of `EXTRACT()` for date filtering
* Care was needed while joining sales and expenses to avoid incorrect profit calculation due to duplication

---

## Phase 2: Spreadsheet Proficiency

### Data Linking

To populate `ticket_created_at` in the feedbacks sheet:

```
=INDEX(ticket!B:B, MATCH(A2, ticket!E:E, 0))
```

* `cms_id` was used as the linking key
* `INDEX-MATCH` was used instead of VLOOKUP due to column direction limitations

---

### Time-Based Analysis

Two helper columns were created in the ticket sheet:

**Same Day Check**

```
=INT(B2)=INT(C2)
```

* Removes time portion and compares only date

**Same Hour Check**

```
=HOUR(B2)=HOUR(C2)
```

* Extracts hour and compares values

---

### Aggregation

* `COUNTIF` was used to count TRUE values:

```
=COUNTIF(F:F, TRUE)
=COUNTIF(G:G, TRUE)
```

* Pivot Tables were used for outlet-wise analysis

---

### Observations / Challenges

* Date-time values initially behaved as text, which caused formula failures
* Formatting was corrected to ensure proper evaluation of `INT()` and `HOUR()` functions

---

## Phase 3: Python Proficiency

### 1. Time Conversion

Logic:

* Hours = minutes // 60
* Remaining = minutes % 60

#### Test Cases

**Normal Cases**

* 130 → 2 hrs 10 minutes
* 110 → 1 hrs 50 minutes

**Edge Cases**

* 0 → 0 minutes
* 60 → 1 hrs
* Negative values (not handled explicitly, assumed valid input)

---

### 2. Remove Duplicate Characters

Logic:

* Iterate through string
* Append character only if not already present

#### Test Cases

**Normal Cases**

* "programming" → "progamin"
* "aabbcc" → "abc"

**Edge Cases**

* Empty string → ""
* All unique characters → same output
* Case sensitivity → "Aa" treated as different characters

---

### Observations / Limitations

* Time conversion assumes non-negative integer input
* Duplicate removal logic has O(n²) complexity due to repeated membership checks

---

## Tools Used

* SQLite (VS Code) for SQL execution
* Microsoft Excel for spreadsheet analysis
* Python 3 for scripting

---

## Summary

This assignment demonstrates:

* Schema design and query execution using SQL
* Data linking and time-based analysis using Excel
* Basic problem solving using Python

The focus was on correctness, clarity, and ensuring that each step could be verified independently.
