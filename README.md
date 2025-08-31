# Automotive Data Warehouse Project 🚗📊

This project implements a **data warehouse design** for automotive listings and user saved searches using **dbt + BigQuery**.  

It simulates a real-world scenario where every change in a car listing generates a new event row, and users create saved searches to track cars of interest.  
The goal is to demonstrate **DWH best practices**: from raw CSVs → staging → intermediate → marts (reporting) → exports for business use.

---

## 📂 Project Structure

```
.
├── models
│   ├── sources
│   │   └── sources.yml                # Defines raw sources (listings, users_and_saved_searches)
│   ├── staging
│   │   ├── stg_listings_events.sql    # Raw listings events (all changes over time)
│   │   ├── stg_listings_latest.sql    # Latest snapshot per listing
│   │   └── stg_user_searches.sql      # Flattened user saved search preferences
│   ├── intermediate
│   │   └── int_price_changes.sql      # Derived table: price drop events (prev vs. new)
│   └── marts
│       ├── fct_price_drop_notifications.sql # User notifications when saved search matches a price drop
│       ├── rpt_listing_metrics.sql          # KPIs: avg price drop, avg days on platform
│       └── rpt_overpriced_listings.sql      # Detect overpriced listings based on model/year/HP buckets
├── tests
│   └── (custom & generic dbt tests)
├── dbt_project.yml                   # Project config + vars
└── README.md                         # This file
```

---

## 🔄 Data Flow (Lineage)

1. **Sources**
   - `raw.listings` → raw listing events  
   - `raw.users_and_saved_searches` → saved search criteria  

2. **Staging**
   - `stg_listings_events` → cleans + casts raw listings  
   - `stg_listings_latest` → keeps *only latest row per listing*  
   - `stg_user_searches` → parses JSON into structured fields  

3. **Intermediate**
   - `int_price_changes` → identifies price drops (`prev_price > new_price`)  

4. **Marts**
   - `fct_price_drop_notifications` → joins saved searches with price drop events  
   - `rpt_listing_metrics` → aggregates metrics (price drop %, avg days on platform)  
   - `rpt_overpriced_listings` → flags overpriced listings (model, year bucket, HP bucket, peer count)  

5. **Exports**
   - Results are exported daily to GCS bucket `aleksandar_jeremic_bucket/queries/`:
     - `avg_price_drop_per_model/`
     - `avg_days_on_platform/`
     - `overpriced_listings/`
     - `price_drop_notifications/`

---

## 🛠️ Setup & Run

### Requirements
- Python 3.12
- [dbt-core](https://docs.getdbt.com/docs/get-started) (`pip install dbt-bigquery`)
- Google Cloud BigQuery & Storage access

### Clone & Install
```bash
git clone https://github.com/<your-repo>/automotive-dwh.git
cd automotive-dwh
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
```

### Run dbt
```bash
# Clean & build everything
dbt clean
dbt deps
dbt build

# Or run specific models
dbt run --select rpt_listing_metrics
```

### Run Tests
```bash
dbt test
```

---

## 📊 Key Queries

- **Q1. Notify users of price drops** → `fct_price_drop_notifications`
- **Q2. Daily export of notifications** → exported to `price_drop_notifications/run_date=YYYY-MM-DD/`
- **Q3. Notification logic** → Notify daily if listing matches user’s saved search (share `make, model, old_price → new_price, % drop`)
- **Q4. Exports** → All exports go to `aleksandar_jeremic_bucket`
- **Q5. Analysis**
  - (a) Average price drop per model → `rpt_listing_metrics`
  - (b) Average number of days on platform → `rpt_listing_metrics`
  - (c) Overpriced listings → `rpt_overpriced_listings`
  - (d) Extra queries easily added in `/queries/`

---

## ⚙️ Configurable Parameters (dbt_project.yml)

```yaml
vars:
  overpriced_pct: 0.20     # threshold for overpriced (20%)
  min_group_size: 5        # minimum peer group size
  hp_bucket: 50            # bucket size for horsepower
  year_bucket: 5           # bucket size for registration year
```

---

## ✅ Tests & Data Quality

- **Generic tests**:
  - `not_null` (IDs, keys, timestamps)
  - `unique` (listing_id, user_id where applicable)
  - `accepted_values` (status ∈ {activated, deactivated, removed, draft})
- **Custom tests**:
  - `rpt_overpriced_min_group` → ensures peer groups meet min size
  - `rpt_overpriced_positive_over` → ensures flagged listings have positive overpricing %

---

## 🚀 Deliverables

- End-to-end **data warehouse pipeline** in dbt  
- Clean lineage from raw → marts  
- Daily **GCS exports** for stakeholders  
- Queries answering all **5 required business questions**  

---

## ✨ Author
**Aleksandar Jeremic**  
📍 Belgrade, Serbia  
🚀 Data Engineer  
