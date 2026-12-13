# Airbnb Occupancy and Pricing Analysis

Data preparation, KPI calculations, and Looker Studio visualization performed on an Airbnb dataset using BigQuery (SQL).
  
## Data & Scope
* **Data Source:** Joined `listing` and `calendar` tables on `listing_id` to analyze daily calendar records across 500 unique listings.
* **Tools:** Google BigQuery (SQL), Looker Studio.
* **Metrics:** Occupancy Rate, Average Daily Rate (ADR), and Revenue Per Available Room (RevPAR).

## Key Results
* **Portfolio Average:** Overall occupancy rate reached 70%, with an ADR of $144.8 and a RevPAR of $96.1.
* **Room Types:** Entire home/apt listings generated the highest unit revenue with a RevPAR above $100, while shared rooms remained around ~$39 RevPAR due to lower nightly rates despite high occupancy.
* **Response Time:** Hosts responding within a few hours maintained average review scores of 4.68–4.70 and 68–69% occupancy, whereas response times of a few days or more dropped to a 4.24 score and 64% occupancy.

## Dashboard
* **Live Report:** [Looker Studio](PASTE_LOOKER_STUDIO_LINK_HERE)

![Dashboard](dashboard.png)

## Files
* `airbnb_analysis.sql`: BigQuery view creation and analytical queries.
* `dashboard.png`: Screenshot of the Looker Studio report.
