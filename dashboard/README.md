# Dashboard

**Live report (Power BI, publish to web):**
https://app.powerbi.com/view?r=eyJrIjoiMjNhODZlOTgtNTliOS00NjY3LWIzOTctYzBlYTU0YTg0ZWMzIiwidCI6IjQ2NTRiNmYxLTBlNDctNDU3OS1hOGExLTAyZmU5ZDk0M2M3YiIsImMiOjl9

The `.pbix` file is not included because it embeds the challenge dataset. Everything needed to understand how the report was built is in this repository:

| Folder | Contents |
|---|---|
| [`../dax/`](../dax/) | The 99 measures the report uses (directly, through field parameters, or as dependencies), plus calculated columns and tables |
| [`../power-query/`](../power-query/) | M code for each loaded table |
| [`../documentation/`](../documentation/) | Data dictionary, model, metric methodology, versions and known issues |
| [`../screenshots/`](../screenshots/) | Report pages and award certificate |

## Interactive features

* **Navigation:** a page navigator on every page, plus **Reset**, **Filter pane** and **Info/guide** buttons. Each is driven by bookmarks: 20 bookmarks in total (open/close the slicer pane, open/close the guide, and reset, for each page).
* **Metric switching:**
  * Field-parameter buttons switch the main trend between Revenue, Gross Profit and OTIF % on Overview.
  * On Risks they switch between Late Delivery, Stockout and Return Rate.
  * On Inventory they switch between Closing Stock, Inventory Risk and Expiry Risk.
* **ZoomCharts Drill Down PRO visuals** (Combo Bar, Timeline, Map, Pie/Donut, Scatter, Waterfall):
  * drill-down from category to product, from warehouse to category, and from year to quarter to month;
  * cross-chart filtering;
  * average lines.
* **Native KPI cards:** each shows month-over-month change, or the target and gap.
* **Heat-map matrix:** strategic exposure by category and customer segment.
