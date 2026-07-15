# Customer Demographic & Cluster Analysis — Tourism Consumer Behavior

## Objective
Analyze tourism customer demographics and travel behavior, and profile the pre-existing
`Cluster_Label` segments to identify patterns by age, gender, income, travel type, booking
channel, and repeat-visitor status.

## Dataset
- **File:** `tourism_consumer_behavior.csv`
- **Rows:** 2,456 | **Columns:** 10
- **Quality:** 0 missing values, 0 duplicate rows — no cleaning was required beyond adding
  an `Age_Group` bin for readability.
- **Columns:** `Age`, `Gender`, `Income_Level`, `Preferred_Travel_Type`, `Avg_Trip_Duration`,
  `Spending_Amount`, `Booking_Channel`, `Repeat_Visitor`, `Customer_Review_Score`, `Cluster_Label`

## Tools Used
- Google Colab
- Python — Pandas, Matplotlib

## Steps Performed
- Loaded and inspected the dataset (shape, dtypes, nulls, duplicates)
- Created `Age_Group` bins (18-25, 26-35, 36-45, 46-60, 61-69)
- Ran demographic counts (gender, age group, income level)
- Ran travel behavior counts (travel type, booking channel, repeat-visitor rate)
- Cross-tabulated demographics against travel behavior
- Profiled the existing `Cluster_Label` groups (numeric means + categorical composition)
- Generated 7 charts
- Exported `processed_tourism_data.csv` and `cluster_profile_summary.csv`

## Key Findings

**Demographics**
- Gender is nearly even: Male 851 (34.7%), Female 807 (32.9%), Other 798 (32.5%).
- Age skews toward 46–60 (717 customers, 29.2%) — the largest single age band.
- Income is Medium-heavy: Medium 1,228 (50.0%), Low 741 (30.2%), High 487 (19.8%).

**Travel behavior**
- Leisure is the most preferred travel type (648, 26.4%), but all four types
  (Leisure, Adventure, Cultural, Religious) are within a ~60-customer band of each other —
  there is no dominant travel type in this dataset.
- Booking channel is essentially split three ways: Agent 832, Website 826, App 798.
- 60.9% of customers are repeat visitors.
- Averages: trip duration 11.15 days, spending ₹2,538, review score 3.02/5.

**Income vs. spending**
- Spending does *not* scale with income. Medium-income customers spend the most on average
  (₹2,576), narrowly ahead of Low (₹2,537) and High (₹2,440). High-income customers are the
  *lowest* average spenders — worth calling out explicitly rather than assuming income drives spend.

**Cluster profile — important caveat**
The dataset arrived with a pre-computed `Cluster_Label` (0–3, roughly even sizes: 569–633
customers each). Profiling shows these clusters are **not meaningfully differentiated**:
mean age (42.9–44.8), trip duration (11.09–11.22 days), spending (₹2,523–₹2,543), and review
score (3.02–3.03) are nearly identical across all four clusters, and categorical composition
(gender, income, travel type, booking channel, repeat-visitor rate) varies by only a few
percentage points cluster to cluster. This pattern is consistent with clustering on noise —
either the source features didn't separate customers well, or the labels aren't a real
behavioral segmentation. **Recommendation: report this finding as-is rather than inventing
persona names for clusters that don't actually differ.** If the internship brief requires
distinct segments, flag this to your supervisor rather than presenting flat clusters as
if they're insightful.

## Files in This Repository
- `Project_3_Customer_Demographic_Analysis.ipynb` — full analysis notebook
- `tourism_consumer_behavior.csv` — raw dataset
- `processed_tourism_data.csv` — dataset with `Age_Group` added
- `cluster_profile_summary.csv` — numeric cluster means
- `charts/` — 7 exported PNG charts (age distribution, gender, travel type, booking channel,
  spending by income, duration by travel type, cluster sizes)
- `screenshots/` — submission screenshots per the notebook's checkpoint cells
