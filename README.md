# SQL Learning

## About this repo
This repo will contain all my sql learning journey, I will be using a public dataset of the Bureau of Transportation Statistics to practice.
This is a learning log, not a finished project. Early exercises will contain mistakes, and I keep notes on them in `notes/mistakes.md`.

## Progress

| #  | Topic                                           | Status      | Date       |
|----|-------------------------------------------------|-------------|------------|
| 01 | SELECT basics                                   | Done        | 2026-12-20 |
| 02 | Filtering (WHERE, IN, BETWEEN, LIKE, NULL)      | Done        | 2026-12-22 |
| 03 | Aggregation (COUNT, SUM, AVG, GROUP BY, HAVING) | In progress |            |
| 04 | Joins                                           | Not started |            |
| 05 | Subqueries and CTEs                             | Not started |            |
| 06 | Functions and CASE                              | Not started |            |
| 07 | Window functions                                | Not started |            |
| 08 | Creating and changing data                      | Not started |            |
| 09 | Indexes and performance                         | Not started |            |
| 10 | Triggers, stored procedures and events          | Not started |            |

Statuses: Not started, In progress and Done.

## Tools

PostgreSQL and DBeaver. I load CSV files with DBeaver's Import Data wizard.

## Data

Raw data is not committed. Download it from the links below.

| Dataset                                         | Source                                                                                                 | License (as listed)                                                                               | Downloaded | Used in      |
|-------------------------------------------------|--------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------|------------|--------------|
| Airline On-Time Performance (one month: 2026-1) | [BTS TranStats](https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ&QO_fu146_anzr=b0-gvzr) | US government works, per the [data.gov listing](https://catalog.data.gov/dataset/bts-flight-data) | 2026-12-19 | Topics 01-07 |

- Source: Bureau of Transportation Statistics, Reporting Carrier On-Time Performance (1987-present). Column definitions are on the BTS field list page.

``
## How to run

1. Create an empty PostgreSQL database.
2. Download the data and import the CSV with DBeaver.
3. Open an `exercise.sql` file in DBeaver, select the database, and run it.

