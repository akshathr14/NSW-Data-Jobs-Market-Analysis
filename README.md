# NSW Data Jobs Market Analysis

## Problem

I am a Master of Data Science student looking for data roles in Sydney. The job market feels difficult to crack and I wanted to verify that with actual numbers.

This project asks three questions:

1. How have online job ads for data and tech occupations in New South Wales changed since before COVID?
2. How does that compare with job ads overall?
3. Which occupations are behind the change?

## Dashboard

![Overview page](images/Overview.png)

![By Occupation page](images/By_Occupation.png)

On the second page, you can filter by role group or click a bar to look at one occupation.

## Key findings

November 2026 compared with November 2019:

| Group | Change in job ads |
|---|---|
| All occupations | +6.5% |
| IT Infrastructure | -37.6% |
| Analysis and Data | -49.2% |
| Software | -58.5% |

- **Data and tech ads fell while the overall market grew.** Across the nine occupations I tracked, ads fell from about 4,836 to 2,305, a drop of 52.3%.
- **Programmers drive most of the fall.** Software and Applications Programmers make up about 55% of the net drop. With ICT Business and Systems Analysts, it is nearly 80%.
- **Not every occupation fell.** Ads for Computer Network Professionals rose from 160 to 169.
- **The starting point matters.** Compared with November 2022, ads for all occupations are down 32.6% instead of up 6.5%.

## Dataset

[Internet Vacancy Index](https://www.jobsandskills.gov.au/), November 2026 release, from Jobs and Skills Australia. It counts newly lodged online job ads each month.

The original spreadsheets are not in this repository. The reshaped CSV files are in `data/processed/`.

## Tools

- **Python (pandas):** Reshaping the spreadsheets
- **PostgreSQL and SQL:** Storing, checking and analysing the data
- **Power BI and DAX:** Dashboard and measures
- **Git and GitHub:** Version control

## Approach

1. Reshaped the spreadsheets from wide to long format, with one row for each month.
2. Loaded about 1.07 million rows into two staging tables.
3. Built clean fact and dimension tables from the state data, and checked row counts, duplicates and missing values.
4. Grouped nine occupations into three role groups.
5. Compared groups and occupations using joins, CTEs and window functions.
6. Built a two page dashboard in Power BI.

I used November 2019 as the baseline because it is before COVID and is the same month as the latest data.

### Role groups

I chose these groups myself, using four digit ANZSCO occupation codes.

| Group | Occupations (code) |
|---|---|
| Software | Software and Applications Programmers (2613), Multimedia Specialists and Web Developers (2612) |
| Analysis and Data | ICT Business and Systems Analysts (2611), Management and Organisation Analysts (2247), Actuaries, Mathematicians and Statisticians (2241) |
| IT Infrastructure | Database and Systems Administrators, and ICT Security Specialists (2621), Computer Network Professionals (2631), ICT Support and Test Engineers (2632), Telecommunications Engineering Professionals (2633) |

### Use of AI

Claude by Anthropic was used for 2 purposes:
1. As a second brain to brainstorm the idea and provide suggestions when I hit a roadblock implementing the original idea
2. Refining the code and helping me understand the error across Python, SQL and Power BI

## Limitations

- The data covers all of New South Wales, not only Sydney.
- There is no separate occupation code for data analysts.
- Figures are three month averages and are not seasonally adjusted.
- Job ads are not the same as jobs, and the data says nothing about the number of applicants.
- The data does not show why ads fell.
- Some occupations have very few ads, so their percentages can swing a lot.
- The dashboard measures are fixed to November 2019 and November 2026, so a new data release means updating them.

## How to run

You need PostgreSQL with pgAdmin, and Power BI Desktop (Windows).

1. Clone this repository.
2. In pgAdmin, create a database called `sydney_jobs`.
3. Run `sql/01_create_staging.sql`.
4. Use pgAdmin's Import/Export Data option to load these CSV files, with the header option turned on:
   - `data/processed/vacancies_4digit_state.csv` into `stg_vacancies_state`
   - `data/processed/vacancies_2digit_region.csv` into `stg_vacancies_region`
5. Run these scripts in order:
   - `sql/03_build_clean_tables.sql`
   - `sql/06_build_role_group.sql`
   - `sql/10_dashboard_view.sql`
6. Open `powerbi/NSW Data Jobs Dashboard.pbix`, enter your database login if asked, and select Refresh.

The other SQL files contain checks, exploration and analysis.

### Recreating the CSV files (optional)

1. Download the Internet Vacancy Index spreadsheets for occupations by state and by region.
2. Save them in `data/raw/` as `ivi_anzsco4_state.xlsx` and `ivi_anzsco2_region.xlsx`.
3. Create a virtual environment and run `pip install -r requirements.txt`. I used Python 3.15.
4. Run `notebooks/01_explore.ipynb`.
