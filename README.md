# Supply Chain Analytics: Food & Beverage Performance Intelligence

### 🏆 First Place: ZoomCharts 4U Reports Challenge (May 2026)

![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-99%20measures%20documented-B0306B)
![ZoomCharts](https://img.shields.io/badge/ZoomCharts-Drill%20Down%20PRO-E2007A)
![Award](https://img.shields.io/badge/Award-1st%20Place-C0392B)

**[▶ View the interactive Power BI dashboard](https://app.powerbi.com/view?r=eyJrIjoiMjNhODZlOTgtNTliOS00NjY3LWIzOTctYzBlYTU0YTg0ZWMzIiwidCI6IjQ2NTRiNmYxLTBlNDctNDU3OS1hOGExLTAyZmU5ZDk0M2M3YiIsImMiOjl9)** · **[💼 LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b)**

A four-page Power BI report for a food and beverage supply chain. It takes executives from headline revenue and service KPIs down to root causes: late deliveries, stockouts, inventory risk, and the operational issues that erode profit.

| Page | Question it answers |
|---|---|
| **Overview** | How are revenue, profitability and service performance evolving across the network? |
| **Risks** | Where are disruptions hurting fulfilment and customer service? |
| **Inventory** | How efficiently is stock positioned, moving and replenished? |
| **Intelligence** | Which portfolios combine profit with risk, and how much profit do operational issues erode? |

![Overview page](screenshots/01_overview.png)

---

## Contents

[Award](#award-and-recognition) · [Business problem](#business-problem) · [Dataset](#dataset) · [Data model](#data-model-and-preparation) · [Methodology](#analytical-methodology) · [Pages](#dashboard-pages) · [Key findings](#key-findings) · [Tools](#tools-and-technologies) · [Structure](#repository-structure) · [Versions](#versions-and-known-issues) · [Author](#author)

---

## Award and recognition

<img src="screenshots/award_certificate_4U_May2026.png" alt="Certificate: 1st place, ZoomCharts 4U Reports Challenge, May 2026" width="460" align="right">

* **Result:** **1st place (Winner)** in the ZoomCharts 4U Reports Challenge, May 2026, *Supply Chain Analytics (Food & Beverage Industry)*.
* **Certificate wording:** *"In recognition of being awarded 1st place in the ZoomCharts 4U Reports Challenge, demonstrating outstanding Power BI skills."*
* **Organiser:** [ZoomCharts](https://zoomcharts.com).

<br clear="right">

## Business problem

Supply chain leaders need one view that links **operational reliability** with **financial outcomes**:

* **Reliability:** OTIF, late deliveries, stockouts, returns, waste and quality.
* **Financial outcomes:** revenue, gross profit and revenue at risk.

The challenge asked how reliable delivery is, where stockouts, returns and waste occur, which suppliers, warehouses and channels underperform, and how operational issues affect profitability.

## Dataset

The data is the challenge's synthetic food and beverage dataset. It is **not redistributed here**; see [`data/README.md`](data/README.md).

| Item | Value |
|---|---|
| Order lines | 2,200 (2 Jan 2024 – 31 Dec 2025) |
| Inventory snapshots | 5,040 (product × warehouse × month) |
| Products / customers / suppliers / warehouses | 42 / 80 / 8 / 5 |
| Channels | Retail, HoReCa, Distributor, E-commerce |
| Integrity (author's check) | No missing values, no duplicate order IDs, zero orphan foreign keys |

## Data model and preparation

* **Model:**
  * two fact tables at different grains: orders and monthly inventory snapshots;
  * six shared dimensions;
  * nine one-to-many, single-direction relationships;
  * a DAX calendar.
* **Power Query:** types every column explicitly and de-duplicates the channel dimension; see [`power-query/`](power-query/).
* **Business rules:** written as transparent DAX calculated columns, for example Order Risk Status, Inventory Coverage Band, Expiry Risk and Stock Movement.

Details: [`documentation/data_model_and_methodology.md`](documentation/data_model_and_methodology.md).

## Analytical methodology

* **222 measures** in a dedicated measure table. The **99** that the report uses (directly, through field parameters, or as dependencies) are documented in [`dax/measures.dax`](dax/measures.dax), grouped by page.
* **Service metrics:** OTIF %, late delivery rate, stockout rate, return rate, average late days, and revenue at risk (revenue on stockout orders).
* **Month-over-month KPI cards** (for example, "▲ 4.7% vs Last Month"), and target-and-gap cards on the Risks page.
* **Inventory analytics:**
  * reorder-point risk;
  * expiry risk;
  * slow, medium and fast movement bands;
  * coverage bands (opening stock ÷ shipments × 30 days).
* **Composite decision indices:** Portfolio Stability Index, Supply Chain Resilience, Customer Burden Score and Strategic Risk Score. Each is a transparent, weighted combination of service measures (the weights are the author's choices).
* **Risk Adjusted Profit:** gross profit minus defect, waste, return, late-delivery and stockout impacts, shown as a ZoomCharts waterfall.
* **Interactivity:**
  * 20 bookmarks for the slicer pane, guide overlays and reset;
  * field-parameter metric switches;
  * ZoomCharts drill-down and cross-filtering.

## Dashboard pages

### 1. Overview: *executive supply chain performance*
![Overview](screenshots/01_overview.png)

* **KPI cards:** Revenue, Gross Profit and OTIF %, each with MoM change.
* **Map:** regional sales on a ZoomCharts map.
* **Trend:** revenue and service on a timeline with a metric switch.
* **Breakdowns:** margin leakage by category, revenue and margin by channel, revenue by supply region.

### 2. Risks: *operational risk and service failure*
![Risks](screenshots/02_risks.png)

* **KPI cards:** Late Delivery Rate, Stockout Rate and Revenue at Risk, each against its target, with the gap.
* **Charts:**
  * service risk by customer segment;
  * service trend (late / stockout / return);
  * late orders by warehouse;
  * revenue by warehouse type;
  * OTIF vs late-days correlation.

### 3. Inventory: *stability and optimisation*
![Inventory](screenshots/03_inventory.png)

* **KPI cards:** Inventory Risk Rate, Expiry Risk Rate, Slow Moving Rate and Reorder Risk Products.
* **Charts:**
  * inventory risk vs stockout scatter;
  * velocity and coverage donuts;
  * closing stock by warehouse;
  * deterioration trend.

### 4. Intelligence: *executive decision intelligence*
![Intelligence](screenshots/04_intelligence.png)

* **KPI cards:** Portfolio Stability, Customer Burden, Supply Chain Resilience, Revenue at Risk and Risk Adjusted Profit.
* **Charts:**
  * product vulnerability vs profitability;
  * customer value vs service burden;
  * category × segment exposure heat map;
  * supplier-driven profit-erosion waterfall;
  * strategic risk vs gross profit scatter.

## Key findings

*Values are as displayed in the published report's default view and describe the synthetic challenge dataset.*

* **Revenue and margin:**
  * revenue is **$605,608.83** and gross profit **$208,348.09**;
  * both are up month on month in the latest month (+4.7% and +4.6%).
* **Service:**
  * OTIF is **92.55%** (−0.1% MoM);
  * the late delivery rate is **7.45%** against a ≤ 5.0% target;
  * the stockout rate is **3.41%** against a ≤ 2.0% target.
* **Revenue at risk:** orders affected by stockouts carry **$18,564.54** of revenue.
* **Inventory:**
  * **24.82%** of product-warehouse snapshots sit at or below their reorder point;
  * **42** products show reorder risk across **5** warehouses;
  * the expiry risk rate is **8.37%** (8,177 units expired).
* **Profit erosion:**
  * operational issues reduce gross profit to a risk-adjusted **$137,442.88**, a **34.03%** profit erosion;
  * Bakery is the least stable category, and Convenience is the most burdened customer segment.

## Tools and technologies

* **Power BI Desktop:** DAX, Power Query (M), field parameters, bookmarks, native KPI cards and a matrix heat map.
* **ZoomCharts Drill Down PRO:** Combo Bar, Timeline, Map, Pie/Donut, Scatter and Waterfall.
* **Excel:** the source workbook.

## Repository structure

```
Supply-Chain-Analytics/
├── README.md
├── dashboard/README.md      # live link and interactive features
├── data/README.md           # dataset description; data not redistributed
├── dax/
│   ├── measures.dax                        # 99 report measures, grouped by page
│   └── calculated_columns_and_tables.dax   # business-rule columns, calendar, parameters
├── power-query/queries.pq   # M code (local paths replaced with SourcePath)
├── documentation/
│   ├── data_dictionary.md
│   ├── data_model_and_methodology.md
│   └── versions_and_known_issues.md
└── screenshots/             # report pages and certificate
```

## Versions and known issues

* **Source file:** the author's local `SUPPPLY CHAIN.pbix`, last saved 12 Dec 2026. It matches all checked titles and subtitles in the live report, and in the ZoomCharts gallery copy.
* **Model notes:**
  * three unused field-parameter tables, one of which has a syntax error;
  * `Closing Stock` adds up monthly snapshots across the selected months.

See [`documentation/versions_and_known_issues.md`](documentation/versions_and_known_issues.md).

## Author

**Akindele Omolayo**
* [LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b)
* [GitHub](https://github.com/Omolayor)

*No licence has been added yet. All rights are reserved by the author.*
