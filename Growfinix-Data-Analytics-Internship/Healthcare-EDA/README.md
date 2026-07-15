# Healthcare Patient Admission Trends — EDA

## Objective
Analyze hospital patient admissions to identify trends by condition, demographics, state,
time, cost, and outcome.

## Dataset
- **File:** `Hospital_Patient_.csv`
- **Rows:** 984 | **Columns:** 15
- **Quality:** 0 missing values, 0 duplicate rows. Cleaning needed: stripped a trailing space
  from the `Medication` column header, and stripped a stray trailing-space variant of
  `'Gujarat '` in `Patient_State` that would otherwise fragment from `'Gujarat'` in any groupby.
  A `'Maharastra'` misspelling (38 rows) was left as-is rather than silently corrected.
- **Columns:** `Patient_ID`, `Age`, `Gender`, `Condition`, `Medication`, `Admission_Date`,
  `Discharge_Date`, `Patient_State`, `Year_of_Admission`, `Length_of_Stay`, `Readmission`,
  `Outcome`, `Satisfaction`, `Insurance_Claimed`, `Total_Cost`
- `Length_of_Stay` and `Year_of_Admission` were already precomputed in the raw file —
  verified against a manual date-diff (100% match) — so they were used as-is.
- Dates are DD-MM-YYYY, requiring `dayfirst=True` in `pd.to_datetime` (confirmed by checking
  for day-of-month values above 12).

## Tools Used
- Google Colab
- Python — Pandas, Matplotlib

## Steps Performed
- Loaded and inspected the dataset (shape, dtypes, nulls, duplicates)
- Stripped column-name whitespace and state-name whitespace
- Parsed admission/discharge dates and extracted admission month
- Created `Age_Group` bins
- Ran distribution counts (condition, gender, state, year, month)
- Analyzed outcome, readmission, and insurance-claim rates
- Computed average length of stay and cost by condition
- Ran IQR outlier detection on `Total_Cost`
- Exported `cleaned_hospital_data.csv`

## Key Findings

**Demographics**
- 984 patients, 460 male (46.7%) / 524 female (53.3%).
- Average age 53.8 (range 25–78).
- Top states: Kerala (120), Delhi (70), Punjab (64), Tamil Nadu (63), Himachal Pradesh (45).

**Conditions**
- 15 distinct conditions, evenly represented (64–67 patients each) — no single condition
  dominates. Fractured Leg and Heart Attack tie for most common at 67 each.

**Time trends**
- Admissions by year are flat: 2022 (250), 2023 (261), 2024 (243), 2025 (230) — no clear
  upward or downward trend.
- May is the highest admission month (98); June, July, September are lowest (~72–73).
  The spread across months is modest — not a strong seasonal signal.

**Length of stay**
- Overall average: 37.7 days.
- Longest average stays: Cancer (42.7 days), Prostate Cancer (41.6), Heart Attack (41.0).
- Shortest: Allergic Reaction (34.2), Fractured Arm (34.3).

**Cost — important caveat**
Overall average cost is ₹8,367, but **cost is fully determined by condition, not by patient**:
every patient with a given condition has the *identical* `Total_Cost` value (zero variance,
one unique value per condition — e.g. every Cancer patient is billed exactly ₹25,000, every
Allergic Reaction patient exactly ₹100). This means `Total_Cost` is functioning as a
condition-to-price lookup table, not real per-patient billing data. Consequently, the IQR
outlier check on `Total_Cost` returns **zero outliers** — which is not a meaningful finding
given the cost has no per-patient variance to begin with. Don't present this cost
distribution as if it reflects real billing variation; report it as a fixed price-per-condition
structure instead.

**Outcomes**
- 60.1% Recovered, 39.9% Stable (no "deceased" or negative outcome category exists).
- 26.8% readmission rate.
- Only 35.7% of patients have insurance claimed.
- Average satisfaction: 3.60/5. Recovered patients report higher satisfaction (3.84) than
  Stable patients (3.24).

## Files in This Repository
- `Project_5_Healthcare_Patient_Admission_Analysis.ipynb` — full analysis notebook
- `Hospital_Patient_.csv` — raw dataset
- `cleaned_hospital_data.csv` — cleaned dataset
- `images/` — 6 exported PNG charts (monthly admissions, condition distribution, gender,
  top states, avg stay by condition, cost distribution)
- `screenshots/` — submission screenshots per the notebook's checkpoint cells
